import 'dart:math' show sin;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import '../bookstores/nearby_bookstores_page.dart';
import '../../theme/app_theme.dart';
import '../../widgets/cached_book_cover.dart';
import '../../models/ai_message.dart';
import '../../models/feature_flags.dart';
import '../../services/books_service.dart';
import '../../services/chat_service.dart' show ChatService, ChatLimitReachedException;
import '../../services/google_books_service.dart';
import '../../services/reco_events_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../services/user_custom_lists_service.dart';
import '../../models/user_custom_list.dart';
import '../../services/native_paywall_service.dart';
import '../curated_lists/create_custom_list_dialog.dart';
import '../../widgets/constrained_content.dart';
import '../../utils/amazon_affiliate.dart';
import '../../widgets/amazon_disclosure.dart';

class AiChatPage extends StatefulWidget {
  final int? conversationId;
  final String? initialTitle;
  final String? initialMessage;

  /// Texte pré-rempli (non envoyé) dans le composer, ex. préfixe de
  /// recherche de livre.
  final String? initialDraft;

  /// Ouvre le clavier dès l'affichage (nouvelle conversation lancée depuis
  /// le champ de saisie de l'onglet Muse).
  final bool autofocus;

  const AiChatPage({
    super.key,
    this.conversationId,
    this.initialTitle,
    this.initialMessage,
    this.initialDraft,
    this.autofocus = false,
  });

  @override
  State<AiChatPage> createState() => _AiChatPageState();
}

class _AiChatPageState extends State<AiChatPage> {
  final ChatService _chatService = ChatService();
  final GoogleBooksService _googleBooksService = GoogleBooksService();
  final BooksService _booksService = BooksService();
  final UserCustomListsService _customListsService = UserCustomListsService();
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();

  /// Regex pour détecter les mentions de livres : "Titre" de Auteur
  static final RegExp _bookMentionRegex = RegExp(
    r""""([^"]+)"\s+(?:de|d'|by)\s*([^.,;!?\n(]+)""",
  );

  /// Vérification des livres cités : clé titre|auteur normalisée →
  /// GoogleBook trouvé, ou null si introuvable (titre probablement inventé).
  final Map<String, GoogleBook?> _verified = {};
  final Set<String> _verifying = {};

  /// Feedback déjà donné sur les cartes de recommandation (rec_id → statut).
  final Map<int, String> _recStatus = {};

  /// Livre en cours / dernier livre terminé : sert aux amorces de l'accueil.
  String? _readingTitle;
  String? _finishedTitle;

  List<AiMessage> _messages = [];
  int? _conversationId;
  bool _loadingHistory = true;
  bool _isSending = false;
  String? _error;
  int _remainingMessages = FeatureFlags.maxFreeAiMessages;
  bool _isPremium = false;
  bool _limitReached = false;

