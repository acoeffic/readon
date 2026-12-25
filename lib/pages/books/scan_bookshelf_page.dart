// lib/pages/books/scan_bookshelf_page.dart
//
// Créer sa bibliothèque en photographiant une étagère.
// Photo → lecture des tranches (IA) → validation par l'utilisateur → ajout en
// masse (statut « à lire ») → « Par lequel commences-tu ce soir ? ».
//
// Se ferme avec le nombre de livres ajoutés (int) pour que l'appelant
// recharge sa liste.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/book.dart';
import '../../models/feature_flags.dart';
import '../../providers/subscription_provider.dart';
import '../../services/analytics_service.dart';
import '../../services/bookshelf_scan_service.dart';
import '../../services/books_service.dart';
import '../../services/google_books_service.dart';
import '../../services/native_paywall_service.dart';
import '../../services/paywall_controller.dart';
import '../../theme/app_theme.dart';
import '../../widgets/cached_book_cover.dart';
import '../../widgets/constrained_content.dart';
import 'manual_book_search_page.dart';
import 'user_books_page.dart' show BookDetailPage;

enum _Phase { capture, analyzing, review, adding, done }

class ScanBookshelfPage extends StatefulWidget {
  const ScanBookshelfPage({super.key});

  @override
  State<ScanBookshelfPage> createState() => _ScanBookshelfPageState();
}

class _ScanBookshelfPageState extends State<ScanBookshelfPage> {
  final BookshelfScanService _service = BookshelfScanService();
  final BooksService _booksService = BooksService();
  final ImagePicker _picker = ImagePicker();

  _Phase _phase = _Phase.capture;
  List<ShelfCandidate> _candidates = [];
  final List<Book> _addedBooks = [];
  int _failedCount = 0;

  int _progressDone = 0;
  int _progressTotal = 0;

  bool _limitReached = false;

  /// Le scan en cours a consommé le dernier crédit du mois.
  bool _lastFreeScanUsed = false;
  String? _error;

  bool get _isDark => Theme.of(context).brightness == Brightness.dark;
  Color get _textColor =>
      _isDark ? AppColors.textPrimaryDark : Colors.black87;
  Color get _subColor =>
      _isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;

  int get _selectedCount =>
      _candidates.where((c) => c.selected && c.match != null).length;

  // ── Capture + analyse ────────────────────────────────────────────────────

