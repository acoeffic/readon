import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';
import '../models/book.dart';
import '../models/book_series.dart';
import '../pages/series/series_detail_page.dart';
import '../pages/series/series_editor_sheet.dart';
import '../services/series_service.dart';
import '../theme/app_theme.dart';
import '../utils/series_detector.dart';

/// Bloc « série » de la fiche livre :
///  - livre déjà rangé → « Tome n · Nom », progression et prochain tome ;
///  - sinon, si le titre ressemble à un tome → proposition à confirmer ;
///  - sinon → lien discret « Ajouter à une série ».
///
/// À n'afficher que pour un livre présent dans la bibliothèque.
class BookSeriesCard extends StatefulWidget {
  final Book book;
  const BookSeriesCard({super.key, required this.book});

  @override
  State<BookSeriesCard> createState() => _BookSeriesCardState();
}

class _BookSeriesCardState extends State<BookSeriesCard> {
  final SeriesService _service = SeriesService();
  BookSeries? _series;
  List<BookSeries> _mine = [];
  SeriesGuess? _guess;
  bool _loading = true;
  bool _dismissed = false;

  String get _dismissKey => 'series_suggest_dismissed_${widget.book.id}';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final mine = await _service.getMySeries();
    BookSeries? current;
    for (final s in mine) {
      if (s.entryForBook(widget.book.id) != null) {
        current = s;
        break;
      }
    }
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _mine = mine;
      _series = current;
      _guess = current == null ? SeriesDetector.detect(widget.book.title) : null;
      _dismissed = prefs.getBool(_dismissKey) ?? false;
      _loading = false;
    });
  }

  Future<void> _dismiss() async {
    setState(() => _dismissed = true);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_dismissKey, true);
  }

  Future<void> _openEditor({SeriesGuess? guess}) async {
    final current = _series;
    final saved = await showSeriesEditorSheet(
      context,
      book: widget.book,
      mine: _mine,
      current: current,
      currentVolume: current?.entryForBook(widget.book.id)?.volume,
      guess: guess,
    );
    if (saved == true && mounted) _load();
  }

  Future<void> _openSeries() async {
    final s = _series;
    if (s == null) return;
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SeriesDetailPage(seriesId: s.id)),
    );
    if (mounted) _load();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondary =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;

    final s = _series;
    if (s != null) {
      final entry = s.entryForBook(widget.book.id);
      final next = entry == null ? s.nextToRead : s.nextAfter(entry.volume);
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Material(
          color: AppColors.sageGreen.withValues(alpha: isDark ? 0.18 : 0.12),
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: _openSeries,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  const Icon(LucideIcons.layers, color: AppColors.sageGreen),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry == null
                              ? s.name
                              : l10n.bookSeriesInSeries(
                                  s.name, formatSeriesVolume(entry.volume)),
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          next != null
                              ? '${l10n.bookSeriesProgress(s.finishedCount, s.displayTotal)} · ${l10n.bookSeriesNextVolume}: ${l10n.bookSeriesVolume(formatSeriesVolume(next.volume))}'
                              : l10n.bookSeriesProgress(
                                  s.finishedCount, s.displayTotal),
                          style: TextStyle(fontSize: 12, color: secondary),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.bookSeriesEdit,
                    icon: Icon(LucideIcons.pencil, size: 18, color: secondary),
                    onPressed: _openEditor,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final guess = _guess;
    if (guess != null && !_dismissed) {
      final volume = formatSeriesVolume(guess.volume);
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.sageGreen.withValues(alpha: 0.5)),
          ),
          child: Row(
            children: [
              const Icon(LucideIcons.layers, color: AppColors.sageGreen),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.bookSeriesSuggestTitle,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(
                      guess.name != null
                          ? l10n.bookSeriesSuggestBody(guess.name!, volume)
                          : l10n.bookSeriesSuggestBodyNoName(volume),
                      style: TextStyle(fontSize: 12, color: secondary),
                    ),
                    const SizedBox(height: 6),
                    TextButton(
                      onPressed: () => _openEditor(guess: guess),
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(0, 32),
                        foregroundColor: AppColors.sageGreen,
                      ),
                      child: Text(l10n.bookSeriesAddCta),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(Icons.close, size: 18, color: secondary),
                onPressed: _dismiss,
              ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          onPressed: _openEditor,
          icon: const Icon(LucideIcons.layers, size: 16),
          label: Text(l10n.bookSeriesAddCta),
          style: TextButton.styleFrom(foregroundColor: AppColors.sageGreen),
        ),
      ),
    );
  }
}

/// Carte « Prochain tome » de l'écran de fin de livre : si le livre terminé
/// appartient à une série et qu'un tome suivant est dans la bibliothèque,
/// propose de l'ouvrir. Invisible sinon.
class NextVolumeCard extends StatefulWidget {
  final Book book;
  final bool isDark;
  const NextVolumeCard({super.key, required this.book, required this.isDark});

  @override
  State<NextVolumeCard> createState() => _NextVolumeCardState();
}

class _NextVolumeCardState extends State<NextVolumeCard> {
  BookSeries? _series;
  SeriesEntry? _next;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await SeriesService().getSeriesForBook(widget.book.id);
    final entry = s?.entryForBook(widget.book.id);
    if (!mounted || s == null || entry == null) return;
    final next = s.nextAfter(entry.volume);
    if (next == null) return;
    setState(() {
      _series = s;
      _next = next;
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = _series;
    final next = _next;
    if (s == null || next == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final secondary = widget.isDark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondary;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Material(
        color: AppColors.sageGreen.withValues(alpha: widget.isDark ? 0.18 : 0.12),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SeriesDetailPage(seriesId: s.id),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const Icon(LucideIcons.layers, color: AppColors.sageGreen),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.bookSeriesStartVolume(
                            formatSeriesVolume(next.volume)),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${s.name} · ${l10n.bookSeriesProgress(s.finishedCount, s.displayTotal)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: secondary),
                      ),
                    ],
                  ),
                ),
                Icon(LucideIcons.chevronRight, color: secondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
