// lib/services/reading_calendar_service.dart
// Données du calendrier de lecture mensuel : sessions terminées du mois,
// regroupées par jour local, avec le livre de chaque session.

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/book.dart';
import '../models/reading_session.dart';

/// Une session et son livre (le livre peut manquer si la ligne a été purgée).
class CalendarSession {
  final ReadingSession session;
  final Book? book;

  const CalendarSession(this.session, this.book);

  int get minutes => session.durationMinutes;
}

/// Total d'un livre sur une période (jour ou mois).
class CalendarBookTotal {
  final Book book;
  final int minutes;
  final int pages;

  const CalendarBookTotal(this.book, this.minutes, this.pages);
}

/// Tout ce qui s'est lu un jour donné.
class CalendarDay {
  final DateTime date; // minuit local
  final List<CalendarSession> sessions;

  CalendarDay(this.date, this.sessions);

  int get minutes => sessions.fold(0, (a, s) => a + s.minutes);

  /// Livres du jour, le plus lu en premier (c'est sa couverture qui s'affiche).
  List<CalendarBookTotal> get books => _totalsByBook(sessions);

  Book? get mainBook => books.isEmpty ? null : books.first.book;
}

/// Un mois complet.
class CalendarMonth {
  final DateTime month; // 1er du mois, minuit local
  final Map<int, CalendarDay> days; // clé = jour du mois (1-31)

  CalendarMonth(this.month, this.days);

  int get daysRead => days.length;
  int get totalMinutes => days.values.fold(0, (a, d) => a + d.minutes);

  /// Étagère du mois : chaque livre lu au moins une fois, le plus lu d'abord.
  List<CalendarBookTotal> get books =>
      _totalsByBook(days.values.expand((d) => d.sessions).toList());
}

List<CalendarBookTotal> _totalsByBook(List<CalendarSession> sessions) {
  final minutes = <int, int>{};
  final pages = <int, int>{};
  final books = <int, Book>{};
  for (final s in sessions) {
    final b = s.book;
    if (b == null) continue;
    books[b.id] = b;
    minutes[b.id] = (minutes[b.id] ?? 0) + s.minutes;
    pages[b.id] = (pages[b.id] ?? 0) + s.session.pagesRead;
  }
  final list = books.values
      .map((b) => CalendarBookTotal(b, minutes[b.id] ?? 0, pages[b.id] ?? 0))
      .toList()
    ..sort((a, b) => b.minutes.compareTo(a.minutes));
  return list;
}

class ReadingCalendarService {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// Charge le mois contenant [month]. Renvoie un mois vide si personne n'est
  /// connecté ou si le mois n'a aucune session.
  ///
  /// Les erreurs réseau / Supabase sont volontairement propagées : l'écran
  /// les attrape pour afficher son bloc d'erreur avec « Réessayer ». Tout
  /// autre appelant doit donc entourer l'appel d'un try/catch.
  Future<CalendarMonth> getMonth(DateTime month) async {
    final first = DateTime(month.year, month.month, 1);
    final next = DateTime(month.year, month.month + 1, 1);
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return CalendarMonth(first, {});

    final rows = await _supabase
        .from('reading_sessions')
        .select()
        .eq('user_id', userId)
        .not('end_time', 'is', null)
        .gte('start_time', first.toUtc().toIso8601String())
        .lt('start_time', next.toUtc().toIso8601String())
        .order('start_time');

    final sessions = <ReadingSession>[];
    for (final r in (rows as List)) {
      try {
        final s = ReadingSession.fromJson(Map<String, dynamic>.from(r));
        // Masquées par l'utilisateur ou aberrantes (exclues des stats) : pas de calendrier.
        if (s.isTooLong || s.isHidden) continue;
        sessions.add(s);
      } catch (e) {
        debugPrint('Calendrier : session ignorée ($e)');
      }
    }
    if (sessions.isEmpty) return CalendarMonth(first, {});

    final bookIds = sessions
        .map((s) => int.tryParse(s.bookId))
        .whereType<int>()
        .toSet()
        .toList();
    final booksById = <int, Book>{};
    if (bookIds.isNotEmpty) {
      final res =
          await _supabase.from('books').select().inFilter('id', bookIds);
      for (final b in (res as List)) {
        try {
          final book = Book.fromJson(Map<String, dynamic>.from(b));
          booksById[book.id] = book;
        } catch (e) {
          debugPrint('Calendrier : livre ignoré ($e)');
        }
      }
    }

    final byDay = <int, List<CalendarSession>>{};
    for (final s in sessions) {
      final day = s.startTime.day; // startTime est déjà en heure locale
      byDay
          .putIfAbsent(day, () => [])
          .add(CalendarSession(s, booksById[int.tryParse(s.bookId)]));
    }
    final days = <int, CalendarDay>{
      for (final e in byDay.entries)
        e.key: CalendarDay(DateTime(first.year, first.month, e.key), e.value),
    };
    return CalendarMonth(first, days);
  }
}