  @override
  void initState() {
    super.initState();
    _loadStarters();
    _conversationId = widget.conversationId;
    _loadMessageQuota();
    if (_conversationId != null) {
      _loadMessages();
    } else {
      _loadingHistory = false;
      // Envoyer automatiquement le message initial si fourni
      if (widget.initialMessage != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _sendMessage(widget.initialMessage);
        });
      } else {
        final draft = widget.initialDraft;
        if (draft != null && draft.isNotEmpty) {
          _controller.text = draft;
          _controller.selection =
              TextSelection.collapsed(offset: draft.length);
        }
        if (widget.autofocus) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _focusNode.requestFocus();
          });
        }
      }
    }
  }

  /// Charge le livre en cours et le dernier livre terminé pour personnaliser
  /// les amorces de l'accueil. Best-effort : en cas d'erreur, amorces génériques.
  Future<void> _loadStarters() async {
    try {
      final uid = Supabase.instance.client.auth.currentUser?.id;
      if (uid == null) return;
      final rows = await Supabase.instance.client
          .from('user_books')
          .select('status, books(title)')
          .eq('user_id', uid)
          .inFilter('status', ['reading', 'finished'])
          .or('is_hidden.is.null,is_hidden.eq.false')
          .order('updated_at', ascending: false)
          .limit(10);
      String? reading;
      String? finished;
      for (final r in rows as List) {
        final title = (r['books'] as Map?)?['title'] as String?;
        if (title == null || title.trim().isEmpty) continue;
        if (r['status'] == 'reading') reading ??= title.trim();
        if (r['status'] == 'finished') finished ??= title.trim();
      }
      if (mounted) {
        setState(() {
          _readingTitle = reading;
          _finishedTitle = finished;
        });
      }
    } catch (e) {
      debugPrint('Muse starters: $e');
    }
  }

  Future<void> _loadMessages() async {
    if (_conversationId == null) return;

    final messages = await _chatService.getMessages(_conversationId!);
    if (mounted) {
      setState(() {
        _messages = messages;
        _loadingHistory = false;
      });
      _scrollToBottom();
      final assistant = messages.where((m) => m.role == 'assistant').toList();
      for (final m in assistant.reversed.take(2)) {
        // Les messages structurés sont déjà vérifiés côté serveur.
        if (m.recommendations.isEmpty) _verifyMentions(m.content);
      }
      _loadRecStatuses(messages);
    }
  }

  Future<void> _loadRecStatuses(List<AiMessage> messages) async {
    final ids = <int>[
      for (final m in messages)
        for (final r in m.recommendations)
          if (r.recId != null) r.recId!,
    ];
    final statuses = await _chatService.getRecommendationStatuses(ids);
    if (mounted && statuses.isNotEmpty) setState(() => _recStatus.addAll(statuses));
  }

  static String _mentionKey(String title, String author) =>
      't:${RecoEventsService.normalize(title)}|${RecoEventsService.normalize(author)}';

  /// Vérifie sur Google Books que les livres cités existent. Les mentions
  /// introuvables sont ensuite affichées en texte simple (non cliquables).
  Future<void> _verifyMentions(String content) async {
    final todo = <(String, String)>[];
    for (final m in _bookMentionRegex.allMatches(content)) {
      final t = m.group(1)!.trim();
      final a = m.group(2)!.trim();
      final k = _mentionKey(t, a);
      if (_verified.containsKey(k) || _verifying.contains(k)) continue;
      _verifying.add(k);
      todo.add((t, a));
    }
    for (var i = 0; i < todo.length; i += 2) {
      final batch = todo.skip(i).take(2);
      await Future.wait(batch.map((e) async {
        final (t, a) = e;
        final k = _mentionKey(t, a);
        GoogleBook? found;
        try {
          var res = await _googleBooksService.searchByTitleAuthor(t, a);
          found = res.where((g) => RecoEventsService.matchesPick(g, t, a)).firstOrNull;
          if (found == null) {
            res = await _googleBooksService.searchBooks('$t $a');
            found = res.where((g) => RecoEventsService.matchesPick(g, t, a)).firstOrNull;
          }
        } catch (_) {}
        _verifying.remove(k);
        _verified[k] = found;
        RecoEventsService.trackRaw(found != null ? 'shown' : 'unverified', 'chat', title: t, author: a);
      }));
      if (mounted) setState(() {});
    }
  }

  Future<void> _loadMessageQuota() async {
    final remaining = await _chatService.getRemainingMessages();
    if (mounted) {
      setState(() {
        _isPremium = remaining == -1;
        _remainingMessages = remaining == -1 ? 0 : remaining;
        _limitReached = !_isPremium && _remainingMessages <= 0;
      });
    }
  }

  Future<void> _sendMessage([String? prefilled]) async {
    final text = (prefilled ?? _controller.text).trim();
    if (text.isEmpty || _isSending || _limitReached) return;

    _controller.clear();
    setState(() {
      _isSending = true;
      _error = null;
      _messages.add(AiMessage(
        id: -1,
        conversationId: _conversationId ?? -1,
        role: 'user',
        content: text,
        createdAt: DateTime.now(),
      ));
    });
    _scrollToBottom();

    try {
      final result = await _chatService.sendMessage(
        conversationId: _conversationId,
        message: text,
      );

      if (mounted) {
        final newConvId = result['conversation_id'] as int?;
        final aiResponse = result['message'] as String? ?? '';
        final meta = result['metadata'];
        final aiMessage = AiMessage(
          id: (result['message_id'] as num?)?.toInt() ?? -2,
          conversationId: _conversationId ?? -1,
          role: 'assistant',
          content: aiResponse,
          createdAt: DateTime.now(),
          metadata: meta is Map ? Map<String, dynamic>.from(meta) : null,
        );

        setState(() {
          _conversationId = newConvId ?? _conversationId;
          _messages.add(aiMessage);
          _isSending = false;
        });
        _scrollToBottom();
        _loadMessageQuota();
        if (aiMessage.recommendations.isEmpty) {
          _verifyMentions(aiResponse);
        } else {
          for (final r in aiMessage.recommendations) {
            RecoEventsService.trackRaw('shown', 'chat',
                title: r.title, author: r.author);
          }
        }
      }
    } on ChatLimitReachedException {
      if (mounted) {
        setState(() {
          _isSending = false;
          _limitReached = true;
          _remainingMessages = 0;
          if (_messages.isNotEmpty && _messages.last.role == 'user') {
            _messages.removeLast();
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString().replaceAll('Exception: ', '');
          _isSending = false;
          if (_messages.isNotEmpty && _messages.last.role == 'user') {
            _messages.removeLast();
          }
        });
      }
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: ConstrainedContent(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: _loadingHistory
                  ? const Center(child: CircularProgressIndicator())
                  : _limitReached && _messages.isEmpty
                      ? _buildLimitReachedState(context)
                      : _messages.isEmpty
                          ? _buildEmptyState(context)
                          : ListView.builder(
                              controller: _scrollController,
                              // Faire défiler la conversation baisse le clavier.
                              keyboardDismissBehavior:
                                  ScrollViewKeyboardDismissBehavior.onDrag,
                              padding: const EdgeInsets.all(AppSpace.m),
                              itemCount: _messages.length + (_isSending ? 1 : 0),
                              itemBuilder: (context, index) {
                                if (index == _messages.length) {
                                  return _buildTypingIndicator(isDark);
                                }
                                final msg = _messages[index];
                                final bubble = _buildMessageBubble(msg, isDark);
                                final cards = _buildRecommendationCards(msg, isDark);
                                final followUps = index == _messages.length - 1 &&
                                    _showFollowUps(msg);
                                if (cards.isEmpty && !followUps) return bubble;
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    bubble,
                                    ...cards,
                                    if (followUps) _buildFollowUps(),
                                  ],
                                );
                              },
                            ),
            ),
            if (!_isPremium && !_limitReached) _buildMessageCounter(),
            if (_error != null) _buildErrorBanner(),
            if (!_limitReached)
              _buildInputBar(isDark)
            else if (_messages.isNotEmpty)
              _buildLimitBanner(context, isDark),
          ],
        ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.s,
        vertical: AppSpace.xs,
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: AppSpace.s),
          const Icon(Icons.auto_awesome, color: AppColors.primary),
          const SizedBox(width: AppSpace.s),
          Expanded(
            child: Text(
              widget.initialTitle ?? l.muse,
              style: Theme.of(context).textTheme.titleMedium,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l = AppLocalizations.of(context);
    return Center(
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.all(AppSpace.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.auto_awesome,
              size: 64,
              color: AppColors.primary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: AppSpace.l),
            // Bulle d'accueil de Muse
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpace.m,
                vertical: AppSpace.s + 2,
              ),
              decoration: BoxDecoration(
                color: isDark ? AppColors.surfaceDark : Colors.white,
                borderRadius: BorderRadius.circular(AppRadius.l),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Text(
                l.museGreeting,
                style: TextStyle(
                  color: isDark ? AppColors.textPrimaryDark : Colors.black87,
                  fontSize: 14,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: AppSpace.l),
            Wrap(
              spacing: AppSpace.s,
              runSpacing: AppSpace.s,
              alignment: WrapAlignment.center,
              children: [
                for (final starter in <(String, String?)>[
                  if (_readingTitle != null)
                    (l.museStarterAfterReading(_readingTitle!), 'chat_starter'),
                  if (_finishedTitle != null)
                    (l.museStarterLikeFinished(_finishedTitle!), 'chat_starter'),
                  (l.museRecommendNovel, null),
                  (l.museSimilarBook, null),
                  (l.museClassic, null),
                ].take(3))
                  _buildSuggestionChip(starter.$1, source: starter.$2),
                _buildGiftChip(l),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLimitReachedState(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l = AppLocalizations.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpace.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.auto_awesome,
              size: 64,
              color: AppColors.primary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: AppSpace.l),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpace.l,
                vertical: AppSpace.m,
              ),
              decoration: BoxDecoration(
                color: isDark ? AppColors.surfaceDark : Colors.white,
                borderRadius: BorderRadius.circular(AppRadius.l),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    l.freeMessagesUsed(FeatureFlags.maxFreeAiMessages),
                    style: TextStyle(
                      color: isDark ? AppColors.textPrimaryDark : Colors.black87,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpace.s),
                  Text(
                    l.subscribeForUnlimited,
                    style: TextStyle(
                      color: isDark ? AppColors.textSecondaryDark : Colors.black54,
                      fontSize: 14,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpace.l),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => NativePaywallService.present(
                  context,
                  trigger: 'muse_limit',
                  highlightedFeature: Feature.aiChat,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
                child: Text(
                  l.discoverSubscription,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Les relances ne s'affichent que sous une réponse qui cite des livres
  /// (pas sous une question de précision ou une réponse de cadeau sans livre).
  bool _showFollowUps(AiMessage m) =>
      m.role == 'assistant' &&
      !_isSending &&
      !_limitReached &&
      _bookMentionRegex.hasMatch(m.content);

  Widget _buildFollowUps() {
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.s),
      child: Wrap(
        spacing: AppSpace.s,
        runSpacing: AppSpace.xs,
        children: [
          _buildSuggestionChip(l.museFollowLessKnown, source: 'chat_followup'),
          _buildSuggestionChip(l.museFollowShorter, source: 'chat_followup'),
          _buildSuggestionChip(l.museFollowSameAuthor, source: 'chat_followup'),
        ],
      ),
    );
  }

  /// Quota atteint en cours de conversation : le champ de saisie disparaît,
  /// on propose l'abonnement à la place.
  Widget _buildLimitBanner(BuildContext context, bool isDark) {
    final l = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpace.m),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.border,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l.freeMessagesUsed(FeatureFlags.maxFreeAiMessages),
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpace.xs),
          Text(
            l.subscribeForUnlimited,
            style: const TextStyle(fontSize: 13),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpace.s),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => NativePaywallService.present(
                context,
                trigger: 'muse_limit',
                highlightedFeature: Feature.aiChat,
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
              child: Text(
                l.discoverSubscription,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Chip « 🎁 Un livre à offrir » : pré-remplit le champ de saisie (il reste
  /// le prénom de l'ami à taper) au lieu d'envoyer directement.
  Widget _buildGiftChip(AppLocalizations l) {
    return ActionChip(
      label: Text(l.museGiftChip, style: const TextStyle(fontSize: 13)),
      backgroundColor: AppColors.primary.withValues(alpha: 0.1),
      onPressed: () {
        _controller.text = l.museGiftPrefill;
        _controller.selection =
            TextSelection.collapsed(offset: _controller.text.length);
        _focusNode.requestFocus();
      },
    );
  }

  /// [source] : suivi du funnel dans ai_reco_events (ex. 'chat_followup',
  /// 'chat_starter') ; le texte de la puce sert de clé.
  Widget _buildSuggestionChip(String text, {String? source}) {
    return ActionChip(
      label: Text(text, style: const TextStyle(fontSize: 13)),
      backgroundColor: AppColors.primary.withValues(alpha: 0.1),
      onPressed: () {
        if (source != null) {
          RecoEventsService.trackRaw('opened', source, title: text);
        }
        _sendMessage(text);
      },
    );
  }

  Widget _buildMessageBubble(AiMessage message, bool isDark) {
    final isUser = message.isUser;
    final shownText = isUser ? message.content : message.bubbleText;
    if (shownText.isEmpty) return const SizedBox.shrink();
    final textColor = isUser
        ? Colors.white
        : isDark
            ? AppColors.textPrimaryDark
            : Colors.black87;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: AppSpace.xs),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpace.m,
          vertical: AppSpace.s + 2,
        ),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),
        decoration: BoxDecoration(
          color: isUser
              ? AppColors.primary
              : isDark
                  ? AppColors.surfaceDark
                  : Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.l),
          boxShadow: [
            if (!isUser)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
          ],
        ),
        child: isUser
            ? Text(
                message.content,
                style: TextStyle(
                  color: textColor,
                  fontSize: 14,
                  height: 1.4,
                ),
              )
            : _buildRichMessageText(shownText, textColor),
      ),
    );
  }

  /// Cartes des livres recommandés (réponses structurées de Muse). Une carte
  /// refusée ("Pas pour moi") disparaît ; "Déjà lu" la grise.
  List<Widget> _buildRecommendationCards(AiMessage message, bool isDark) {
    if (!message.isAssistant) return const [];
    return [
      for (final rec in message.recommendations)
        if (_recStatus[rec.recId] != 'dismissed') _buildRecommendationCard(rec, isDark),
    ];
  }

  Widget _buildRecommendationCard(MuseBookRec rec, bool isDark) {
    final l = AppLocalizations.of(context);
    final status = rec.recId != null ? _recStatus[rec.recId] : null;
    final done = status == 'already_read';
    final muted = (isDark ? AppColors.textSecondaryDark : Colors.black54);
    return Opacity(
      opacity: done ? 0.55 : 1,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: AppSpace.xs),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.9,
        ),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.l),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.l),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.l),
            onTap: () => _onBookMentionTap(rec.title, rec.author),
            child: Padding(
              padding: const EdgeInsets.all(AppSpace.s + 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CachedBookCover(
                        imageUrl: rec.coverUrl,
                        googleId: rec.googleId,
                        title: rec.title,
                        author: rec.author,
                        width: 56,
                        height: 84,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      const SizedBox(width: AppSpace.s + 2),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              rec.title,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                height: 1.25,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              (rec.pageCount ?? 0) > 0
                                  ? '${rec.author} · ${rec.pageCount} p.'
                                  : rec.author,
                              style: TextStyle(fontSize: 12, color: muted),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (rec.reason.isNotEmpty) ...[
                              const SizedBox(height: AppSpace.xs + 2),
                              Text(
                                rec.reason,
                                style: TextStyle(
                                  fontSize: 13,
                                  height: 1.35,
                                  color: isDark
                                      ? AppColors.textPrimaryDark
                                      : Colors.black87,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (rec.recId != null)
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpace.xs),
                      child: Row(
                        children: [
                          TextButton.icon(
                            onPressed: done
                                ? null
                                : () => _onRecFeedback(rec, 'already_read'),
                            icon: const Icon(Icons.check_circle_outline, size: 16),
                            label: Text(l.museAlreadyRead,
                                style: const TextStyle(fontSize: 12)),
                          ),
                          TextButton.icon(
                            onPressed: () => _onRecFeedback(rec, 'dismissed'),
                            icon: const Icon(Icons.not_interested, size: 16),
                            label: Text(l.museNotForMe,
                                style: const TextStyle(fontSize: 12)),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onRecFeedback(MuseBookRec rec, String status) async {
    final id = rec.recId;
    if (id == null) return;
    setState(() => _recStatus[id] = status);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).museFeedbackNoted)),
    );
    await _chatService.setRecommendationFeedback(id, status);
  }

  /// Construit un RichText qui rend les mentions de livres ("Titre" de Auteur) cliquables
  Widget _buildRichMessageText(String content, Color textColor) {
    final matches = _bookMentionRegex.allMatches(content).toList();
    if (matches.isEmpty) {
      return Text(
        content,
        style: TextStyle(color: textColor, fontSize: 14, height: 1.4),
      );
    }

    final spans = <InlineSpan>[];
    int lastEnd = 0;

    for (final match in matches) {
      // Texte avant le match
      if (match.start > lastEnd) {
        spans.add(TextSpan(
          text: content.substring(lastEnd, match.start),
        ));
      }

      final title = match.group(1)!.trim();
      final author = match.group(2)!.trim();
      final fullMatch = match.group(0)!;

      // Livre vérifié introuvable : probablement inventé → texte simple.
      final key = _mentionKey(title, author);
      if (_verified.containsKey(key) && _verified[key] == null) {
        spans.add(TextSpan(text: fullMatch));
        lastEnd = match.end;
        continue;
      }

      spans.add(TextSpan(
        text: fullMatch,
        style: TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
          decoration: TextDecoration.underline,
          decorationColor: AppColors.primary.withValues(alpha: 0.4),
        ),
        recognizer: TapGestureRecognizer()
          ..onTap = () => _onBookMentionTap(title, author),
      ));

      lastEnd = match.end;
    }

    // Texte après le dernier match
    if (lastEnd < content.length) {
      spans.add(TextSpan(text: content.substring(lastEnd)));
    }

    return Text.rich(
      TextSpan(
        style: TextStyle(color: textColor, fontSize: 14, height: 1.4),
        children: spans,
      ),
    );
  }

  /// Recherche un livre sur Google Books et affiche le bottom sheet
  void _onBookMentionTap(String title, String author) async {
    RecoEventsService.trackRaw('opened', 'chat', title: title, author: author);
    // Afficher un loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      GoogleBook? googleBook = _verified[_mentionKey(title, author)];

      // 1) Recherche par titre + auteur
      if (googleBook == null) {
        final results = await _googleBooksService.searchByTitleAuthor(title, author);
        googleBook = results.where((g) => RecoEventsService.matchesPick(g, title, author)).firstOrNull;
      }

      // 2) Fallback : recherche libre
      if (googleBook == null) {
        final freeResults = await _googleBooksService.searchBooks('$title $author');
        googleBook = freeResults.where((g) => RecoEventsService.matchesPick(g, title, author)).firstOrNull;
      }

      if (googleBook == null) {
        if (!mounted) return;
        Navigator.pop(context); // Fermer le loading
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).noBookFound)),
        );
        return;
      }

      if (!mounted) return;
      Navigator.pop(context); // Fermer le loading
      _showBookDetailSheet(googleBook);
    } catch (e) {
      if (mounted) {
        Navigator.pop(context); // Fermer le loading
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).cannotLoadBook(e.toString()))),
        );
      }
    }
  }

  void _showBookDetailSheet(GoogleBook googleBook) {
    final l = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => DraggableScrollableSheet(
        initialChildSize: 0.55,
        minChildSize: 0.3,
        maxChildSize: 0.85,
        expand: false,
        builder: (ctx, scrollController) => SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CachedBookCover(
                    imageUrl: googleBook.coverUrl,
                    isbn: googleBook.isbn13,
                    googleId: googleBook.id,
                    width: 100,
                    height: 150,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          googleBook.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          googleBook.authorsString,
                          style: TextStyle(
                            fontSize: 14,
                            color: Theme.of(ctx)
                                .colorScheme
                                .onSurface
                                .withValues(alpha: 0.6),
                          ),
                        ),
                        if (googleBook.pageCount != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            '${googleBook.pageCount} pages',
                            style: TextStyle(
                              fontSize: 13,
                              color: Theme.of(ctx)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.5),
                            ),
                          ),
                        ],
                        if (googleBook.genre != null) ...[
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              googleBook.genre!,
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 12),
                        GestureDetector(
                          onTap: () async {
                            final nav = Navigator.of(ctx);
                            final messenger = ScaffoldMessenger.of(context);
                            try {
                              await _booksService.addBookFromGoogleBooks(googleBook);
                            } catch (e) {
                              messenger.showSnackBar(
                                SnackBar(content: Text(l.cannotLoadBook(e.toString()))),
                              );
                              return;
                            }
                            RecoEventsService.trackRaw(
                              'added',
                              'chat',
                              title: googleBook.title,
                              author: googleBook.authorsString,
                            );
                            nav.pop();
                            messenger.showSnackBar(
                              SnackBar(content: Text(l.bookAddedShort(googleBook.title))),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.library_add_outlined,
                                    size: 14, color: Colors.white),
                                const SizedBox(width: 4),
                                Text(
                                  l.addToMyLibrary,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(ctx);
                            _showAddToListSheet(googleBook);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: AppColors.primary.withValues(alpha: 0.3),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.playlist_add,
                                    size: 14, color: AppColors.primary),
                                const SizedBox(width: 4),
                                Text(
                                  l.addToList,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        GestureDetector(
                          onTap: () => AmazonAffiliate.openForBook(
                            isbn: googleBook.isbn13,
                            title: googleBook.title,
                            author: googleBook.authorsString,
                            source: AmazonClickSource.chatCardChip,
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF9900).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFFFF9900).withValues(alpha: 0.3),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.shopping_cart_outlined,
                                    size: 14, color: Color(0xFFFF9900)),
                                const SizedBox(width: 4),
                                Text(
                                  l.amazon,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFFFF9900),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (googleBook.description != null) ...[
                const SizedBox(height: 20),
                Text(
                  'Description',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(ctx).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  googleBook.description!,
                  style: TextStyle(
                    fontSize: 14,
                    color: Theme.of(ctx)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.7),
                    height: 1.6,
                  ),
                ),
              ],
              const SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(ctx)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _buildBuyOption(
                      context: ctx,
                      emoji: '📖',
                      label: l.inBookstore,
                      onTap: () {
                        final query = Uri.encodeComponent(
                          '${googleBook.title} ${googleBook.authorsString}'.trim(),
                        );
                        launchUrl(
                          Uri.parse('https://www.leslibraires.fr/recherche?q=$query'),
                          mode: LaunchMode.externalApplication,
                        );
                      },
                    ),
                    Divider(height: 1, color: Theme.of(ctx).colorScheme.onSurface.withValues(alpha: 0.08)),
                    _buildBuyOption(
                      context: ctx,
                      emoji: '🏪',
                      label: l.findNearMe,
                      onTap: () => _openNearbyBookstores(ctx),
                    ),
                    Divider(height: 1, color: Theme.of(ctx).colorScheme.onSurface.withValues(alpha: 0.08)),
                    _buildBuyOption(
                      context: ctx,
                      emoji: '📦',
                      label: l.amazon,
                      onTap: () => AmazonAffiliate.openForBook(
                        isbn: googleBook.isbn13,
                        title: googleBook.title,
                        author: googleBook.authorsString,
                        source: AmazonClickSource.chatBuySheet,
                      ),
                    ),
                  ],
                ),
              ),
              const AmazonDisclosure(),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddToListSheet(GoogleBook googleBook) async {
    try {
      final book = await _booksService.findOrCreateBook(googleBook);

      final results = await Future.wait([
        _customListsService.getUserLists(),
        _customListsService.getListIdsContainingBook(book.id),
      ]);

      final lists = results[0] as List<UserCustomList>;
      final containingIds = results[1] as Set<int>;

      if (!mounted) return;

      showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) => _ChatAddToListSheet(
          lists: lists,
          containingIds: containingIds,
          bookId: book.id,
          service: _customListsService,
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).errorGeneric(e.toString())), backgroundColor: Colors.red),
        );
      }
    }
  }

  void _openNearbyBookstores(BuildContext parentContext) {
    Navigator.push(
      parentContext,
      MaterialPageRoute(builder: (_) => const NearbyBookstoresPage()),
    );
  }

  Widget _buildBuyOption({
    required BuildContext context,
    required String emoji,
    required String label,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Text(emoji, style: const TextStyle(fontSize: 20)),
      title: Text(label, style: const TextStyle(fontSize: 15)),
      trailing: Icon(
        Icons.chevron_right,
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4),
      ),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  Widget _buildTypingIndicator(bool isDark) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: AppSpace.xs),
        padding: const EdgeInsets.all(AppSpace.m),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.l),
        ),
        child: const _BouncingDots(),
      ),
    );
  }

  Widget _buildErrorBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.m,
        vertical: AppSpace.s,
      ),
      color: AppColors.error.withValues(alpha: 0.1),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: AppColors.error, size: 16),
          const SizedBox(width: AppSpace.s),
          Expanded(
            child: Text(
              _error!,
              style: const TextStyle(color: AppColors.error, fontSize: 13),
            ),
          ),
          GestureDetector(
            onTap: () => setState(() => _error = null),
            child: const Icon(Icons.close, size: 16, color: AppColors.error),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageCounter() {
    final l = AppLocalizations.of(context);
    final used = FeatureFlags.maxFreeAiMessages - _remainingMessages;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.m,
        vertical: AppSpace.xs,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.info_outline, size: 14, color: AppColors.primary),
          const SizedBox(width: AppSpace.xs),
          Text(
            l.messagesUsedCount(used, FeatureFlags.maxFreeAiMessages),
            style: TextStyle(
              fontSize: 12,
              color: AppColors.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputBar(bool isDark) {
    final l = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpace.s),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.border,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              textCapitalization: TextCapitalization.sentences,
              controller: _controller,
              focusNode: _focusNode,
              decoration: InputDecoration(
                hintText: l.askRecommendation,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: isDark ? AppColors.bgDark : AppColors.bgLight,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpace.m + 4,
                  vertical: AppSpace.s + 2,
                ),
              ),
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _sendMessage(),
              maxLines: 4,
              minLines: 1,
            ),
          ),
          const SizedBox(width: AppSpace.s),
          IconButton(
            onPressed: _isSending ? null : () => _sendMessage(),
            icon: Icon(
              Icons.send_rounded,
              color: _isSending
                  ? AppColors.primary.withValues(alpha: 0.3)
                  : AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }
}

