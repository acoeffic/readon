// lib/pages/stats/reading_calendar_page.dart
// Calendrier de lecture mensuel : chaque jour lu affiche la couverture du
// livre le plus lu ce jour-là, et l'étagère du mois se remplit en dessous.

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../l10n/app_localizations.dart';
import '../../models/book.dart';
import '../../services/reading_calendar_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/cached_book_cover.dart';
import '../../widgets/constrained_content.dart';
import '../sessions/session_detail_page.dart';

String _formatMinutes(int minutes) {
  if (minutes < 60) return '$minutes min';
  final h = minutes ~/ 60;
  final m = minutes % 60;
  return m == 0 ? '$h h' : '$h h ${m.toString().padLeft(2, '0')}';
}

Widget _cover(Book book, {required double width, required double height}) {
  return CachedBookCover(
    imageUrl: book.coverUrl,
    isbn: book.isbn,
    googleId: book.googleId,
    title: book.title,
    author: book.author,
    width: width,
    height: height,
    fit: BoxFit.cover,
    borderRadius: BorderRadius.circular(4),
  );
}

class ReadingCalendarPage extends StatefulWidget {
  const ReadingCalendarPage({super.key});

  @override
  State<ReadingCalendarPage> createState() => _ReadingCalendarPageState();
}

class _ReadingCalendarPageState extends State<ReadingCalendarPage> {
  final ReadingCalendarService _service = ReadingCalendarService();
  final Map<DateTime, CalendarMonth> _cache = {};

  late DateTime _month; // 1er du mois affiché
  bool _loading = true;
  bool _error = false;

  static DateTime _firstOfMonth(DateTime d) => DateTime(d.year, d.month, 1);

  DateTime get _currentMonth => _firstOfMonth(DateTime.now());
  bool get _isCurrentMonth => _month == _currentMonth;

  @override
  void initState() {
    super.initState();
    _month = _currentMonth;
    _load();
  }

  Future<void> _load({bool force = false}) async {
    final target = _month;
    if (!force && _cache.containsKey(target)) {
      setState(() {
        _loading = false;
        _error = false;
      });
      return;
    }
    setState(() {
      _loading = true;
      _error = false;
    });
    try {
      final data = await _service.getMonth(target);
      _cache[target] = data;
      if (!mounted || target != _month) return;
      setState(() => _loading = false);
    } catch (_) {
      if (!mounted || target != _month) return;
      setState(() {
        _loading = false;
        _error = true;
      });
    }
  }

  void _goTo(DateTime month) {
    final m = _firstOfMonth(month);
    if (m.isAfter(_currentMonth)) return;
    setState(() => _month = m);
    _load();
  }

  void _shift(int delta) => _goTo(DateTime(_month.year, _month.month + delta, 1));

  void _onSwipe(DragEndDetails d) {
    final v = d.primaryVelocity ?? 0;
    if (v.abs() < 250) return;
    // Glisser vers la droite = mois précédent (comme feuilleter un agenda).
    _shift(v > 0 ? -1 : 1);
  }

