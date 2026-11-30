// lib/services/bookshelf_scan_service.dart
//
// Création de bibliothèque par photo d'étagère.
//
// Flux : photo → Edge Function `scan-bookshelf` (modèle vision : liste de
// {title, author} lus sur les tranches) → résolution de chaque entrée via
// Google Books → l'écran de validation fait trancher l'utilisateur → ajout en
// masse via BooksService (puis rangés dans « Lus » sans badges : livres déjà lus avant LexDay).

import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'google_books_service.dart';

/// Quota mensuel de scans d'étagère atteint.
class ShelfScanLimitReachedException implements Exception {
  final String message;
  const ShelfScanLimitReachedException(this.message);
  @override
  String toString() => message;
}

/// Un livre lu sur la photo, avant résolution Google Books.
class DetectedShelfBook {
  final String title;
  final String author;
  final double confidence;

  const DetectedShelfBook({
    required this.title,
    required this.author,
    required this.confidence,
  });

  factory DetectedShelfBook.fromJson(Map<String, dynamic> json) {
    return DetectedShelfBook(
      title: (json['title'] as String? ?? '').trim(),
      author: (json['author'] as String? ?? '').trim(),
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.5,
    );
  }
}

/// Une ligne de l'écran de validation.
class ShelfCandidate {
  final DetectedShelfBook detected;

  /// Livre Google Books retenu (null = non retrouvé, à chercher à la main).
  GoogleBook? match;

  /// Coché = sera ajouté.
  bool selected;

  /// Déjà présent dans la bibliothèque de l'utilisateur.
  bool alreadyInLibrary;

  ShelfCandidate({
    required this.detected,
    this.match,
    this.selected = false,
    this.alreadyInLibrary = false,
  });

  /// Titre affiché : celui du livre retenu, sinon la lecture brute.
  String get displayTitle => match?.title ?? detected.title;
  String get displayAuthor {
    final m = match;
    if (m == null) return detected.author;
    final a = m.authorsString.trim();
    if (a.isEmpty || a == 'Auteur inconnu') return detected.author;
    return a;
  }

  /// Lecture peu fiable (confiance basse) : décochée par défaut.
  bool get isUncertain => detected.confidence < 0.6;

  /// Identité du livre retenu, pour repérer deux lignes qui pointent vers le
  /// même livre (null = non retrouvé).
  String? get dedupeKey {
    final m = match;
    if (m == null) return null;
    if (m.id.isNotEmpty) return 'g:${m.id}';
    return BookshelfScanService._titleAuthorKey(m.title, m.authorsString);
  }
}

class BookshelfScanService {
  final SupabaseClient _supabase = Supabase.instance.client;
  final GoogleBooksService _googleBooks = GoogleBooksService();

  /// Envoie la photo à l'Edge Function et renvoie les livres lus + le nombre
  /// de scans restants ce mois.
  Future<({List<DetectedShelfBook> books, int remaining})> detect(
    String imagePath,
  ) async {
    final bytes = await File(imagePath).readAsBytes();
    final imageBase64 = base64Encode(bytes);

    try {
      final response = await _supabase.functions.invoke(
        'scan-bookshelf',
        body: {'image_base64': imageBase64},
      );
      final data = _asMap(response.data);
      if (data.containsKey('error')) _throwFromErrorData(data);

      final raw = data['books'] as List<dynamic>? ?? const [];
      final books = raw
          .whereType<Map<String, dynamic>>()
          .map(DetectedShelfBook.fromJson)
          .where((b) => b.title.isNotEmpty)
          .toList();
      return (books: books, remaining: (data['remaining'] as int?) ?? -1);
    } on FunctionException catch (e) {
      final details = e.details;
      if (details is Map<String, dynamic>) _throwFromErrorData(details);
      if (details is String) {
        try {
          final decoded = jsonDecode(details);
          if (decoded is Map<String, dynamic>) _throwFromErrorData(decoded);
        } catch (_) {}
      }
      throw Exception('Erreur du serveur');
    }
  }

  /// Résout toutes les lectures via Google Books (par lots pour ménager le
  /// quota) et marque les livres déjà présents dans la bibliothèque.
  /// [onProgress] reçoit (résolus, total).
  Future<List<ShelfCandidate>> resolveAll(
    List<DetectedShelfBook> detected, {
    void Function(int done, int total)? onProgress,
    bool Function()? isCancelled,
  }) async {
    final libraryKeys = await _loadLibraryKeys();
    final candidates = <ShelfCandidate>[];
    const batchSize = 4;

    for (var i = 0; i < detected.length; i += batchSize) {
      // Écran quitté : on n'enchaîne pas d'autres appels Google Books.
      if (isCancelled?.call() ?? false) return candidates;
      final batch = detected.skip(i).take(batchSize).toList();
      final resolved = await Future.wait(batch.map(_resolveOne));
      for (final c in resolved) {
        final m = c.match;
        if (m != null && _isInLibrary(m, libraryKeys)) {
          c.alreadyInLibrary = true;
        }
        // Coché par défaut : lecture fiable, livre retrouvé, pas déjà possédé.
        c.selected = m != null && !c.alreadyInLibrary && !c.isUncertain;
        candidates.add(c);
      }
      onProgress?.call(candidates.length, detected.length);
    }

    // Deux tranches résolues vers le même livre (titre lu deux fois, tome mal
    // identifié…) : seule la première reste cochée. L'utilisateur peut encore
    // corriger l'autre avec la loupe ; l'ajout ignore de toute façon un doublon.
    final seen = <String>{};
    for (final c in candidates) {
      final key = c.dedupeKey;
      if (key != null && !seen.add(key)) c.selected = false;
    }
    return candidates;
  }

