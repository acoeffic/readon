import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../l10n/app_localizations.dart';
import '../../models/book_series.dart';
import '../../services/series_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/cached_book_cover.dart';
import '../../widgets/constrained_content.dart';
import 'series_detail_page.dart';

/// Liste des séries du lecteur (entrée depuis l'en-tête de la bibliothèque).
class MySeriesPage extends StatefulWidget {
  const MySeriesPage({super.key});

  @override
  State<MySeriesPage> createState() => _MySeriesPageState();
}

class _MySeriesPageState extends State<MySeriesPage> {
  final SeriesService _service = SeriesService();
  List<BookSeries> _series = [];
  bool _loading = true;

  bool get _isDark => Theme.of(context).brightness == Brightness.dark;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await _service.getMySeries();
    if (!mounted) return;
    setState(() {
      _series = list;
      _loading = false;
    });
  }

  Future<void> _open(BookSeries s) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SeriesDetailPage(seriesId: s.id)),
    );
    if (mounted) _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final secondary =
        _isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.bookSeriesTitle)),
      body: ConstrainedContent(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _series.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(LucideIcons.layers,
                              size: 56,
                              color: AppColors.sageGreen.withValues(alpha: 0.5)),
                          const SizedBox(height: 16),
                          Text(l10n.bookSeriesEmptyTitle,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600)),
                          const SizedBox(height: 8),
                          Text(l10n.bookSeriesEmptyBody,
                              textAlign: TextAlign.center,
                              style: TextStyle(color: secondary)),
                        ],
                      ),
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: _load,
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                      itemCount: _series.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (_, i) => _tile(_series[i], l10n, secondary),
                    ),
                  ),
      ),
    );
  }

  Widget _tile(BookSeries s, AppLocalizations l10n, Color secondary) {
    final next = s.nextToRead;
    final cover = next?.book ??
        (s.entries.isNotEmpty ? s.entries.first.book : null);
    return Material(
      color: _isDark ? AppColors.surfaceDark : Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _open(s),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              if (cover != null)
                CachedBookCover(
                  imageUrl: cover.coverUrl,
                  isbn: cover.isbn,
                  googleId: cover.googleId,
                  title: cover.title,
                  author: cover.author,
                  width: 48,
                  height: 70,
                  borderRadius: BorderRadius.circular(4),
                ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: 15)),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: s.progress.clamp(0.0, 1.0),
                        minHeight: 6,
                        backgroundColor:
                            AppColors.sageGreen.withValues(alpha: 0.15),
                        valueColor:
                            const AlwaysStoppedAnimation(AppColors.sageGreen),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      next != null
                          ? '${l10n.bookSeriesProgress(s.finishedCount, s.displayTotal)} · ${l10n.bookSeriesNextVolume}: ${l10n.bookSeriesVolume(formatSeriesVolume(next.volume))}'
                          : s.isComplete
                              ? l10n.bookSeriesCompleted
                              : l10n.bookSeriesProgress(
                                  s.finishedCount, s.displayTotal),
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
    );
  }
}
