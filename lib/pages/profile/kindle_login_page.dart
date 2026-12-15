import 'dart:async';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../l10n/app_localizations.dart';
import '../../services/kindle_auto_sync_service.dart';
import '../../services/kindle_webview_service.dart';
import '../../services/analytics_service.dart';
import '../../services/books_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/constrained_content.dart';
import 'kindle_book_review_page.dart';

/// Étapes visibles du sync Kindle
enum _SyncPhase {
  login,       // L'utilisateur se connecte sur Amazon
  connecting,  // Post-login, redirection en cours
  syncing,     // Extraction parallèle (library + insights)
  importing,   // Import dans Supabase
  done,        // Terminé
  error,       // Erreur avec possibilité de retry
}

class KindleLoginPage extends StatefulWidget {
  const KindleLoginPage({super.key, this.source = 'unknown'});

  /// D'où l'utilisateur arrive (settings, onboarding, post_session_sheet,
  /// expired_banner) — propriété des events PostHog de l'entonnoir.
  final String source;

  @override
  State<KindleLoginPage> createState() => _KindleLoginPageState();
}

class _KindleLoginPageState extends State<KindleLoginPage>
    with SingleTickerProviderStateMixin {
  final KindleWebViewService _service = KindleWebViewService();
  late final AnimationController _pulseController;

  // WebView principale (login → library)
  late final WebViewController _libraryController;
  // WebView secondaire (insights, en parallèle)
  late final WebViewController _insightsController;

  _SyncPhase _phase = _SyncPhase.login;
  bool _isLoading = true;
  int _booksFound = 0;
  int _importDone = 0;
  int _importTotal = 0;
  String? _errorMessage;
  bool _parallelStarted = false;
  bool _finalized = false;
  Timer? _timeoutTimer;

  // Entonnoir PostHog (cf. AnalyticsEvent.kindleConnect*)
  final Stopwatch _clock = Stopwatch()..start();
  final Set<String> _steps = {};
  final Set<String> _failedReasons = {};
  String _lastStep = 'opened';
  bool _outcomeTracked = false;

  // Timeout global : 60s après le début de l'extraction
  static const Duration _extractionTimeout = Duration(seconds: 60);
  static const Duration _insightsGrace = Duration(seconds: 3);
  Timer? _insightsGraceTimer;

  // Résultats des extractions parallèles
  List<KindleBookProgress>? _libraryBooks;
  KindleReadingData? _insightsData;

  // URLs
  static const String _kindleLibraryUrl =
      'https://read.amazon.com/kindle-library';
  static const String _readingInsightsUrl =
      'https://www.amazon.com/kindle/reading/insights';

  // Vraie UA macOS Safari : matche ce que WKWebView est réellement au niveau
  // moteur (WebKit). L'ancienne UA Chrome desktop poussait Amazon à servir une
  // version optimisée Chrome dont les CSS/JS échouent silencieusement sur
  // WebKit iOS → page de signin avec 100k chars de HTML mais rendu blanc.
  static const String _userAgent =
      'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) '
      'AppleWebKit/605.1.15 (KHTML, like Gecko) '
      'Version/17.6 Safari/605.1.15';

  @override
  void initState() {
    super.initState();

    unawaited(AnalyticsService().track(
      AnalyticsEvent.kindleConnectStarted,
      properties: {'source': widget.source},
    ));

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    // WebView principale : login puis library
    _libraryController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setUserAgent(_userAgent)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            if (mounted) setState(() => _isLoading = true);
          },
          onPageFinished: (url) => _onLibraryPageFinished(url),
          onWebResourceError: (error) {
            // Sous-ressources (pub bloquée…) et navigations remplacées
            // (-999, iOS) ne sont pas des échecs de connexion.
            if (error.isForMainFrame != false && error.errorCode != -999) {
              _trackFailed('webview_error', detail: 'code_${error.errorCode}');
            }
            if (mounted) {
              setState(() {
                _isLoading = false;
                _errorMessage = error.description;
              });
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(_kindleLibraryUrl));

    // WebView secondaire : sera lancée après login pour insights
    _insightsController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setUserAgent(_userAgent)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) => _onInsightsPageFinished(url),
          onWebResourceError: (_) {
            debugPrint('Kindle insights webview error');
          },
        ),
      );
  }

  @override
  void dispose() {
    _timeoutTimer?.cancel();
    _insightsGraceTimer?.cancel();
    _pulseController.dispose();
    // Page fermée sans issue (ni succès ni import partiel) : `last_step` dit
    // où l'utilisateur est parti.
    if (!_outcomeTracked) {
      unawaited(AnalyticsService().track(
        AnalyticsEvent.kindleConnectAbandoned,
        properties: {..._baseProps(), 'last_step': _lastStep},
      ));
    }
    super.dispose();
  }

  // ─── Entonnoir de connexion (PostHog) ────────────────────────────────

  Map<String, Object> _baseProps() => {
        'source': widget.source,
        'elapsed_s': _clock.elapsed.inSeconds,
      };

  /// Une étape n'est comptabilisée qu'une fois par tentative.
  void _trackStep(String step, {Map<String, Object>? extra}) {
    if (!_steps.add(step)) return;
    _lastStep = step;
    unawaited(AnalyticsService().track(
      AnalyticsEvent.kindleConnectStep,
      properties: {..._baseProps(), 'step': step, ...?extra},
    ));
  }

  /// `detail` : jamais de message d'erreur brut (peut contenir des données
  /// utilisateur) — un code ou un type d'exception seulement.
  void _trackFailed(String reason, {String? detail}) {
    if (!_failedReasons.add(reason)) return;
    final lastStep = _lastStep;
    _lastStep = 'error';
    unawaited(AnalyticsService().track(
      AnalyticsEvent.kindleConnectFailed,
      properties: {
        ..._baseProps(),
        'reason': reason,
        'last_step': lastStep,
        if (detail != null) 'detail': detail,
      },
    ));
  }

  void _trackSucceeded({
    required int books,
    required bool isFirstSync,
    bool partial = false,
  }) {
    if (_outcomeTracked) return;
    _outcomeTracked = true;
    unawaited(AnalyticsService().track(
      AnalyticsEvent.kindleConnectSucceeded,
      properties: {
        ..._baseProps(),
        'books': books,
        'first_sync': isFirstSync,
        'partial': partial,
      },
    ));
  }

  /// Pages de vérification Amazon (code, captcha…), nommées d'après le chemin
  /// de l'URL — pas d'après ce qu'elles affichent. `null` : page ordinaire.
  static String? _challengeKind(String url) {
    final u = url.toLowerCase();
    if (u.contains('/ap/mfa')) return 'mfa';
    if (u.contains('/ap/cvf')) return 'cvf';
    if (u.contains('/ap/challenge')) return 'challenge';
    if (u.contains('captcha')) return 'captcha';
    if (u.contains('/ap/forgotpassword')) return 'forgot_password';
    return null;
  }

  // ─── Navigation handlers ──────────────────────────────────────────

  Future<void> _onLibraryPageFinished(String url) async {
    if (mounted) setState(() => _isLoading = false);

    // Mesure seulement : une page de vérification Amazon est notée, le
    // traitement ci-dessous reste inchangé.
    final challenge = _challengeKind(url);
    if (challenge != null) _trackStep('challenge_$challenge');

    // On raisonne sur host + path, jamais sur `url.contains(...)` : les pages
    // de vérification Amazon (/ap/mfa, /ap/cvf…) portent `read.amazon.com`
    // dans leur paramètre `return_to`, ce qui les faisait passer pour la
    // bibliothèque → phase « syncing » → WebView masquée avant la saisie du
    // code SMS (écran de chargement infini, aucun champ pour le code).
    final uri = Uri.tryParse(url);
    final host = (uri?.host ?? '').toLowerCase();
    final path = uri?.path ?? '';

    // Cas 1 : page de login / vérification Amazon (signin, register, mfa,
    // cvf, challenge…) → la WebView reste visible pour que la personne
    // puisse saisir son mot de passe ou son code.
    if (path.startsWith('/ap/')) {
      if (path.startsWith('/ap/signin') || path.startsWith('/ap/register')) {
        _trackStep('signin_shown');
      }
      if (mounted) setState(() => _phase = _SyncPhase.login);
      return;
    }

    // Cas 2a : Landing Amazon (non-auth) → clic sur "Sign in" pour rediriger
    // vers le form de signin (avec le bon assoc_handle géré par Amazon).
    if (host == 'read.amazon.com' && path.startsWith('/landing')) {
      if (mounted) setState(() => _phase = _SyncPhase.login);
      try {
        await _libraryController.runJavaScriptReturningResult(
            KindleWebViewService.clickSignInScript);
      } catch (e) {
        debugPrint('Kindle signin click error: $e');
      }
      return;
    }

    // Cas 2b : Kindle Cloud Reader (URL kindle-library) → on est authentifié,
    // lancer l'extraction. L'URL elle-même est le signal d'auth (Amazon
    // redirige les non-auth vers /landing, jamais /kindle-library).
    if (host == 'read.amazon.com') {
      if (_phase == _SyncPhase.login || _phase == _SyncPhase.connecting) {
        _trackStep('authenticated');
        if (mounted) setState(() => _phase = _SyncPhase.syncing);
        _startParallelExtraction();
      }
      return;
    }

    // Cas 3 : Reading Insights (redirigé après login)
    if (path.startsWith('/kindle/reading/insights')) {
      if (_phase == _SyncPhase.login) {
        setState(() => _phase = _SyncPhase.connecting);
        await _libraryController.loadRequest(Uri.parse(_kindleLibraryUrl));
      }
      return;
    }

    // Cas 4 : post-login, page Amazon quelconque
    if (host.endsWith('amazon.com') || host.endsWith('amazon.fr')) {
      if (_phase == _SyncPhase.login) {
        setState(() => _phase = _SyncPhase.connecting);
        await _libraryController.loadRequest(Uri.parse(_kindleLibraryUrl));
      }
    }
  }

  Future<void> _onInsightsPageFinished(String url) async {
    // On attend que la page insights se charge pour extraire
    if (Uri.tryParse(url)?.path.startsWith('/kindle/reading/insights') ??
        false) {
      await Future.delayed(const Duration(milliseconds: 300));
      await _extractInsights();
    }
  }

  // ─── Extraction parallèle ─────────────────────────────────────────

  /// Lance les deux extractions en parallèle
  void _startParallelExtraction() {
    if (_parallelStarted) return;
    _parallelStarted = true;

    // Timeout de sécurité
    _timeoutTimer = Timer(_extractionTimeout, _onTimeout);

    // Lancer insights dans la WebView secondaire (cookies partagés)
    _insightsController.loadRequest(Uri.parse(_readingInsightsUrl));

    // Lancer library dans la WebView principale
    _extractLibrary();
  }

  /// Timeout : finaliser avec ce qu'on a, ou afficher une erreur
  void _onTimeout() {
    if (!mounted || _finalized) return;
    debugPrint('Kindle: extraction timeout after ${_extractionTimeout.inSeconds}s');

    // Si on a des livres, on finalise avec les données partielles
    if (_libraryBooks != null && _libraryBooks!.isNotEmpty) {
      _insightsData ??= KindleReadingData();
      _tryFinalize();
    } else {
      _trackFailed('timeout_no_books');
      setState(() {
        _phase = _SyncPhase.error;
        _errorMessage = null; // Le message d'erreur est géré par _getPhaseTitle
      });
    }
  }

  /// Réinitialiser et relancer l'extraction
  void _retry() {
    // Nouvelle tentative : les étapes et les raisons d'échec se recomptent.
    _steps.clear();
    _failedReasons.clear();
    _trackStep('retry');
    setState(() {
      _phase = _SyncPhase.login;
      _parallelStarted = false;
      _finalized = false;
      _libraryBooks = null;
      _insightsData = null;
      _booksFound = 0;
      _importDone = 0;
      _importTotal = 0;
      _errorMessage = null;
    });
    _timeoutTimer?.cancel();
    _libraryController.loadRequest(Uri.parse(_kindleLibraryUrl));
  }

  /// Scroll progressif avec early termination
  Future<void> _scrollToBottom(
    WebViewController controller, {
    bool scrollBack = true,
  }) async {
    int noChangeCount = 0;
    String lastResult = '';

    for (int i = 0; i < 30; i++) {
      try {
        final result = await controller.runJavaScriptReturningResult(
          KindleWebViewService.scrollStepScript,
        );
        await Future.delayed(const Duration(milliseconds: 100));
        final resultStr = result.toString();

        if (resultStr.contains('atBottom":true') ||
            resultStr.contains('atBottom:true')) break;

        if (resultStr == lastResult) {
          noChangeCount++;
          if (noChangeCount >= 3) break;
        } else {
          noChangeCount = 0;
        }
        lastResult = resultStr;
      } catch (_) {
        break;
      }
    }
    if (scrollBack) {
      try {
        await controller.runJavaScriptReturningResult(
          KindleWebViewService.scrollToTopScript,
        );
      } catch (_) {}
    }
  }

  /// Polling rapide pour détecter le chargement de la library
  Future<bool> _waitForLibraryLoaded() async {
    for (int i = 0; i < 25; i++) {
      try {
        final result = await _libraryController.runJavaScriptReturningResult(
          KindleWebViewService.checkLibraryLoadedScript,
        );
        debugPrint('Kindle check ($i): $result');
        if (result.toString().contains('"loaded":true')) return true;
      } catch (e) {
        debugPrint('Kindle check error: $e');
      }
      await Future.delayed(const Duration(milliseconds: 200));
    }
    return false;
  }

  /// Extraction de la bibliothèque (WebView principale)
  Future<void> _extractLibrary() async {
    try {
      // API JSON d'abord (ASIN, titres, couvertures) : elle ne dépend pas du
      // rendu de la page, inutile d'attendre la bibliothèque ni de scroller.
      var books = await _service.fetchLibraryViaJson(
        _libraryController,
        shouldAbort: () => !mounted,
      );
      if (books.isEmpty) {
        // Repli DOM : là il faut le rendu complet et toutes les tuiles.
        await _waitForLibraryLoaded();
        await _scrollToBottom(_libraryController);
        await Future.delayed(const Duration(milliseconds: 300));
        final result = await _libraryController.runJavaScriptReturningResult(
          KindleWebViewService.extractKindleLibraryScript,
        );
        debugPrint('=== KINDLE LIBRARY RESULT (DOM) ===');
        debugPrint(result.toString());
        books = _service.parseKindleLibraryResult(result.toString());
      }
      debugPrint('Kindle Library: ${books.length} livres extraits');
      _trackStep('library_extracted', extra: {'books': books.length});

      _libraryBooks = books;

      if (mounted) {
        setState(() => _booksFound = books.length);
      }

      // Les insights (séries, livres terminés) sont accessoires : on ne
      // bloque pas l'import dessus plus de quelques secondes.
      if (books.isNotEmpty) {
        _insightsGraceTimer?.cancel();
        _insightsGraceTimer = Timer(_insightsGrace, () {
          if (!mounted || _finalized || _insightsData != null) return;
          debugPrint('Kindle: insights trop lents, on finalise sans');
          _insightsData = KindleReadingData();
          _tryFinalize();
        });
      }

      // Vérifier si les deux extractions sont terminées
      _tryFinalize();
    } catch (e) {
      debugPrint('Kindle library extraction error: $e');
      _libraryBooks = []; // Vide en cas d'erreur
      _tryFinalize();
    }
  }

  /// Extraction des insights (WebView secondaire)
  Future<void> _extractInsights() async {
    try {
      await _scrollToBottom(_insightsController, scrollBack: false);
      await Future.delayed(const Duration(milliseconds: 200));

      final result = await _insightsController.runJavaScriptReturningResult(
        KindleWebViewService.extractionScript,
      );
      debugPrint('=== KINDLE INSIGHTS RESULT ===');
      debugPrint(result.toString());

      _insightsData = _service.parseExtractionResult(result.toString());
      debugPrint('Kindle Insights: streaks=${_insightsData?.daysStreak}');

      _tryFinalize();
    } catch (e) {
      debugPrint('Kindle insights extraction error: $e');
      _insightsData = KindleReadingData(); // Vide en cas d'erreur
      _tryFinalize();
    }
  }

  /// Appelée quand une extraction se termine — finalise si les deux sont prêtes
  Future<void> _tryFinalize() async {
    // Attendre que les DEUX extractions soient terminées
    if (_libraryBooks == null || _insightsData == null) return;
    // Guard contre les appels multiples
    if (_finalized) return;
    _finalized = true;
    _timeoutTimer?.cancel();
    _insightsGraceTimer?.cancel();

    var books = _libraryBooks!;
    final insights = _insightsData;
    final booksService = BooksService();
    final lastSync = await _service.getLastSyncDate();
    final isFirstSync = lastSync == null;

    try {
      // Page de validation manuelle : on n'affiche la review que s'il y a
      // au moins un livre détecté qui n'est pas déjà dans la bibliothèque
      // LexDay de l'utilisateur. Sinon on file droit en import (cas re-sync
      // où on ne fait que mettre à jour les statuts des livres existants).
      if (books.isNotEmpty && mounted) {
        final existingTitles =
            await booksService.findExistingKindleTitlesForCurrentUser(
          books.map((b) => b.title).toList(),
        );
        final newBooks = books
            .where((b) => !existingTitles.contains(b.title))
            .toList();

        if (newBooks.isNotEmpty && mounted) {
          _trackStep('review_shown', extra: {'new_books': newBooks.length});
          final accepted = await Navigator.push<Set<String>>(
            context,
            MaterialPageRoute(
              builder: (_) => KindleBookReviewPage(
                newBooks: newBooks,
                isFirstSync: isFirstSync,
                readTitles: insights?.books
                        .map((b) => b.title.toLowerCase())
                        .toSet() ??
                    const {},
              ),
            ),
          );
          if (accepted == null) {
            // L'utilisateur a fermé la page sans valider → on annule l'import.
            if (mounted) Navigator.pop(context);
            return;
          }
          // Garder les livres existants (pour mises à jour de statut) + les
          // nouveaux livres explicitement cochés par l'utilisateur.
          books = books
              .where((b) =>
                  existingTitles.contains(b.title) ||
                  accepted.contains(b.title))
              .toList();
        }
      }

      if (mounted) setState(() => _phase = _SyncPhase.importing);
      _trackStep('importing');

      // Import des livres dans Supabase
      if (books.isNotEmpty) {
        // `cacheBooksOnly` et non `saveLocally` : à ce stade les streaks ne
        // sont pas encore extraites. `saveLocally` écraserait les streaks en
        // cache avec des nulls ET poserait `kindle_last_sync`, ce qui
        // verrouillerait l'auto-sync 24 h sur des données incomplètes si
        // l'import qui suit échoue.
        await _service.cacheBooksOnly(books);

        final imported = await booksService.importKindleBooks(
          books,
          isFirstSync: isFirstSync,
          onProgress: (done, total) {
            if (!mounted) return;
            setState(() {
              _importDone = done;
              _importTotal = total;
            });
          },
        );
        debugPrint('Kindle: $imported nouveaux livres importés (firstSync: $isFirstSync)');
      }

      // Marquer les livres terminés depuis insights
      if (insights != null && insights.books.isNotEmpty) {
        await booksService.markBooksAsFinished(insights.books);
      }

      // Construire les données finales
      final finalData = KindleReadingData(
        booksReadThisYear: insights?.booksReadThisYear,
        currentStreak: insights?.currentStreak,
        weeksStreak: insights?.weeksStreak,
        daysStreak: insights?.daysStreak,
        longestStreak: insights?.longestStreak,
        totalDaysRead: insights?.totalDaysRead,
        totalMinutesRead: insights?.totalMinutesRead,
        books: books,
      );

      await _service.saveLocally(finalData);
      // Cette page n'a pas de phase surlignages, et `saveLocally` vient de
      // poser `kindle_last_sync` (verrou 24 h de l'auto-sync). Sans ce flag,
      // un utilisateur qui connecte son Kindle ne verrait ses surlignages que
      // le lendemain. Le notify déclenche l'auto-sync (avec sa phase
      // highlights) dès le retour à MainNavigation.
      // Une reconnexion volontaire vaut consentement : si l'utilisateur avait
      // coupé la synchro depuis le bandeau « session expirée », on la ré-arme.
      await KindleAutoSyncService().setAutoSyncEnabled(true);
      await KindleAutoSyncService().clearExpiredNotified();
      await KindleAutoSyncService().markHighlightsPending();
      KindleAutoSyncService.notifyConnected();
      try {
        await _service.saveToSupabase(finalData);
      } catch (e) {
        debugPrint('Kindle: Supabase save failed (non-critical): $e');
      }

      _trackSucceeded(books: books.length, isFirstSync: isFirstSync);
      if (mounted) {
        setState(() {
          _booksFound = books.length;
          _phase = _SyncPhase.done;
        });
        await Future.delayed(const Duration(milliseconds: 800));
        if (mounted) Navigator.pop(context, finalData);
      }
    } catch (e) {
      debugPrint('Kindle finalization error: $e');
      // Retourner quand même ce qu'on a
      if (books.isNotEmpty && mounted) {
        final partialData = KindleReadingData(books: books);
        // La bibliothèque vient bien d'une session authentifiée : on marque le
        // Kindle comme connecté même si l'import a échoué, sinon
        // `shouldAutoSync` sortirait à vie sur « Kindle jamais connecté sur ce
        // device » et l'auto-sync ne se déclencherait plus jamais.
        try {
          await _service.saveLocally(partialData);
          // Même logique que le chemin nominal : l'auto-sync qui suivra
          // rejouera l'import complet (idempotent) ET les surlignages.
          // Même consentement implicite que le chemin nominal.
          await KindleAutoSyncService().setAutoSyncEnabled(true);
          // Reconnexion réussie : sans ce reset, l'écran des réglages garde
          // « session expirée » jusqu'au prochain sync complet.
          await KindleAutoSyncService().clearExpiredNotified();
          await KindleAutoSyncService().markHighlightsPending();
          KindleAutoSyncService.notifyConnected();
        } catch (e) {
          debugPrint('Kindle: saveLocally partiel échoué: $e');
        }
        _trackSucceeded(
          books: books.length,
          isFirstSync: isFirstSync,
          partial: true,
        );
        setState(() => _phase = _SyncPhase.done);
        await Future.delayed(const Duration(milliseconds: 500));
        if (mounted) Navigator.pop(context, partialData);
      } else if (mounted) {
        _trackFailed('finalize_error', detail: e.runtimeType.toString());
        setState(() {
          _phase = _SyncPhase.error;
          _errorMessage = e.toString();
        });
      }
    }
  }

  // ─── UI ───────────────────────────────────────────────────────────

  bool get _showWebView => _phase == _SyncPhase.login;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.kindleLoginTitle),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ConstrainedContent(
        child: Stack(
        // StackFit.expand est indispensable : sinon le Stack se sized sur ses
        // enfants non-positioned (ici seulement l'Offstage des insights qui
        // est à 0×0), donc Positioned.fill fill du zéro et la WebView se
        // retrouve avec un viewport 0×0 → page Amazon chargée mais invisible.
        fit: StackFit.expand,
        children: [
          // WebView principale (login → library) — visible pendant le login
          Positioned.fill(
            child: Offstage(
              offstage: !_showWebView,
              child: Column(
                children: [
                  _buildTrustBanner(l10n),
                  Expanded(
                    child: Stack(
                      children: [
                        WebViewWidget(controller: _libraryController),
                        if (_isLoading) const LinearProgressIndicator(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // WebView secondaire (insights) — toujours cachée
          Offstage(
            offstage: true,
            child: SizedBox(
              width: 1,
              height: 1,
              child: WebViewWidget(controller: _insightsController),
            ),
          ),

          // Overlay de progression
          if (!_showWebView) _buildProgressOverlay(l10n),
        ],
      ),
      ),
    );
  }

  /// Bandeau de réassurance affiché pendant le login Amazon
  Widget _buildTrustBanner(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.l,
        vertical: AppSpace.s + 2,
      ),
      decoration: BoxDecoration(
        color: AppColors.accentLight.withValues(alpha: 0.7),
        border: Border(
          bottom: BorderSide(
            color: AppColors.primary.withValues(alpha: 0.2),
          ),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.lock_outline,
            size: 15,
            color: AppColors.primary.withValues(alpha: 0.8),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l10n.kindleTrustBanner,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.primary.withValues(alpha: 0.9),
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Overlay de progression avec stepper animé
  Widget _buildProgressOverlay(AppLocalizations l10n) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.xl),
          child: Column(
            children: [
              const Spacer(flex: 2),

              // Icône animée
              AnimatedBuilder(
                animation: _pulseController,
                builder: (context, child) {
                  final scale = 1.0 + _pulseController.value * 0.08;
                  return Transform.scale(scale: scale, child: child);
                },
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: AppColors.accentLight.withValues(alpha: 0.6),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _phase == _SyncPhase.done
                        ? Icons.check_rounded
                        : _phase == _SyncPhase.error
                            ? Icons.refresh_rounded
                            : Icons.menu_book_rounded,
                    color: _phase == _SyncPhase.error
                        ? Colors.orange
                        : AppColors.primary,
                    size: 42,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Compteur de livres
              if (_booksFound > 0) ...[
                Text(
                  '$_booksFound',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontSize: 48,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.kindleBooksFound(_booksFound),
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 28),
              ],

              // Message principal
              Text(
                _getPhaseTitle(l10n),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
              ),
              const SizedBox(height: 10),
              Text(
                _getPhaseSubtitle(l10n),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black45,
                  height: 1.5,
                ),
              ),

              // Détail technique de l'erreur. Sans ça, `_errorMessage` était
              // écrit à trois endroits et lu nulle part : une erreur WebView
              // pendant le login ne produisait qu'un écran muet, sans le
              // moindre indice sur ce qui avait échoué.
              if (_phase == _SyncPhase.error && _errorMessage != null) ...[
                const SizedBox(height: 12),
                Text(
                  _errorMessage!,
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black38,
                    height: 1.4,
                  ),
                ),
              ],

              // Décompte de l'import : « 42 / 180 » + barre de progression
              if (_phase == _SyncPhase.importing && _importTotal > 0) ...[
                const SizedBox(height: 20),
                Text(
                  '$_importDone / $_importTotal',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  child: LinearProgressIndicator(
                    value: _importDone / _importTotal,
                    minHeight: 6,
                    backgroundColor: Colors.black12,
                    color: AppColors.primary,
                  ),
                ),
              ],

              const SizedBox(height: 36),

              // Stepper horizontal
              _buildStepper(l10n),

              // Bouton Réessayer en cas d'erreur
              if (_phase == _SyncPhase.error) ...[
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: AppSpace.m),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                    ),
                    onPressed: _retry,
                    icon: const Icon(Icons.refresh, size: 20),
                    label: Text(
                      l10n.kindleRetryButton,
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],

              const Spacer(flex: 3),
            ],
          ),
        ),
      ),
    );
  }

  /// Stepper horizontal montrant la progression
  Widget _buildStepper(AppLocalizations l10n) {
    final steps = [
      (l10n.kindleStepLibrary, _SyncPhase.syncing),
      (l10n.kindleStepImport, _SyncPhase.importing),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 0; i < steps.length; i++) ...[
          if (i > 0)
            Container(
              width: 32,
              height: 2,
              color: _isStepDone(steps[i].$2)
                  ? AppColors.primary
                  : Colors.black12,
            ),
          _buildStepDot(steps[i].$1, steps[i].$2),
        ],
      ],
    );
  }

  Widget _buildStepDot(String label, _SyncPhase stepPhase) {
    final done = _isStepDone(stepPhase);
    final active = _isStepActive(stepPhase);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: active ? 28 : 22,
          height: active ? 28 : 22,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: done
                ? AppColors.primary
                : active
                    ? AppColors.primary.withValues(alpha: 0.2)
                    : Colors.black.withValues(alpha: 0.06),
            border: active && !done
                ? Border.all(color: AppColors.primary, width: 2)
                : null,
          ),
          child: done
              ? const Icon(Icons.check, color: Colors.white, size: 14)
              : active
                  ? SizedBox(
                      width: 12,
                      height: 12,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primary,
                      ),
                    )
                  : null,
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: done || active ? AppColors.primary : Colors.black38,
            fontWeight: active ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }

  bool _isStepDone(_SyncPhase stepPhase) {
    const order = [
      _SyncPhase.login,
      _SyncPhase.connecting,
      _SyncPhase.syncing,
      _SyncPhase.importing,
      _SyncPhase.done,
    ];
    return order.indexOf(_phase) > order.indexOf(stepPhase);
  }

  bool _isStepActive(_SyncPhase stepPhase) => _phase == stepPhase;

  String _getPhaseTitle(AppLocalizations l10n) {
    switch (_phase) {
      case _SyncPhase.login:
        return l10n.kindlePhaseLoginTitle;
      case _SyncPhase.connecting:
        return l10n.kindlePhaseConnectingTitle;
      case _SyncPhase.syncing:
        return l10n.kindlePhaseLibraryTitle;
      case _SyncPhase.importing:
        return l10n.kindlePhaseImportingTitle;
      case _SyncPhase.done:
        return l10n.kindlePhaseDoneTitle;
      case _SyncPhase.error:
        return l10n.kindlePhaseErrorTitle;
    }
  }

  String _getPhaseSubtitle(AppLocalizations l10n) {
    switch (_phase) {
      case _SyncPhase.login:
        return l10n.kindlePhaseLoginSubtitle;
      case _SyncPhase.connecting:
        return l10n.kindlePhaseConnectingSubtitle;
      case _SyncPhase.syncing:
        return l10n.kindlePhaseLibrarySubtitle;
      case _SyncPhase.importing:
        return l10n.kindlePhaseImportingSubtitle;
      case _SyncPhase.done:
        return l10n.kindlePhaseDoneSubtitle;
      case _SyncPhase.error:
        return l10n.kindlePhaseErrorSubtitle;
    }
  }
}