  Future<void> _pick(ImageSource source) async {
    try {
      final file = await _picker.pickImage(
        source: source,
        maxWidth: 2400,
        maxHeight: 2400,
        imageQuality: 85,
      );
      if (file == null || !mounted) return;
      await _analyze(file.path);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _phase = _Phase.capture;
        _error = AppLocalizations.of(context).shelfScanError;
      });
    }
  }

  Future<void> _analyze(String path) async {
    setState(() {
      _phase = _Phase.analyzing;
      _error = null;
      _limitReached = false;
      _progressDone = 0;
      _progressTotal = 0;
    });
    unawaited(AnalyticsService().track(AnalyticsEvent.shelfScanStarted));

    try {
      final detection = await _service.detect(path);
      if (!mounted) return;

      if (detection.books.isEmpty) {
        setState(() {
          _phase = _Phase.capture;
          _error = AppLocalizations.of(context).shelfScanNothingFound;
        });
        return;
      }

      setState(() {
        _progressTotal = detection.books.length;
        _lastFreeScanUsed = detection.remaining == 0;
      });
      final candidates = await _service.resolveAll(
        detection.books,
        isCancelled: () => !mounted,
        onProgress: (done, total) {
          if (!mounted) return;
          setState(() {
            _progressDone = done;
            _progressTotal = total;
          });
        },
      );
      if (!mounted) return;

      unawaited(AnalyticsService().track(
        AnalyticsEvent.shelfScanDetected,
        properties: {
          'detected': detection.books.length,
          'resolved': candidates.where((c) => c.match != null).length,
        },
      ));

      setState(() {
        _candidates = candidates;
        _phase = _Phase.review;
      });
    } on ShelfScanLimitReachedException {
      if (!mounted) return;
      setState(() {
        _phase = _Phase.capture;
        _limitReached = true;
      });
      _trackOffer('shelf_scan_limit');
    } catch (e) {
      debugPrint('ScanBookshelfPage._analyze: $e');
      if (!mounted) return;
      setState(() {
        _phase = _Phase.capture;
        _error = AppLocalizations.of(context).shelfScanError;
      });
    }
  }

  /// Proposition Premium affichée dans la page : on la compte et on repousse
  /// le paywall automatique.
  void _trackOffer(String trigger) {
    if (context.read<SubscriptionProvider>().isPremium) return;
    unawaited(AnalyticsService().track(
      AnalyticsEvent.premiumOfferShown,
      properties: {'trigger': trigger, 'feature': Feature.shelfScan.name},
    ));
    unawaited(PaywallController.noteContextualOffer());
  }

  // ── Validation ───────────────────────────────────────────────────────────

  Future<void> _replaceMatch(ShelfCandidate c) async {
    final query = '${c.detected.title} ${c.detected.author}'.trim();
    final picked = await Navigator.push<GoogleBook>(
      context,
      MaterialPageRoute(
        builder: (_) => ManualBookSearchPage(initialQuery: query),
      ),
    );
    if (picked == null || !mounted) return;
    final duplicate = await _service.isAlreadyInLibrary(picked);
    if (!mounted) return;
    setState(() {
      c.match = picked;
      c.alreadyInLibrary = duplicate;
      c.selected = !duplicate;
    });
  }

  Future<void> _addSelected() async {
    final toAdd =
        _candidates.where((c) => c.selected && c.match != null).toList();
    if (toAdd.isEmpty) return;

    setState(() {
      _phase = _Phase.adding;
      _progressDone = 0;
      _progressTotal = toAdd.length;
      _failedCount = 0;
    });

    var added = 0;
    final addedKeys = <String>{};

    void trackImported() => unawaited(AnalyticsService().track(
          AnalyticsEvent.shelfScanImported,
          properties: {'added': added, 'detected': _candidates.length},
        ));

    for (final c in toAdd) {
      // Même livre coché sur deux lignes : on ne l'ajoute (et ne le compte)
      // qu'une fois.
      final key = c.dedupeKey;
      if (key != null && !addedKeys.add(key)) {
        if (!mounted) {
          trackImported();
          return;
        }
        setState(() => _progressDone++);
        continue;
      }
      try {
        final book = await _booksService.addBookFromGoogleBooks(c.match!);
        // Livres déjà lus avant LexDay : rangés dans « Lus », sans badges.
        // Un échec ici ne doit pas faire échouer l'ajout (le livre reste
        // alors « à lire » dans la bibliothèque).
        try {
          await _booksService.markImportedAsFinished(book.id);
        } catch (e) {
          debugPrint('ScanBookshelfPage: statut "lu" échoué ${book.id}: $e');
        }
        _addedBooks.add(book);
        added++;
      } catch (e) {
        debugPrint('ScanBookshelfPage: ajout "${c.displayTitle}" échoué: $e');
        _failedCount++;
      }
      if (!mounted) {
        // Écran quitté en cours d'ajout : les livres déjà ajoutés restent
        // comptés dans les stats.
        trackImported();
        return;
      }
      setState(() => _progressDone++);
    }

    trackImported();

    if (!mounted) return;
    setState(() => _phase = _Phase.done);
    if (_lastFreeScanUsed) _trackOffer('shelf_scan_last_free');
  }

  void _finish() => Navigator.of(context).pop<List<Book>>(List.of(_addedBooks));

  void _scanAnother() {
    setState(() {
      _candidates = [];
      _error = null;
      _limitReached = false;
      _failedCount = 0;
      _phase = _Phase.capture;
    });
  }

  // ── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final busy = _phase == _Phase.analyzing || _phase == _Phase.adding;

    return PopScope(
      // Pendant l'ajout, on ne quitte pas la page (les ajouts sont en cours).
      // Dès que des livres ont été ajoutés (y compris après « Scanner une
      // autre étagère »), toute sortie renvoie la liste à l'appelant pour qu'il
      // recharge sa bibliothèque : un simple retour ne doit pas la perdre.
      canPop: _phase != _Phase.adding &&
          _phase != _Phase.done &&
          _addedBooks.isEmpty,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop || _phase == _Phase.adding) return;
        _finish();
      },
      child: Scaffold(
        backgroundColor: _isDark ? AppColors.bgDark : AppColors.libraryBg,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          iconTheme: IconThemeData(color: _textColor),
          title: Text(
            l10n.shelfScanTitle,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 18,
              color: _textColor,
            ),
          ),
          automaticallyImplyLeading: !busy && _phase != _Phase.done,
          actions: [
            if (_phase == _Phase.done)
              TextButton(
                onPressed: _finish,
                child: Text(l10n.shelfScanDone),
              ),
          ],
        ),
        body: ConstrainedContent(
          child: SafeArea(child: _buildBody(l10n)),
        ),
      ),
    );
  }

  Widget _buildBody(AppLocalizations l10n) {
    switch (_phase) {
      case _Phase.capture:
        return _buildCapture(l10n);
      case _Phase.analyzing:
        return _buildProgress(
          _progressTotal == 0
              ? l10n.shelfScanAnalyzing
              : l10n.shelfScanResolving(_progressDone, _progressTotal),
          value: _progressTotal == 0 ? null : _progressDone / _progressTotal,
        );
      case _Phase.review:
        return _buildReview(l10n);
      case _Phase.adding:
        return _buildProgress(
          l10n.shelfScanAdding(_progressDone, _progressTotal),
          value: _progressTotal == 0 ? null : _progressDone / _progressTotal,
        );
      case _Phase.done:
        return _buildDone(l10n);
    }
  }

  Widget _buildProgress(String label, {double? value}) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpace.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 220,
              child: LinearProgressIndicator(
                value: value,
                color: AppColors.sageGreen,
                backgroundColor: AppColors.sageGreen.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
            ),
            const SizedBox(height: AppSpace.l),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 15,
                color: _textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Capture ──────────────────────────────────────────────────────────────

  Widget _buildCapture(AppLocalizations l10n) {
    Widget tip(String text) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              const Icon(LucideIcons.check,
                  size: 16, color: AppColors.sageGreen),
              const SizedBox(width: AppSpace.s),
              Expanded(
                child: Text(text,
                    style: TextStyle(
                        fontFamily: 'Inter', fontSize: 14, color: _subColor)),
              ),
            ],
          ),
        );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpace.l),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpace.l),
          const Center(
            child: Icon(LucideIcons.library,
                size: 72, color: AppColors.sageGreen),
          ),
          const SizedBox(height: AppSpace.l),
          Text(
            l10n.shelfScanIntroTitle,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: _textColor,
            ),
          ),
          const SizedBox(height: AppSpace.s),
          Text(
            l10n.shelfScanIntroBody,
            style: TextStyle(
                fontFamily: 'Inter', fontSize: 15, color: _subColor),
          ),
          const SizedBox(height: AppSpace.l),
          tip(l10n.shelfScanTip1),
          tip(l10n.shelfScanTip2),
          tip(l10n.shelfScanTip3),
          if (_error != null) ...[
            const SizedBox(height: AppSpace.l),
            Container(
              padding: const EdgeInsets.all(AppSpace.m),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(AppRadius.m),
              ),
              child: Text(
                _error!,
                style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: AppColors.error),
              ),
            ),
          ],
          if (_limitReached) ...[
            const SizedBox(height: AppSpace.l),
            _buildPremiumCard(
              text: l10n.shelfScanLimitReached,
              cta: l10n.shelfScanSeePremium,
              trigger: 'shelf_scan_limit',
            ),
          ],
          const SizedBox(height: AppSpace.xl),
          FilledButton.icon(
            onPressed: () => _pick(ImageSource.camera),
            icon: const Icon(LucideIcons.camera, size: 18),
            label: Text(l10n.shelfScanTakePhoto),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.sageGreen,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(48),
            ),
          ),
          const SizedBox(height: AppSpace.s),
          OutlinedButton.icon(
            onPressed: () => _pick(ImageSource.gallery),
            icon: const Icon(LucideIcons.image, size: 18),
            label: Text(l10n.shelfScanFromGallery),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.sageGreen,
              side: const BorderSide(color: AppColors.sageGreen),
              minimumSize: const Size.fromHeight(48),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumCard({
    required String text,
    required String cta,
    required String trigger,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppSpace.m),
      decoration: BoxDecoration(
        color: AppColors.gold.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.m),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style:
                TextStyle(fontFamily: 'Inter', fontSize: 14, color: _textColor),
          ),
          const SizedBox(height: AppSpace.s),
          TextButton(
            onPressed: () => NativePaywallService.present(
              context,
              trigger: trigger,
              highlightedFeature: Feature.shelfScan,
            ),
            child: Text(cta),
          ),
        ],
      ),
    );
  }

  // ── Validation ───────────────────────────────────────────────────────────

  /// Ordre d'affichage : les livres sûrs d'abord, puis les incertains, puis
  /// les introuvables, enfin ceux déjà en bibliothèque. L'ordre de l'étagère
  /// est conservé au sein de chaque groupe.
  List<ShelfCandidate> get _orderedCandidates {
    int rank(ShelfCandidate c) {
      if (c.alreadyInLibrary) return 3;
      if (c.match == null) return 2;
      if (c.isUncertain) return 1;
      return 0;
    }

    final indexed = _candidates.asMap().entries.toList()
      ..sort((x, y) {
        final r = rank(x.value).compareTo(rank(y.value));
        return r != 0 ? r : x.key.compareTo(y.key);
      });
    return indexed.map((e) => e.value).toList();
  }

  Widget _buildReview(AppLocalizations l10n) {
    final selected = _selectedCount;
    final ordered = _orderedCandidates;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
              AppSpace.l, AppSpace.s, AppSpace.l, AppSpace.m),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.shelfScanFoundSummary(_candidates.length, selected),
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: _textColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.shelfScanReviewHint,
                  style: TextStyle(
                      fontFamily: 'Inter', fontSize: 13, color: _subColor),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.l),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 14,
              childAspectRatio: 0.5,
            ),
            itemCount: ordered.length,
            itemBuilder: (_, i) => _buildCandidateTile(ordered[i], l10n),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(AppSpace.l),
          child: FilledButton(
            onPressed: selected == 0 ? null : _addSelected,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.sageGreen,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(50),
            ),
            child: Text(l10n.shelfScanAddCount(selected)),
          ),
        ),
      ],
    );
  }

  /// Une couverture = un livre. Touche : retirer / remettre. Pastille loupe :
  /// corriger le livre reconnu. Les cas à surveiller (incertain, introuvable)
  /// se lisent d'un coup d'œil à la pastille ambrée, sans phrase.
  Widget _buildCandidateTile(ShelfCandidate c, AppLocalizations l10n) {
    final match = c.match;
    final enabled = match != null && !c.alreadyInLibrary;
    final isOn = c.selected && enabled;
    final warn = !c.alreadyInLibrary && (match == null || c.isUncertain);

    return GestureDetector(
      onTap: enabled
          ? () => setState(() => c.selected = !c.selected)
          : () => _replaceMatch(c),
      child: Opacity(
        opacity: c.alreadyInLibrary || (!isOn && match != null) ? 0.45 : 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) => Stack(
                  fit: StackFit.expand,
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.s),
                        border: Border.all(
                          color: isOn
                              ? AppColors.sageGreen
                              : Colors.transparent,
                          width: 2.5,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(AppRadius.s),
                        child: match == null
                            ? Container(
                                color: AppColors.sageGreen
                                    .withValues(alpha: 0.12),
                                child: const Icon(LucideIcons.bookOpen,
                                    size: 28, color: AppColors.sageGreen),
                              )
                            : CachedBookCover(
                                imageUrl: match.coverUrl,
                                isbn: match.isbn13,
                                googleId: match.id,
                                title: match.title,
                                author: match.authorsString,
                                width: box.maxWidth,
                                height: box.maxHeight,
                              ),
                      ),
                    ),
                    if (enabled)
                      Positioned(
                        top: 6,
                        right: 6,
                        child: _roundBadge(
                          color: isOn
                              ? AppColors.sageGreen
                              : Colors.black.withValues(alpha: 0.35),
                          child: Icon(
                            isOn ? LucideIcons.check : LucideIcons.plus,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    if (c.alreadyInLibrary)
                      Positioned(
                        top: 6,
                        right: 6,
                        child: _roundBadge(
                          color: Colors.black.withValues(alpha: 0.55),
                          child: const Icon(LucideIcons.library,
                              size: 13, color: Colors.white),
                        ),
                      ),
                    if (warn)
                      Positioned(
                        top: 6,
                        left: 6,
                        child: _roundBadge(
                          color: AppColors.gold,
                          child: const Text('?',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white)),
                        ),
                      ),
                    if (!c.alreadyInLibrary)
                      Positioned(
                        bottom: 6,
                        right: 6,
                        child: GestureDetector(
                          onTap: () => _replaceMatch(c),
                          child: Tooltip(
                            message: l10n.shelfScanWrongBook,
                            child: _roundBadge(
                              color: Colors.black.withValues(alpha: 0.55),
                              child: const Icon(LucideIcons.search,
                                  size: 13, color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              c.displayTitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 11.5,
                height: 1.2,
                fontWeight: FontWeight.w600,
                color: _textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roundBadge({required Color color, required Widget child}) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: child,
    );
  }

  // ── Fin : « Par lequel commences-tu ce soir ? » ─────────────────────────

  Widget _buildDone(AppLocalizations l10n) {
    return ListView(
      padding: const EdgeInsets.all(AppSpace.l),
      children: [
        Text(
          l10n.shelfScanAddedTitle(_addedBooks.length),
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: _textColor,
          ),
        ),
        if (_failedCount > 0) ...[
          const SizedBox(height: 4),
          Text(
            l10n.shelfScanAddedFailed(_failedCount),
            style: TextStyle(
                fontFamily: 'Inter', fontSize: 13, color: _subColor),
          ),
        ],
        if (_addedBooks.isNotEmpty) ...[
          const SizedBox(height: AppSpace.m),
          SizedBox(
            height: 150,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _addedBooks.length,
              separatorBuilder: (_, __) => const SizedBox(width: AppSpace.m),
              itemBuilder: (_, i) {
                final book = _addedBooks[i];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BookDetailPage(book: book),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.s),
                    child: CachedBookCover(
                      imageUrl: book.coverUrl,
                      isbn: book.isbn,
                      googleId: book.googleId,
                      title: book.title,
                      author: book.author,
                      width: 100,
                      height: 150,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
        if (_lastFreeScanUsed &&
            !context.watch<SubscriptionProvider>().isPremium) ...[
          const SizedBox(height: AppSpace.l),
          _buildPremiumCard(
            text: l10n.shelfScanLastFree,
            cta: l10n.shelfScanSeePremium,
            trigger: 'shelf_scan_last_free',
          ),
        ],
        const SizedBox(height: AppSpace.xl),
        OutlinedButton.icon(
          onPressed: _scanAnother,
          icon: const Icon(LucideIcons.camera, size: 18),
          label: Text(l10n.shelfScanAnother),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.sageGreen,
            side: const BorderSide(color: AppColors.sageGreen),
            minimumSize: const Size.fromHeight(48),
          ),
        ),
        const SizedBox(height: AppSpace.s),
        FilledButton(
          onPressed: _finish,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.sageGreen,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(48),
          ),
          child: Text(l10n.shelfScanDone),
        ),
      ],
    );
  }
}
