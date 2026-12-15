// lib/pages/sessions/widgets/sessions_calendar.dart
//
// Calendrier mensuel de l'onglet « Mes sessions » (05/12/2026).
//
// Chaque jour lu affiche la couverture du livre le plus lu ce jour-là, cerclée
// d'une teinte dont l'intensité suit le temps de lecture (façon heatmap), avec
// les minutes lues en pastille. Les jours sans lecture restent un simple
// numéro. Widget sans état métier : le parent fournit les sessions du mois.

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../models/book.dart';
import '../../../models/reading_session.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/cached_book_cover.dart';

class SessionsCalendar extends StatelessWidget {
  /// Premier jour du mois affiché (à minuit).
  final DateTime month;

  /// Sessions du mois (forme `getSessionsInRange` : clé `books` incluse).
  final List<Map<String, dynamic>> sessions;

  final DateTime selectedDay;
  final ValueChanged<DateTime> onDaySelected;
  final VoidCallback onPreviousMonth;

  /// `null` désactive la flèche (on ne navigue pas dans le futur).
  final VoidCallback? onNextMonth;

  const SessionsCalendar({
    super.key,
    required this.month,
    required this.sessions,
    required this.selectedDay,
    required this.onDaySelected,
    required this.onPreviousMonth,
    required this.onNextMonth,
  });

  static DateTime dayOf(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Regroupe les sessions par jour local → minutes totales + livre dominant.
  Map<DateTime, _DayData> _aggregate() {
    final byDay = <DateTime, _DayData>{};
    for (final data in sessions) {
      final session = ReadingSession.fromJson(data);
      final day = dayOf(session.startTime.toLocal());
      final bookData = data['books'] as Map<String, dynamic>?;
      final book = bookData != null ? Book.fromJson(bookData) : null;
      final minutes = session.isActive ? 0 : session.durationMinutes;
      final entry = byDay.putIfAbsent(day, () => _DayData());
      entry.minutes += minutes;
      if (book != null) {
        final key = book.id.toString();
        entry.minutesByBook[key] = (entry.minutesByBook[key] ?? 0) + minutes;
        entry.books[key] = book;
      }
    }
    return byDay;
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final colors = context.appColors;
    final byDay = _aggregate();

    final today = dayOf(DateTime.now());
    final daysInMonth = DateUtils.getDaysInMonth(month.year, month.month);
    final leading = month.weekday - 1; // semaine commençant le lundi
    final cellCount = ((leading + daysInMonth + 6) ~/ 7) * 7;

    // Lundi de référence pour les initiales des jours (1er janvier 2024).
    final weekdayLabels = List.generate(7, (i) {
      final d = DateTime(2024, 1, 1 + i);
      final label = DateFormat.E(locale).format(d);
      return label.isEmpty ? '' : label.substring(0, 1).toUpperCase();
    });

    final monthTitle = toBeginningOfSentenceCase(
          DateFormat.yMMMM(locale).format(month),
        ) ??
        '';

    return Column(
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left_rounded),
              onPressed: onPreviousMonth,
            ),
            Expanded(
              child: Text(
                monthTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right_rounded),
              onPressed: onNextMonth,
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            for (final l in weekdayLabels)
              Expanded(
                child: Center(
                  child: Text(
                    l,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: colors.textSecondary,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: cellCount,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            final dayNumber = index - leading + 1;
            if (dayNumber < 1 || dayNumber > daysInMonth) {
              return const SizedBox.shrink();
            }
            final day = DateTime(month.year, month.month, dayNumber);
            final isFuture = day.isAfter(today);
            return _DayCell(
              day: day,
              data: byDay[day],
              isToday: day == today,
              isSelected: day == dayOf(selectedDay),
              onTap: isFuture ? null : () => onDaySelected(day),
            );
          },
        ),
        const SizedBox(height: 8),
        const _HeatLegend(),
      ],
    );
  }
}

class _DayData {
  int minutes = 0;
  final Map<String, int> minutesByBook = {};
  final Map<String, Book> books = {};

  /// Livre le plus lu ce jour-là (à égalité : le premier rencontré).
  Book? get topBook {
    if (minutesByBook.isEmpty) return null;
    final best = minutesByBook.entries
        .reduce((a, b) => b.value > a.value ? b : a)
        .key;
    return books[best];
  }
}

/// Intensité 1..4 selon les minutes lues (0 = pas de lecture).
int _heatLevel(int minutes) {
  if (minutes <= 0) return 0;
  if (minutes < 15) return 1;
  if (minutes < 30) return 2;
  if (minutes < 60) return 3;
  return 4;
}

double _heatAlpha(int level) {
  switch (level) {
    case 1:
      return 0.25;
    case 2:
      return 0.5;
    case 3:
      return 0.75;
    case 4:
      return 1.0;
    default:
      return 0.0;
  }
}

class _DayCell extends StatelessWidget {
  final DateTime day;
  final _DayData? data;
  final bool isToday;
  final bool isSelected;
  final VoidCallback? onTap;

  const _DayCell({
    required this.day,
    required this.data,
    required this.isToday,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final primary = colors.primary;
    final read = data != null;
    final level = read ? _heatLevel(data!.minutes).clamp(1, 4).toInt() : 0;
    final book = data?.topBook;

    final border = isSelected
        ? Border.all(color: colors.textPrimary, width: 2)
        : isToday
            ? Border.all(color: primary, width: 1.5)
            : null;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          color: read ? primary.withValues(alpha: _heatAlpha(level)) : null,
          borderRadius: BorderRadius.circular(8),
          border: border,
        ),
        padding: EdgeInsets.all(read ? 2.5 : 0),
        child: read
            ? Stack(
                fit: StackFit.expand,
                children: [
                  // Taille réelle de la case : CachedBookCover calcule
                  // memCacheWidth = width * dpr → double.infinity plantait
                  // (« Unsupported operation: Infinity or NaN toInt »).
                  LayoutBuilder(
                    builder: (_, c) => CachedBookCover(
                      imageUrl: book?.coverUrl,
                      isbn: book?.isbn,
                      googleId: book?.googleId,
                      title: book?.title,
                      author: book?.author,
                      width: c.maxWidth,
                      height: c.maxHeight,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  Positioned(
                    left: 2,
                    top: 2,
                    child: _Pill('${day.day}'),
                  ),
                  if (data!.minutes > 0)
                    Positioned(
                      right: 2,
                      bottom: 2,
                      child: _Pill("${data!.minutes}'"),
                    ),
                ],
              )
            : Center(
                child: Text(
                  '${day.day}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isToday ? FontWeight.w700 : FontWeight.w400,
                    color: onTap == null
                        ? colors.textSecondary.withValues(alpha: 0.4)
                        : colors.textSecondary,
                  ),
                ),
              ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  const _Pill(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          height: 1.1,
        ),
      ),
    );
  }
}

class _HeatLegend extends StatelessWidget {
  const _HeatLegend();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text("0'", style: TextStyle(fontSize: 10, color: colors.textSecondary)),
        const SizedBox(width: 6),
        for (var l = 1; l <= 4; l++)
          Container(
            width: 14,
            height: 14,
            margin: const EdgeInsets.only(right: 3),
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: _heatAlpha(l)),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        const SizedBox(width: 3),
        Text("60'+",
            style: TextStyle(fontSize: 10, color: colors.textSecondary)),
      ],
    );
  }
}