class _BouncingDots extends StatefulWidget {
  const _BouncingDots();

  @override
  State<_BouncingDots> createState() => _BouncingDotsState();
}

class _BouncingDotsState extends State<_BouncingDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 16,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(3, (index) {
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              // Décalage de chaque point
              final delay = index * 0.2;
              final t = (_controller.value - delay) % 1.0;
              // Rebond sinusoïdal dans la première moitié du cycle
              final bounce = t < 0.5
                  ? sin(t * 2 * 3.14159) * 4.0
                  : 0.0;
              final opacity = t < 0.5 ? 0.4 + 0.6 * sin(t * 2 * 3.14159) : 0.4;
              return Transform.translate(
                offset: Offset(0, -bounce),
                child: Opacity(
                  opacity: opacity,
                  child: child,
                ),
              );
            },
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.6),
                shape: BoxShape.circle,
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _ChatAddToListSheet extends StatefulWidget {
  final List<UserCustomList> lists;
  final Set<int> containingIds;
  final int bookId;
  final UserCustomListsService service;

  const _ChatAddToListSheet({
    required this.lists,
    required this.containingIds,
    required this.bookId,
    required this.service,
  });

  @override
  State<_ChatAddToListSheet> createState() => _ChatAddToListSheetState();
}

class _ChatAddToListSheetState extends State<_ChatAddToListSheet> {
  late Set<int> _containingIds;