  /// Après correction manuelle d'un livre par l'utilisateur.
  Future<bool> isAlreadyInLibrary(GoogleBook book) async {
    final keys = await _loadLibraryKeys();
    return _isInLibrary(book, keys);
  }

  Future<ShelfCandidate> _resolveOne(DetectedShelfBook d) async {
    try {
      final title = d.title.replaceAll('"', '');
      final author = d.author.replaceAll('"', '');

      var results = <GoogleBook>[];
      if (author.isNotEmpty) {
        results = await _googleBooks.searchBooks(
          'intitle:"$title" inauthor:"$author"',
          fast: true,
          maxResults: 6,
        );
      }
      if (results.isEmpty) {
        results = await _googleBooks.searchBooks(
          'intitle:"$title"',
          langRestrict: true,
          fast: true,
          maxResults: 8,
        );
      }
      if (results.isEmpty) {
        results = await _googleBooks.searchBooks(
          'intitle:"$title"',
          fast: true,
          maxResults: 8,
        );
      }

      final best = _pickBest(results, d);
      return ShelfCandidate(detected: d, match: best);
    } catch (e) {
      debugPrint('BookshelfScanService._resolveOne("${d.title}"): $e');
      return ShelfCandidate(detected: d);
    }
  }

  /// Meilleur résultat, mais uniquement s'il ressemble vraiment à ce qui a été
  /// lu sur la tranche : mieux vaut « non retrouvé » qu'un mauvais livre.
  GoogleBook? _pickBest(List<GoogleBook> results, DetectedShelfBook d) {
    final wantedTokens = _tokens(d.title);
    if (wantedTokens.isEmpty) return null;
    final authorTokens = _tokens(d.author);

    GoogleBook? best;
    var bestScore = -1000;

    for (final book in results) {
      final titleTokens = _tokens(book.title);
      if (titleTokens.isEmpty) continue;
      final hits = wantedTokens.where(titleTokens.contains).length;
      final ratio = hits / wantedTokens.length;
      if (ratio < 0.6) continue;

      var score = GoogleBooksService.relevanceScore(book, query: d.title);
      score += (ratio * 6).round();

      if (authorTokens.isNotEmpty) {
        final bookAuthorTokens = _tokens(book.authorsString);
        final authorHits = authorTokens.where(bookAuthorTokens.contains).length;
        if (authorHits > 0) {
          score += 6;
        } else {
          score -= 4;
        }
      }

      if (score > bestScore) {
        bestScore = score;
        best = book;
      }
    }
    return best;
  }

  // ── Doublons avec la bibliothèque ────────────────────────────────────────

  /// Clés de comparaison des livres déjà dans la bibliothèque :
  /// `g:<google_id>` et `t:<titre normalisé>|<auteur normalisé>`.
  Future<Set<String>> _loadLibraryKeys() async {
    final keys = <String>{};
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return keys;

      final rows = await _supabase
          .from('user_books')
          .select('books(title, author, google_id)')
          .eq('user_id', userId);

      for (final row in rows as List<dynamic>) {
        final b = (row as Map<String, dynamic>)['books'];
        if (b is! Map<String, dynamic>) continue;
        final gid = b['google_id'] as String?;
        if (gid != null && gid.isNotEmpty) keys.add('g:$gid');
        keys.add(_titleAuthorKey(
          b['title'] as String? ?? '',
          b['author'] as String? ?? '',
        ));
      }
    } catch (e) {
      // Best-effort : sans cette liste, l'ajout reste dédupliqué côté
      // BooksService (user_books déjà présent = ignoré).
      debugPrint('BookshelfScanService._loadLibraryKeys: $e');
    }
    return keys;
  }

  bool _isInLibrary(GoogleBook book, Set<String> keys) {
    if (book.id.isNotEmpty && keys.contains('g:${book.id}')) return true;
    return keys.contains(_titleAuthorKey(book.title, book.authorsString));
  }

  static String _titleAuthorKey(String title, String author) =>
      't:${_fold(title)}|${_fold(author)}';

  // ── Utilitaires ──────────────────────────────────────────────────────────

  static String _fold(String s) {
    const from = 'àâäáãåçéèêëíìîïñóòôöõúùûüýÿ';
    const to = 'aaaaaaceeeeiiiinooooouuuuyy';
    // Ligatures développées (« cœur » = « coeur » chez Google Books) et accents
    // combinants (forme décomposée NFD) retirés au lieu d'être pris pour des
    // séparateurs de mots.
    final base = s
        .toLowerCase()
        .replaceAll('œ', 'oe')
        .replaceAll('æ', 'ae')
        .replaceAll('ß', 'ss')
        .replaceAll(RegExp('[\u0300-\u036f]'), '');
    final sb = StringBuffer();
    for (final ch in base.runes) {
      final c = String.fromCharCode(ch);
      final i = from.indexOf(c);
      if (i >= 0) {
        sb.write(to[i]);
      } else if (RegExp(r'[a-z0-9 ]').hasMatch(c)) {
        sb.write(c);
      } else {
        sb.write(' ');
      }
    }
    return sb.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  static Set<String> _tokens(String s) =>
      _fold(s).split(' ').where((w) => w.length >= 2).toSet();

  Map<String, dynamic> _asMap(dynamic data) {
    if (data is Map<String, dynamic>) return data;
    if (data is String) {
      final decoded = jsonDecode(data);
      if (decoded is Map<String, dynamic>) return decoded;
    }
    throw Exception('Réponse inattendue du serveur');
  }

  Never _throwFromErrorData(Map<String, dynamic> data) {
    final code = data['error'] as String?;
    final message =
        data['message'] as String? ?? data['error'] as String? ?? 'Erreur';
    if (code == 'limit_reached') {
      throw ShelfScanLimitReachedException(message);
    }
    throw Exception(message);
  }
}