  Future<void> _openDay(CalendarDay day) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _DaySheet(day: day),
    );
    // Une session a pu être masquée / supprimée depuis sa fiche.
    if (mounted) _load(force: true);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final data = _cache[_month];

    return Scaffold(
      appBar: AppBar(
        title: Text(l.readingCalendarTitle),
        actions: [
          if (!_isCurrentMonth)
            TextButton(
              onPressed: () => _goTo(_currentMonth),
              child: Text(l.readingCalendarToday),
            ),
        ],
      ),
      body: ConstrainedContent(
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onHorizontalDragEnd: _onSwipe,
          child: RefreshIndicator(
            onRefresh: () => _load(force: true),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(AppSpace.l),
              children: [
                _MonthHeader(
                  month: _month,
                  canGoNext: !_isCurrentMonth,
                  onPrev: () => _shift(-1),
                  onNext: () => _shift(1),
                ),
                const SizedBox(height: AppSpace.m),
                if (_loading && data == null)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 80),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_error && data == null)
                  _ErrorBlock(onRetry: () => _load(force: true))
                else if (data != null) ...[
                  _SummaryRow(data: data),
                  const SizedBox(height: AppSpace.l),
                  _MonthGrid(data: data, onDayTap: _openDay),
                  if (data.daysRead == 0) ...[
                    const SizedBox(height: AppSpace.xl),
                    Center(
                      child: Text(
                        l.readingCalendarEmptyMonth,
                        style: TextStyle(
                          fontSize: 14,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                  ] else ...[
                    const SizedBox(height: AppSpace.xl),
                    _MonthShelf(books: data.books),
                  ],
                ],
                const SizedBox(height: AppSpace.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------

class _MonthHeader extends StatelessWidget {
  final DateTime month;
  final bool canGoNext;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  const _MonthHeader({
    required this.month,
    required this.canGoNext,
    required this.onPrev,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final raw = DateFormat.yMMMM(locale).format(month);
    final label = raw.isEmpty ? raw : raw[0].toUpperCase() + raw.substring(1);
    final color = Theme.of(context).colorScheme.onSurface;
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left_rounded),
          onPressed: onPrev,
        ),
        Expanded(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.cormorantGaramond(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.chevron_right_rounded),
          onPressed: canGoNext ? onNext : null,
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final CalendarMonth data;
  const _SummaryRow({required this.data});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final style = TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
    );
    final parts = <String>[
      l.readingCalendarDaysRead(data.daysRead),
      if (data.totalMinutes > 0) _formatMinutes(data.totalMinutes),
      l.readingCalendarBooksCount(data.books.length),
    ];
    return Text(parts.join('  ·  '), textAlign: TextAlign.center, style: style);
  }
}

class _MonthGrid extends StatelessWidget {
  final CalendarMonth data;
  final void Function(CalendarDay) onDayTap;

  const _MonthGrid({required this.data, required this.onDayTap});

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final fmt = DateFormat('EEEEE', locale);
    // 1er janvier 2024 = lundi : semaine lundi → dimanche.
    final weekdays = List.generate(7, (i) => fmt.format(DateTime(2024, 1, 1 + i)));
    final month = data.month;
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final leading = month.weekday - 1; // cases vides avant le 1er
    final today = DateTime.now();
    final labelColor =
        Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5);

    return Column(
      children: [
        Row(
          children: [
            for (final w in weekdays)
              Expanded(
                child: Text(
                  w,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: labelColor,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: leading + daysInMonth,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 5,
            crossAxisSpacing: 5,
            childAspectRatio: 0.62,
          ),
          itemBuilder: (context, i) {
            if (i < leading) return const SizedBox.shrink();
            final dayNumber = i - leading + 1;
            final entry = data.days[dayNumber];
            final isToday = today.year == month.year &&
                today.month == month.month &&
                today.day == dayNumber;
            final isFuture =
                DateTime(month.year, month.month, dayNumber).isAfter(today);
            return _DayCell(
              dayNumber: dayNumber,
              entry: entry,
              isToday: isToday,
              isFuture: isFuture,
              onTap: entry == null ? null : () => onDayTap(entry),
            );
          },
        ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  final int dayNumber;
  final CalendarDay? entry;
  final bool isToday;
  final bool isFuture;
  final VoidCallback? onTap;

  const _DayCell({
    required this.dayNumber,
    required this.entry,
    required this.isToday,
    required this.isFuture,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final radius = BorderRadius.circular(6);
    final book = entry?.mainBook;
    final extraBooks = (entry?.books.length ?? 0) - 1;

    final Widget content;
    if (entry != null) {
      content = Stack(
        fit: StackFit.expand,
        children: [
          if (book != null)
            LayoutBuilder(
              builder: (_, c) =>
                  _cover(book, width: c.maxWidth, height: c.maxHeight),
            )
          else
            ColoredBox(color: AppColors.primary.withValues(alpha: 0.35)),
          // Voile léger pour garder le numéro lisible sur toute couverture.
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: 20,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.55),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 4,
            top: 2,
            child: Text(
              '$dayNumber',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          if (extraBooks > 0)
            Positioned(
              right: 3,
              bottom: 3,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '+$extraBooks',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      );
    } else {
      content = Padding(
        padding: const EdgeInsets.only(left: 5, top: 4),
        child: Align(
          alignment: Alignment.topLeft,
          child: Text(
            '$dayNumber',
            style: TextStyle(
              fontSize: 11,
              fontWeight: isToday ? FontWeight.w800 : FontWeight.w500,
              color: scheme.onSurface.withValues(alpha: isFuture ? 0.25 : 0.55),
            ),
          ),
        ),
      );
    }

    return InkWell(
      borderRadius: radius,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: radius,
          color: entry == null
              ? (dark
                  ? Colors.white.withValues(alpha: 0.05)
                  : AppColors.primary.withValues(alpha: 0.07))
              : null,
          border: isToday
              ? Border.all(color: AppColors.primary, width: 2)
              : null,
        ),
        clipBehavior: Clip.antiAlias,
        child: content,
      ),
    );
  }
}

class _MonthShelf extends StatelessWidget {
  final List<CalendarBookTotal> books;
  const _MonthShelf({required this.books});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final color = Theme.of(context).colorScheme.onSurface;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l.readingCalendarShelfTitle,
          style: GoogleFonts.cormorantGaramond(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        const SizedBox(height: AppSpace.m),
        SizedBox(
          height: 150,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: books.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, i) {
              final t = books[i];
              return SizedBox(
                width: 78,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: _cover(t.book, width: 78, height: 117),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _formatMinutes(t.minutes),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: color.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ErrorBlock extends StatelessWidget {
  final VoidCallback onRetry;
  const _ErrorBlock({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 60),
      child: Column(
        children: [
          Text(l.readingCalendarLoadError, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          TextButton(onPressed: onRetry, child: Text(l.retry)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Feuille « détail du jour »
// ---------------------------------------------------------------------------

class _DaySheet extends StatelessWidget {
  final CalendarDay day;
  const _DaySheet({required this.day});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final raw = DateFormat.yMMMMEEEEd(locale).format(day.date);
    final title = raw.isEmpty ? raw : raw[0].toUpperCase() + raw.substring(1);
    final color = Theme.of(context).colorScheme.onSurface;
    final time = DateFormat.Hm(locale);

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(
              AppSpace.l, 0, AppSpace.l, AppSpace.l),
          children: [
            Text(
              title,
              style: GoogleFonts.cormorantGaramond(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              _formatMinutes(day.minutes),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: color.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: AppSpace.m),
            for (final cs in day.sessions)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: cs.book == null
                    ? const SizedBox(width: 36)
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: _cover(cs.book!, width: 36, height: 54),
                      ),
                title: Text(
                  cs.book?.title ?? '—',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text([
                  '${time.format(cs.session.startTime)}–${time.format(cs.session.endTime!)}',
                  _formatMinutes(cs.minutes),
                  if (cs.session.pagesRead > 0)
                    l.readingCalendarPages(cs.session.pagesRead),
                ].join('  ·  ')),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () async {
                  final nav = Navigator.of(context);
                  final deleted = await nav.push<bool>(MaterialPageRoute(
                    builder: (_) =>
                        SessionDetailPage(session: cs.session, book: cs.book),
                  ));
                  // Session supprimée : on ferme la feuille (le calendrier
                  // se recharge alors tout seul).
                  if (deleted == true && context.mounted) nav.pop();
                },
              ),
          ],
        ),
      ),
    );
  }
}