  @override
  void initState() {
    super.initState();
    _containingIds = Set<int>.from(widget.containingIds);
  }

  Future<void> _toggleList(UserCustomList list) async {
    final wasInList = _containingIds.contains(list.id);
    setState(() {
      if (wasInList) {
        _containingIds.remove(list.id);
      } else {
        _containingIds.add(list.id);
      }
    });

    try {
      if (wasInList) {
        await widget.service.removeBookFromList(list.id, widget.bookId);
      } else {
        await widget.service.addBookToList(list.id, widget.bookId);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          if (wasInList) {
            _containingIds.add(list.id);
          } else {
            _containingIds.remove(list.id);
          }
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).errorGeneric(e.toString())), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _createNewList() async {
    Navigator.pop(context);
    final result = await showCreateCustomListSheet(context);
    if (result != null) {
      try {
        await widget.service.addBookToList(result.id, widget.bookId);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context).addedToList(result.title)),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        debugPrint('Erreur ajout à nouvelle liste: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              l.addToList,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          if (widget.lists.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                l.noPersonalList,
                style: TextStyle(
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.5),
                ),
              ),
            )
          else
            ...widget.lists.map((list) {
              final isInList = _containingIds.contains(list.id);
              final gradientColors = list.gradientColors;
              return ListTile(
                leading: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: gradientColors),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(list.icon, size: 18, color: Colors.white),
                ),
                title: Text(list.title),
                trailing: Icon(
                  isInList ? Icons.check_circle : Icons.circle_outlined,
                  color: isInList ? AppColors.primary : null,
                ),
                onTap: () => _toggleList(list),
              );
            }),
          const Divider(),
          ListTile(
            leading: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.add, size: 18, color: AppColors.primary),
            ),
            title: Text(
              l.createNewList,
              style: const TextStyle(color: AppColors.primary),
            ),
            onTap: _createNewList,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
