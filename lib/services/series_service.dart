import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/book.dart';
import '../models/book_series.dart';
import '../utils/series_detector.dart';

/// Séries personnelles (tables `series` / `series_books`, RLS propriétaire).
class SeriesService {
  final SupabaseClient _supabase = Supabase.instance.client;

  static const _select =
      '*, series_books(id, volume, book_id, books(*))';

  String? get _userId => _supabase.auth.currentUser?.id;

  /// Toutes les séries de l'utilisateur, tomes et statuts de lecture inclus.
  Future<List<BookSeries>> getMySeries() async {
    final uid = _userId;
    if (uid == null) return [];
    try {
      final rows = await _supabase
          .from('series')
          .select(_select)
          .eq('user_id', uid)
          .order('name', ascending: true);
      final list = rows as List;
      final statuses = await _statusesFor(uid, _bookIds(list));
      return [for (final r in list) _parse(r as Map<String, dynamic>, statuses)];
    } catch (e) {
      debugPrint('Erreur getMySeries: $e');
      return [];
    }
  }

  Future<BookSeries?> getSeries(int seriesId) async {
    final uid = _userId;
    if (uid == null) return null;
    try {
      final row = await _supabase
          .from('series')
          .select(_select)
          .eq('id', seriesId)
          .maybeSingle();
      if (row == null) return null;
      final statuses = await _statusesFor(uid, _bookIds([row]));
      return _parse(row, statuses);
    } catch (e) {
      debugPrint('Erreur getSeries: $e');
      return null;
    }
  }

  /// Série contenant [bookId] (ou `null`).
  Future<BookSeries?> getSeriesForBook(int bookId) async {
    final uid = _userId;
    if (uid == null) return null;
    try {
      final link = await _supabase
          .from('series_books')
          .select('series_id')
          .eq('user_id', uid)
          .eq('book_id', bookId)
          .maybeSingle();
      if (link == null) return null;
      return getSeries(link['series_id'] as int);
    } catch (e) {
      debugPrint('Erreur getSeriesForBook: $e');
      return null;
    }
  }

  Future<BookSeries> createSeries({
    required String name,
    String? author,
    int? totalVolumes,
  }) async {
    final uid = _userId;
    if (uid == null) throw Exception('Non connecté');
    final clean = _cleanName(name);
    final row = await _supabase.from('series').insert({
      'user_id': uid,
      'name': clean,
      'author': _cleanOrNull(author),
      'total_volumes': totalVolumes,
    }).select().single();
    return BookSeries.fromJson(row);
  }

  Future<void> updateSeries(
    int seriesId, {
    String? name,
    String? author,
    int? totalVolumes,
    bool clearTotal = false,
  }) async {
    final updates = <String, dynamic>{};
    if (name != null) updates['name'] = _cleanName(name);
    if (author != null) updates['author'] = _cleanOrNull(author);
    if (clearTotal) {
      updates['total_volumes'] = null;
    } else if (totalVolumes != null) {
      updates['total_volumes'] = totalVolumes;
    }
    if (updates.isEmpty) return;
    updates['updated_at'] = DateTime.now().toUtc().toIso8601String();
    await _supabase.from('series').update(updates).eq('id', seriesId);
  }

  Future<void> deleteSeries(int seriesId) async {
    await _supabase.from('series').delete().eq('id', seriesId);
  }

  /// Range [bookId] dans [seriesId] au tome [volume]. Si le livre est déjà
  /// dans une autre série, il est déplacé (un livre = une série).
  Future<void> setBookInSeries({
    required int seriesId,
    required int bookId,
    required double volume,
  }) async {
    final uid = _userId;
    if (uid == null) throw Exception('Non connecté');
    await _supabase
        .from('series_books')
        .delete()
        .eq('user_id', uid)
        .eq('book_id', bookId);
    await _supabase.from('series_books').insert({
      'series_id': seriesId,
      'user_id': uid,
      'book_id': bookId,
      'volume': volume,
    });
  }

  Future<void> updateVolume(int rowId, double volume) async {
    await _supabase
        .from('series_books')
        .update({'volume': volume}).eq('id', rowId);
  }

  Future<void> removeBookFromSeries(int bookId) async {
    final uid = _userId;
    if (uid == null) return;
    await _supabase
        .from('series_books')
        .delete()
        .eq('user_id', uid)
        .eq('book_id', bookId);
  }

  /// Série existante de l'utilisateur correspondant à [name] (nom normalisé
  /// identique, ou même nom contenu dans l'autre avec le même auteur).
  static BookSeries? matchExisting(
      List<BookSeries> mine, String name, String? author) {
    final n = SeriesDetector.normalize(name);
    if (n.isEmpty) return null;
    for (final s in mine) {
      if (SeriesDetector.normalize(s.name) == n) return s;
    }
    final a = author == null ? '' : SeriesDetector.normalize(author);
    if (a.isEmpty) return null;
    for (final s in mine) {
      final sn = SeriesDetector.normalize(s.name);
      final sa = s.author == null ? '' : SeriesDetector.normalize(s.author!);
      if (sa == a && sn.isNotEmpty && (sn.contains(n) || n.contains(sn))) {
        return s;
      }
    }
    return null;
  }

  // ---- interne ----

  List<int> _bookIds(List rows) {
    final ids = <int>{};
    for (final r in rows) {
      for (final sb in (r['series_books'] as List? ?? [])) {
        ids.add(sb['book_id'] as int);
      }
    }
    return ids.toList();
  }

  Future<Map<int, String>> _statusesFor(String uid, List<int> bookIds) async {
    if (bookIds.isEmpty) return {};
    try {
      final rows = await _supabase
          .from('user_books')
          .select('book_id, status')
          .eq('user_id', uid)
          .inFilter('book_id', bookIds);
      return {
        for (final r in rows as List)
          r['book_id'] as int: (r['status'] as String? ?? 'to_read'),
      };
    } catch (e) {
      debugPrint('Erreur _statusesFor: $e');
      return {};
    }
  }

  BookSeries _parse(Map<String, dynamic> json, Map<int, String> statuses) {
    final entries = <SeriesEntry>[];
    for (final sb in (json['series_books'] as List? ?? [])) {
      final bookJson = sb['books'];
      if (bookJson == null) continue;
      final book = Book.fromJson(bookJson as Map<String, dynamic>);
      entries.add(SeriesEntry(
        rowId: sb['id'] as int,
        book: book,
        volume: (sb['volume'] as num).toDouble(),
        status: statuses[book.id],
      ));
    }
    return BookSeries.fromJson(json, entries: entries);
  }

  static String _cleanName(String s) {
    final c = s.trim().replaceAll(RegExp(r'<[^>]*>'), '');
    if (c.isEmpty || c.length > 120) {
      throw Exception('Le nom de la série doit contenir entre 1 et 120 caractères');
    }
    return c;
  }

  static String? _cleanOrNull(String? s) {
    final c = s?.trim().replaceAll(RegExp(r'<[^>]*>'), '');
    return (c == null || c.isEmpty) ? null : c;
  }
}
