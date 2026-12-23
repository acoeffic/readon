import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../l10n/app_localizations.dart';
import '../../models/book_series.dart';
import '../../services/series_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/amazon_affiliate.dart';
import '../../widgets/cached_book_cover.dart';
import '../../widgets/constrained_content.dart';
import '../books/user_books_page.dart';
import '../../widgets/amazon_disclosure.dart';

/// Une série : progression, prochain tome, liste ordonnée des tomes (avec les
/// tomes manquants en filigrane).
class SeriesDetailPage extends StatefulWidget {
  final int seriesId;
  const SeriesDetailPage({super.key, required this.seriesId});

  @override
  State<SeriesDetailPage> createState() => _SeriesDetailPageState();
}

class _SeriesDetailPageState extends State<SeriesDetailPage> {
  final SeriesService _service = SeriesService();
  BookSeries? _series;
  bool _loading = true;

  bool get _isDark => Theme.of(context).brightness == Brightness.dark;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await _service.getSeries(widget.seriesId);
    if (!mounted) return;
    setState(() {
      _series = s;
      _loading = false;
    });
  }

  Future<void> _openBook(SeriesEntry e) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BookDetailPage(book: e.book, initialStatus: e.status),
      ),
    );
    if (mounted) _load();
  }

  Future<void> _editInfo() async {
    final s = _series;
    if (s == null) return;
    final l10n = AppLocalizations.of(context);
    final nameCtrl = TextEditingController(text: s.name);
    final authorCtrl = TextEditingController(text: s.author ?? '');
    final totalCtrl =
        TextEditingController(text: s.totalVolumes?.toString() ?? '');
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.bookSeriesEdit),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                maxLength: 120,
                decoration: InputDecoration(
                    labelText: l10n.bookSeriesNameLabel, counterText: ''),
              ),
              TextField(
                controller: authorCtrl,
                decoration:
                    InputDecoration(labelText: l10n.bookSeriesAuthorLabel),
              ),
              TextField(
                controller: totalCtrl,
                keyboardType: TextInputType.number,
                decoration:
                    InputDecoration(labelText: l10n.bookSeriesTotalLabel),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(MaterialLocalizations.of(ctx).cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.bookSeriesSave),
          ),
        ],
      ),
    );
    // Contrôleurs volontairement non disposés : le dialogue est encore dans
    // son animation de fermeture et les lit toujours.
    final name = nameCtrl.text;
    final author = authorCtrl.text;
    final totalRaw = totalCtrl.text.trim();
    if (ok != true || name.trim().isEmpty) return;
    final total = int.tryParse(totalRaw);
    try {
      await _service.updateSeries(
        s.id,
        name: name,
        author: author,
        totalVolumes: (total != null && total >= 1 && total <= 500)
            ? total
            : null,
        clearTotal: totalRaw.isEmpty,
      );
    } catch (e) {
      debugPrint('Erreur updateSeries: $e');
    }
    if (mounted) _load();
  }

  Future<void> _deleteSeries() async {
    final s = _series;
    if (s == null) return;
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.bookSeriesDelete),
        content: Text(l10n.bookSeriesDeleteConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(MaterialLocalizations.of(ctx).cancelButtonLabel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: Text(l10n.bookSeriesDelete),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await _service.deleteSeries(s.id);
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      debugPrint('Erreur deleteSeries: $e');
    }
  }

  Future<void> _removeEntry(SeriesEntry e) async {
    try {
      await _service.removeBookFromSeries(e.book.id);
    } catch (err) {
      debugPrint('Erreur removeBookFromSeries: $err');
    }
    if (mounted) _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final s = _series;
    return Scaffold(
      appBar: AppBar(
        title: Text(s?.name ?? l10n.bookSeriesTitle),
        actions: [
          if (s != null)
            PopupMenuButton<String>(
              onSelected: (v) {
                if (v == 'edit') _editInfo();
                if (v == 'delete') _deleteSeries();
              },
              itemBuilder: (_) => [
                PopupMenuItem(value: 'edit', child: Text(l10n.bookSeriesEdit)),
                PopupMenuItem(
                    value: 'delete', child: Text(l10n.bookSeriesDelete)),
              ],
            ),
        ],
      ),
      body: ConstrainedContent(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : s == null
                ? const SizedBox.shrink()
                : RefreshIndicator(
                    onRefresh: _load,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                      children: [
                        _header(s, l10n),
                        const SizedBox(height: 16),
                        _nextBlock(s, l10n),
                        ..._rows(s, l10n),
                      ],
                    ),
                  ),
      ),
    );
  }

  Widget _header(BookSeries s, AppLocalizations l10n) {
    final secondary =
        _isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (s.author != null)
          Text(s.author!, style: TextStyle(color: secondary)),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: s.progress.clamp(0.0, 1.0),
            minHeight: 8,
            backgroundColor: AppColors.sageGreen.withValues(alpha: 0.15),
            valueColor: const AlwaysStoppedAnimation(AppColors.sageGreen),
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Text(
              l10n.bookSeriesProgress(s.finishedCount, s.displayTotal),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            if (s.isComplete) ...[
              const SizedBox(width: 8),
              const Icon(LucideIcons.checkCircle2,
                  size: 16, color: AppColors.sageGreen),
              const SizedBox(width: 4),
              Text(l10n.bookSeriesCompleted,
                  style: const TextStyle(color: AppColors.sageGreen)),
            ],
          ],
        ),
      ],
    );
  }

  Widget _nextBlock(BookSeries s, AppLocalizations l10n) {
    final next = s.nextToRead;
    if (next == null) {
      if (s.isComplete) return const SizedBox.shrink();
      double lastFinished = -1;
      for (final e in s.entries) {
        if (e.isFinished && e.volume > lastFinished) lastFinished = e.volume;
      }
      final missing = s.firstMissingAfter(lastFinished);
      if (missing == null) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Text(
          l10n.bookSeriesNextMissing(missing.toString()),
          style: const TextStyle(
              color: AppColors.sageGreen, fontWeight: FontWeight.w600),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Material(
        color: AppColors.sageGreen.withValues(alpha: _isDark ? 0.18 : 0.12),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _openBook(next),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                _cover(next, 48, 70),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.bookSeriesNextVolume.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 11,
                          letterSpacing: 1.1,
                          fontWeight: FontWeight.w600,
                          color: AppColors.sageGreen,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        next.book.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.bookSeriesStartVolume(
                            formatSeriesVolume(next.volume)),
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.sageGreen),
                      ),
                    ],
                  ),
                ),
                const Icon(LucideIcons.chevronRight,
                    color: AppColors.sageGreen),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _cover(SeriesEntry e, double w, double h) {
    return CachedBookCover(
      imageUrl: e.book.coverUrl,
      isbn: e.book.isbn,
      googleId: e.book.googleId,
      title: e.book.title,
      author: e.book.author,
      width: w,
      height: h,
      borderRadius: BorderRadius.circular(4),
    );
  }

  List<Widget> _rows(BookSeries s, AppLocalizations l10n) {
    final secondary =
        _isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;
    final missing = s.missingVolumes;
    // Fusion par numéro de tome : tomes possédés + trous.
    final items = <({double volume, SeriesEntry? entry})>[
      for (final e in s.entries) (volume: e.volume, entry: e),
      for (final v in missing) (volume: v.toDouble(), entry: null),
    ]..sort((a, b) => a.volume.compareTo(b.volume));

    return [
      for (final it in items)
        if (it.entry != null)
          _entryTile(it.entry!, l10n, secondary)
        else
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 64,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                        color: secondary.withValues(alpha: 0.4), width: 1),
                  ),
                  child: Text(
                    formatSeriesVolume(it.volume),
                    style: TextStyle(
                        color: secondary, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.bookSeriesMissingVolume(
                        formatSeriesVolume(it.volume)),
                    style: TextStyle(color: secondary),
                  ),
                ),
                TextButton(
                  onPressed: () => AmazonAffiliate.openForBook(
                    title:
                        '${s.name} ${formatSeriesVolume(it.volume)}',
                    author: s.author,
                    source: AmazonClickSource.seriesMissing,
                  ),
                  style: TextButton.styleFrom(
                      foregroundColor: AppColors.sageGreen),
                  child: Text(l10n.buyOnAmazon),
                ),
              ],
            ),
          ),
      if (missing.isNotEmpty) const AmazonDisclosure(),
    ];
  }

  Widget _entryTile(
      SeriesEntry e, AppLocalizations l10n, Color secondary) {
    final (IconData icon, Color color) = e.isFinished
        ? (LucideIcons.checkCircle2, AppColors.sageGreen)
        : e.isReading
            ? (LucideIcons.bookOpen, AppColors.gold)
            : e.isAbandoned
                ? (LucideIcons.xCircle, secondary)
                : (LucideIcons.circle, secondary);
    return InkWell(
      onTap: () => _openBook(e),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            _cover(e, 44, 64),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.bookSeriesVolume(formatSeriesVolume(e.volume)),
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: secondary),
                  ),
                  Text(
                    e.book.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            Icon(icon, size: 20, color: color),
            PopupMenuButton<String>(
              onSelected: (_) => _removeEntry(e),
              itemBuilder: (_) => [
                PopupMenuItem(
                    value: 'remove', child: Text(l10n.bookSeriesRemoveBook)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
