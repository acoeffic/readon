import 'dart:math';

import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../services/reaction_service.dart';
import '../../../services/books_service.dart';
import '../../../services/reading_session_service.dart';
import '../../../services/flow_service.dart';
import '../../../providers/subscription_provider.dart';
import '../../../models/book.dart';
import '../../../models/reading_session.dart';
import '../../../models/reading_flow.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/cached_book_cover.dart';
import '../../../widgets/cached_profile_avatar.dart';
import '../../../widgets/reaction_picker.dart';
import '../../../widgets/reactions_bar.dart';
import 'package:provider/provider.dart';
import '../../friends/friend_profile_page.dart';
import '../../../services/comments_service.dart';
import '../../reading/book_finished_share_service.dart';
import '../../books/user_books_page.dart';
import '../../reading/book_completed_summary_page.dart';
import 'comments_sheet.dart';
import '../../../services/referral_service.dart';

// ---------------------------------------------------------------------------
// Color constants for the book-finished card (light / dark)
// ---------------------------------------------------------------------------
class _BFColors {
  static const bgLight = Color(0xFFE8F0EC);
  static const bgDark = Color(0xFF0D1A16);

  // Border conic-gradient
  static const borderColors = [
    Color(0xFF3D5C55),
    Color(0xFF5A8A7E),
    Color(0xFF7EB0A2),
    Color(0xFF3D5C55),
    Color(0xFF2A4038),
    Color(0xFF5A8A7E),
    Color(0xFF3D5C55),
  ];
  static const borderOpacityLight = 0.25;
  static const borderOpacityDark = 0.15;

  // Text
  static const titleLight = Color(0xFF1A2D28);
  static const titleDark = Color(0xFFE5F0EC);
  // Badge "Livre terminé" — doré lumineux
  static const badgeTextLight = Color(0xFFB8923A);
  static const badgeTextDark = Color(0xFFE8C878);

  // Stat pills — accents dorés
  static const pillBgLight = Color(0x99FFFFFF);
  static const pillBgDark = Color(0xFF0D1A16);
  static const pillBorderLight = Color(0x1FD4A855);
  static const pillBorderDark = Color(0xFF2A2010);
  static const pillValueLight = Color(0xFF1A2D28);
  static const pillValueDark = Color(0xFFC0D8D0);
  static const pillLabelLight = Color(0xFF8A7A5A);
  static const pillLabelDark = Color(0xFF6D5A3A);

  // Cover glow — doré
  static const glowStartLight = Color(0xFFE8DCC0);
  static const glowEndLight = Color(0xFFD8C8A0);
  static const glowStartDark = Color(0xFF2A2010);
  static const glowEndDark = Color(0xFF1A1408);

  // Checkmark border matches card bg
  static const checkBorderLight = bgLight;
  static const checkBorderDark = bgDark;

  // Button backgrounds
  static const likeInactiveBgLight = Color(0x99FFFFFF);
  static const likeInactiveBgDark = Color(0xFF0D1A16);

  // Secondary text (timestamp etc.)
  static const secondaryLight = Color(0xFF5A7A70);
  static const secondaryDark = Color(0xFF3A5A50);

  // Particles
  static const particleColors = [
    Color(0xFF3D5C55),
    Color(0xFF5A8A7E),
    Color(0xFF7EB0A2),
    Color(0xFF2A4038),
    Color(0xFFFFFFFF),
  ];
}

// ---------------------------------------------------------------------------
// Bouncy curve matching cubic-bezier(0.34, 1.56, 0.64, 1)
// ---------------------------------------------------------------------------
const _bouncyCurve = Cubic(0.34, 1.56, 0.64, 1.0);

// ---------------------------------------------------------------------------
// BookFinishedCard — main widget
// ---------------------------------------------------------------------------
class BookFinishedCard extends StatefulWidget {
  final Map<String, dynamic> activity;

  const BookFinishedCard({super.key, required this.activity});

  @override
  State<BookFinishedCard> createState() => _BookFinishedCardState();
}

class _BookFinishedCardState extends State<BookFinishedCard>
    with TickerProviderStateMixin {
  final supabase = Supabase.instance.client;
  final reactionService = ReactionService();
  final commentsService = CommentsService();

  // Reaction state
  int _commentCount = 0;
  Map<String, int> _reactionCounts = {};
  String? _userEmoji;

  // Book info
  String? _bookTitle;
  String? _bookAuthor;
  String? _bookCover;
  String? _bookIsbn;
  String? _bookGoogleId;
  int? _bookPageCount;

  // Book stats (loaded for own activities)
  BookReadingStats? _bookStats;
  int? _currentFlow;

  // Animation controllers
  late final AnimationController _borderController;
  late final AnimationController _revealController;
  late final AnimationController _statsController;

  // Entrance animations
  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();

    // Border rotation: 6s infinite
    _borderController = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    )..repeat();

    // Entrance reveal: 800ms bouncy
    _revealController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _scaleAnim = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _revealController, curve: _bouncyCurve),
    );
    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _revealController, curve: Curves.easeOut),
    );

    // Stats pills stagger
    _statsController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _revealController.forward();
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) _statsController.forward();
    });

    _loadReactions();
    _loadBookInfo();
    _loadBookStats();
    _loadCommentCount();
  }

  Future<void> _loadCommentCount() async {
    final activityId = (widget.activity['activity_id'] ?? widget.activity['id']) as int;
    final count = await commentsService.getCommentCount(activityId);
    if (!mounted) return;
    setState(() => _commentCount = count);
  }

  void _showCommentsSheet() {
    final activityId = (widget.activity['activity_id'] ?? widget.activity['id']) as int;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => CommentsSheet(activityId: activityId),
    ).then((_) => _loadCommentCount());
  }

  @override
  void dispose() {
    _borderController.dispose();
    _revealController.dispose();
    _statsController.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Data loading
  // ---------------------------------------------------------------------------

  Future<void> _loadBookInfo() async {
    final payload = widget.activity['payload'] as Map<String, dynamic>?;
    if (payload == null) return;

    final bookId = payload['book_id'];
    if (bookId == null) {
      final existingTitle = payload['book_title'] as String?;
      if (existingTitle != null && mounted) {
        setState(() {
          _bookTitle = existingTitle;
          _bookAuthor = payload['book_author'] as String?;
          _bookCover = payload['book_cover'] as String?;
          _bookIsbn = payload['book_isbn'] as String?;
          _bookGoogleId = payload['book_google_id'] as String?;
        });
      }
      return;
    }

    try {
      final book = await supabase
          .from('books')
          .select('title, author, cover_url, page_count, isbn, google_id')
          .eq('id', bookId)
          .maybeSingle();
      if (!mounted || book == null) return;
      setState(() {
        _bookTitle = book['title'] as String?;
        _bookAuthor = book['author'] as String?;
        _bookCover = book['cover_url'] as String?;
        _bookIsbn = book['isbn'] as String?;
        _bookGoogleId = book['google_id'] as String?;
        _bookPageCount = (book['page_count'] as num?)?.toInt();
      });
    } catch (e) {
      debugPrint('Erreur _loadBookInfo: $e');
    }
  }

  Future<void> _loadBookStats() async {
    final authorId = widget.activity['author_id'] as String?;
    final isOwn = authorId == supabase.auth.currentUser?.id;
    if (!isOwn) return;

    final payload = widget.activity['payload'] as Map<String, dynamic>?;
    final bookId = payload?['book_id'];
    if (bookId == null) return;

    try {
      final stats =
          await ReadingSessionService().getBookStats(bookId.toString());
      if (!mounted) return;
      setState(() => _bookStats = stats);
    } catch (e) {
      debugPrint('Erreur _loadBookStats: $e');
    }

    try {
      final flow = await FlowService().getUserFlow();
      if (!mounted) return;
      setState(() => _currentFlow = flow.currentFlow);
    } catch (e) {
      debugPrint('Erreur _loadFlow: $e');
    }
  }

  Future<void> _loadReactions() async {
    try {
      final activityId = (widget.activity['activity_id'] ?? widget.activity['id']) as int;
      final data = await reactionService.getReactions(activityId);
      if (!mounted) return;
      setState(() {
        _reactionCounts = (data['counts'] as Map<String, int>?) ?? {};
        _userEmoji = data['userEmoji'] as String?;
      });
    } catch (e) {
      debugPrint('Erreur _loadReactions: $e');
    }
  }

  // ---------------------------------------------------------------------------
  // Interactions
  // ---------------------------------------------------------------------------

  Future<void> _openReactionPicker() async {
    final sub = context.read<SubscriptionProvider>();
    final selectedEmoji = await ReactionPicker.show(
      context: context,
      currentEmoji: _userEmoji,
      isPremium: sub.isPremium,
    );
    if (selectedEmoji != null) {
      _toggleReaction(selectedEmoji);
    }
  }

  Future<void> _toggleReaction(String emoji) async {
    final activityId = (widget.activity['activity_id'] ?? widget.activity['id']) as int;
    final previousCounts = Map<String, int>.from(_reactionCounts);
    final previousUserEmoji = _userEmoji;

    // Vérifier premium pour les emojis premium
    if (ReactionService.isPremiumEmoji(emoji)) {
      final sub = context.read<SubscriptionProvider>();
      if (!sub.isPremium) return;
    }

    // Optimistic update
    setState(() {
      if (_userEmoji == emoji) {
        _reactionCounts[emoji] = (_reactionCounts[emoji] ?? 1) - 1;
        if ((_reactionCounts[emoji] ?? 0) <= 0) {
          _reactionCounts.remove(emoji);
        }
        _userEmoji = null;
      } else {
        if (_userEmoji != null) {
          _reactionCounts[_userEmoji!] =
              (_reactionCounts[_userEmoji!] ?? 1) - 1;
          if ((_reactionCounts[_userEmoji!] ?? 0) <= 0) {
            _reactionCounts.remove(_userEmoji!);
          }
        }
        _reactionCounts[emoji] = (_reactionCounts[emoji] ?? 0) + 1;
        _userEmoji = emoji;
      }
    });

    try {
      await reactionService.toggleReaction(activityId, emoji,
          currentUserEmoji: previousUserEmoji);
    } catch (e) {
      debugPrint('Erreur toggleReaction: $e');
      if (mounted) {
        setState(() {
          _reactionCounts = previousCounts;
          _userEmoji = previousUserEmoji;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).errorGeneric(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _showShareSheet() async {
    final payload = widget.activity['payload'] as Map<String, dynamic>?;
    var bookId = payload?['book_id'] as int?;

    if (bookId == null && _bookTitle != null) {
      try {
        final userBooks = await BooksService().getUserBooks();
        final match =
            userBooks.where((b) => b.title == _bookTitle).firstOrNull;
        bookId = match?.id;
      } catch (e) {
        debugPrint('Erreur recherche livre par titre: $e');
      }
    }

    if (bookId != null) {
      try {
        final book = await BooksService().getBookById(bookId);
        final stats =
            await ReadingSessionService().getBookStats(bookId.toString());
        if (!mounted) return;
        showBookFinishedShareSheet(
          context: context,
          book: book,
          stats: stats,
        );
        return;
      } catch (e) {
        debugPrint('Erreur chargement livre pour partage: $e');
      }
    }

    // Fallback: text-only share
    final l10n = AppLocalizations.of(context);
    final title = _bookTitle ?? l10n.shareDefaultBook;
    final author = _bookAuthor != null ? l10n.shareByAuthor(_bookAuthor!) : '';
    final shareText =
        l10n.shareFinishedText(title, author, ReferralService.shareUrl);
    if (!mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    final origin =
        box != null ? box.localToGlobal(Offset.zero) & box.size : null;
    await Share.share(shareText, sharePositionOrigin: origin);
  }

  void _showDetails() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) =>
          _ActivityDetailsSheet(activity: widget.activity),
    );
  }

  Future<void> _navigateToBookDetail() async {
    final payload = widget.activity['payload'] as Map<String, dynamic>?;
    if (payload == null) return;

    Book? book;

    // 1) Try by book_id
    final rawId = payload['book_id'];
    if (rawId != null) {
      try {
        final row = await supabase
            .from('books')
            .select()
            .eq('id', rawId)
            .maybeSingle();
        if (row != null) book = Book.fromJson(row);
      } catch (e) {
        debugPrint('navigateToBookDetail by id failed: $e');
      }
    }

    // 2) Fallback: search by title in user's library
    if (book == null && _bookTitle != null) {
      try {
        final userBooks = await BooksService().getUserBooks();
        book = userBooks.where((b) => b.title == _bookTitle).firstOrNull;
      } catch (e) {
        debugPrint('navigateToBookDetail by title failed: $e');
      }
    }

    if (!mounted || book == null) return;

    final authorId = widget.activity['author_id'] as String?;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BookDetailPage(
          book: book!,
          sharedByUserId: authorId,
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  String _getTimeAgo(String? createdAt) {
    if (createdAt == null) return AppLocalizations.of(context).timeAgoRecently;
    try {
      final DateTime activityTime = DateTime.parse(createdAt);
      final Duration difference = DateTime.now().difference(activityTime);
      if (difference.inSeconds < 60) return AppLocalizations.of(context).justNow;
      if (difference.inMinutes < 60) return AppLocalizations.of(context).timeAgoMinutes(difference.inMinutes);
      if (difference.inHours < 24) return AppLocalizations.of(context).timeAgoHours(difference.inHours);
      if (difference.inDays < 7) return AppLocalizations.of(context).timeAgoDays(difference.inDays);
      return AppLocalizations.of(context).timeAgoWeeks((difference.inDays / 7).floor());
    } catch (e) {
      return AppLocalizations.of(context).timeAgoRecently;
    }
  }

  /// Détecte une lecture importée / antérieure à LexDay :
  /// session "fantôme" qui couvre tout le livre sans durée enregistrée.
  bool _isPreviousRead({
    required double? durationMinutes,
    required int? startPage,
    required int? endPage,
    required int? bookPageCount,
  }) {
    final noDuration = durationMinutes == null || durationMinutes <= 0;
    final wholeBook = startPage == 1 &&
        bookPageCount != null &&
        bookPageCount > 0 &&
        endPage != null &&
        endPage >= bookPageCount;
    return noDuration && wholeBook;
  }

  String _formatDuration(double? durationMinutes) {
    if (durationMinutes == null || durationMinutes <= 0) return '';
    final hours = (durationMinutes / 60).floor();
    final minutes = (durationMinutes % 60).round();
    if (hours > 0) return '${hours}h${minutes.toString().padLeft(2, '0')}';
    return '$minutes min';
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final displayName = widget.activity['author_name'] as String?;
    final userName = displayName ??
        widget.activity['author_email'] as String? ??
        AppLocalizations.of(context).friendDefaultName;
    final userAvatar = widget.activity['author_avatar'] as String?;
    final authorId = widget.activity['author_id'] as String?;
    final payload = widget.activity['payload'] as Map<String, dynamic>?;
    final createdAt = widget.activity['created_at'] as String?;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isOwn = authorId == supabase.auth.currentUser?.id;

    final durationMinutes =
        (payload?['duration_minutes'] as num?)?.toDouble();
    final pagesRead = payload?['pages_read'] as int?;
    final startPage = payload?['start_page'] as int?;
    final endPage = payload?['end_page'] as int?;
    final isPreviousRead = _isPreviousRead(
      durationMinutes: durationMinutes,
      startPage: startPage,
      endPage: endPage,
      bookPageCount: _bookPageCount,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AnimatedBuilder(
        animation: _borderController,
        builder: (context, child) {
          return RepaintBoundary(
            child: CustomPaint(
              painter: _AnimatedBorderPainter(
                angle: _borderController.value * 2 * pi,
                isDark: isDark,
              ),
              child: child,
            ),
          );
        },
        child: Container(
          margin: const EdgeInsets.all(2), // space for the border stroke
          decoration: BoxDecoration(
            color: isDark ? _BFColors.bgDark : _BFColors.bgLight,
            borderRadius: BorderRadius.circular(24),
          ),
          clipBehavior: Clip.antiAlias,
          child: AnimatedBuilder(
            animation: _revealController,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnim.value,
                child: Opacity(
                  opacity: _fadeAnim.value.clamp(0.0, 1.0),
                  child: child,
                ),
              );
            },
            child: Stack(
              children: [
                // Floating particles behind content
                Positioned.fill(
                  child: _FloatingParticlesWidget(isDark: isDark),
                ),

                // Subtle golden halo at top
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 120,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: const Alignment(0, -1),
                        radius: 1.2,
                        colors: [
                          const Color(0xFFD4A855).withValues(alpha: isDark ? 0.08 : 0.12),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),

                // Main content
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // --- Header ---
                      _buildHeader(
                        context,
                        userName: userName,
                        userAvatar: userAvatar,
                        authorId: authorId,
                        createdAt: createdAt,
                        isDark: isDark,
                      ),

                      const SizedBox(height: 16),

                      // --- Badge pill ---
                      // --- Tappable zone: badge + hero + stats ---
                      GestureDetector(
                        onTap: _navigateToBookDetail,
                        behavior: HitTestBehavior.opaque,
                        child: Column(
                          children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: isDark
                              ? _BFColors.badgeTextDark.withValues(alpha: 0.12)
                              : _BFColors.badgeTextLight.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        child: Text(
                          '🎉  ${AppLocalizations.of(context).feedBookFinishedShout}',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                            color: isDark
                                ? _BFColors.badgeTextDark
                                : _BFColors.badgeTextLight,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Hero zone: cover + glow + checkmark
                            SizedBox(
                              width: 130,
                              height: 170,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  // Radial glow behind cover
                                  Container(
                                    width: 130,
                                    height: 170,
                                    decoration: BoxDecoration(
                                      gradient: RadialGradient(
                                        colors: isDark
                                            ? [
                                                _BFColors.glowStartDark
                                                    .withValues(alpha: 0.5),
                                                _BFColors.glowEndDark
                                                    .withValues(alpha: 0.0),
                                              ]
                                            : [
                                                _BFColors.glowStartLight
                                                    .withValues(alpha: 0.6),
                                                _BFColors.glowEndLight
                                                    .withValues(alpha: 0.0),
                                              ],
                                      ),
                                    ),
                                  ),

                                  // Book cover with golden spine
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: 4,
                                        height: 140,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(2),
                                          gradient: const LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            colors: [
                                              Color(0xFFE8C878),
                                              Color(0xFFD4A855),
                                              Color(0xFFB8923A),
                                            ],
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 2),
                                      CachedBookCover(
                                        imageUrl: _bookCover,
                                        isbn: _bookIsbn,
                                        googleId: _bookGoogleId,
                                        title: _bookTitle,
                                        author: _bookAuthor,
                                        width: 100,
                                        height: 150,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ],
                                  ),

                                  // Checkmark — doré
                                  Positioned(
                                    top: 2,
                                    right: 6,
                                    child: Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFD4A855),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: isDark
                                              ? _BFColors.checkBorderDark
                                              : _BFColors.checkBorderLight,
                                          width: 3,
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 14),

                            // Title
                            if (_bookTitle != null)
                              Text(
                                _bookTitle!,
                                style: GoogleFonts.libreBaskerville(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  color: isDark
                                      ? _BFColors.titleDark
                                      : _BFColors.titleLight,
                                  height: 1.2,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),

                            if (_bookAuthor != null) ...[
                              const SizedBox(height: 8),
                              Text(
                                '◆',
                                style: TextStyle(
                                  fontSize: 8,
                                  color: const Color(0xFFD4A855).withValues(alpha: 0.5),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                _bookAuthor!,
                                style: GoogleFonts.libreBaskerville(
                                  fontSize: 14,
                                  fontStyle: FontStyle.italic,
                                  color: isDark
                                      ? const Color(0xFFE8C878)
                                      : const Color(0xFFB8923A),
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],

                      const SizedBox(height: 20),

                      // Pour une lecture importée : badge dédié à la place
                      // des stats (qui n'auraient pas de sens : 0 min, etc.)
                      if (isPreviousRead)
                        const Center(child: _PreviousReadBadge())
                      else
                        _buildStatsPills(
                          isDark: isDark,
                          durationMinutes: durationMinutes,
                          pagesRead: pagesRead,
                          endPage: endPage,
                          isOwn: isOwn,
                        ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 14),

                      // --- Footer ---
                      _buildFooter(context, isDark: isDark, isOwn: isOwn),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Header
  // ---------------------------------------------------------------------------

  Widget _buildHeader(
    BuildContext context, {
    required String userName,
    required String? userAvatar,
    required String? authorId,
    required String? createdAt,
    required bool isDark,
  }) {
    final secondary =
        isDark ? _BFColors.secondaryDark : _BFColors.secondaryLight;

    return Row(
      children: [
        GestureDetector(
          onTap: authorId != null
              ? () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FriendProfilePage(
                        userId: authorId,
                        initialName: userName,
                        initialAvatar: userAvatar,
                      ),
                    ),
                  )
              : null,
          child: CachedProfileAvatar(
            imageUrl: userAvatar,
            userName: userName,
            radius: 22,
            backgroundColor:
                const Color(0xFF3D5C55).withValues(alpha: 0.15),
            textColor: const Color(0xFF3D5C55),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                userName,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: isDark ? _BFColors.titleDark : _BFColors.titleLight,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                '${AppLocalizations.of(context).activityBookFinished} · ${_getTimeAgo(createdAt).toLowerCase()}',
                style: TextStyle(fontSize: 12, color: secondary),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: _showDetails,
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Icon(Icons.more_horiz, size: 22, color: secondary),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Stats pills
  // ---------------------------------------------------------------------------

  Widget _buildStatsPills({
    required bool isDark,
    required double? durationMinutes,
    required int? pagesRead,
    required int? endPage,
    required bool isOwn,
  }) {
    final pills = <_StatPillData>[];

    // Total reading time
    if (isOwn && _bookStats != null && _bookStats!.totalMinutesRead > 0) {
      pills.add(_StatPillData(
        icon: Icons.timer_outlined,
        value: _formatDuration(_bookStats!.totalMinutesRead.toDouble()),
        label: 'total',
      ));
    } else if (durationMinutes != null && durationMinutes > 0) {
      pills.add(_StatPillData(
        icon: Icons.timer_outlined,
        value: _formatDuration(durationMinutes),
        label: AppLocalizations.of(context).durationStatLabel,
      ));
    }

    // Pages
    if (isOwn && _bookStats != null && _bookStats!.totalPagesRead > 0) {
      pills.add(_StatPillData(
        icon: Icons.auto_stories_outlined,
        value: '${_bookStats!.totalPagesRead}',
        label: 'pages',
      ));
    } else if (endPage != null && endPage > 0) {
      pills.add(_StatPillData(
        icon: Icons.auto_stories_outlined,
        value: '$endPage',
        label: 'pages',
      ));
    } else if (pagesRead != null && pagesRead > 0) {
      pills.add(_StatPillData(
        icon: Icons.auto_stories_outlined,
        value: '$pagesRead',
        label: 'pages',
      ));
    }

    // Sessions (own only)
    if (isOwn && _bookStats != null && _bookStats!.sessionsCount > 0) {
      pills.add(_StatPillData(
        icon: Icons.repeat,
        value: '${_bookStats!.sessionsCount}',
        label: 'sessions',
      ));
    }

    // Streak / flow (own only)
    if (isOwn && _currentFlow != null && _currentFlow! > 0) {
      pills.add(_StatPillData(
        icon: Icons.local_fire_department_outlined,
        value: '$_currentFlow',
        label: 'jours',
      ));
    }

    if (pills.isEmpty) return const SizedBox.shrink();

    return AnimatedBuilder(
      animation: _statsController,
      builder: (context, _) {
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: List.generate(pills.length, (i) {
            final t = Interval(
              (i * 0.15).clamp(0.0, 0.7),
              ((i * 0.15) + 0.4).clamp(0.0, 1.0),
              curve: Curves.easeOut,
            ).transform(_statsController.value);
            return Transform.translate(
              offset: Offset(0, 10 * (1 - t)),
              child: Opacity(
                opacity: t.clamp(0.0, 1.0),
                child: _StatPill(
                  icon: pills[i].icon,
                  value: pills[i].value,
                  label: pills[i].label,
                  isDark: isDark,
                ),
              ),
            );
          }),
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Footer
  // ---------------------------------------------------------------------------

  Widget _buildFooter(BuildContext context,
      {required bool isDark, required bool isOwn}) {
    final secondary =
        isDark ? _BFColors.secondaryDark : _BFColors.secondaryLight;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: ReactionsBar(
            reactionCounts: _reactionCounts,
            userEmoji: _userEmoji,
            onOpenPicker: _openReactionPicker,
            onToggleReaction: _toggleReaction,
          ),
        ),
        const SizedBox(width: 8),
        // Comment button
        GestureDetector(
          onTap: _showCommentsSheet,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isDark
                  ? _BFColors.likeInactiveBgDark
                  : _BFColors.likeInactiveBgLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.chat_bubble_outline, size: 18, color: secondary),
                if (_commentCount > 0) ...[
                  const SizedBox(width: 4),
                  Text(
                    '$_commentCount',
                    style: TextStyle(
                      fontSize: 13,
                      color: secondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        // Share button (own activity only)
        if (isOwn) ...[
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              _showShareSheet();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: isDark
                    ? _BFColors.likeInactiveBgDark
                    : _BFColors.likeInactiveBgLight,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(Icons.share_outlined, size: 18, color: secondary),
            ),
          ),
        ],
      ],
    );
  }
}

// =============================================================================
// Animated border painter (rotating conic gradient)
// =============================================================================
class _AnimatedBorderPainter extends CustomPainter {
  final double angle;
  final bool isDark;

  _AnimatedBorderPainter({required this.angle, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(
      rect.deflate(1),
      const Radius.circular(25), // slightly larger than inner 24
    );

    final gradient = SweepGradient(
      colors: _BFColors.borderColors,
      transform: GradientRotation(angle),
    );

    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.saveLayer(rect, Paint());
    canvas.drawRRect(rrect, paint);

    // Apply opacity
    final opacityPaint = Paint()
      ..color = Color.fromRGBO(
          0,
          0,
          0,
          isDark
              ? _BFColors.borderOpacityDark
              : _BFColors.borderOpacityLight);
    canvas.drawRect(rect, opacityPaint..blendMode = BlendMode.dstIn);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _AnimatedBorderPainter old) =>
      old.angle != angle || old.isDark != isDark;
}

// =============================================================================
// Floating particles
// =============================================================================
class _ParticleData {
  final double x; // 0..1 relative position
  final double y;
  final double size;
  final double opacity;
  final double phaseX;
  final double phaseY;
  final double amplitudeX;
  final double amplitudeY;
  final double speed; // period in seconds
  final int colorIndex;

  const _ParticleData({
    required this.x,
    required this.y,
    required this.size,
    required this.opacity,
    required this.phaseX,
    required this.phaseY,
    required this.amplitudeX,
    required this.amplitudeY,
    required this.speed,
    required this.colorIndex,
  });
}

class _FloatingParticlesWidget extends StatefulWidget {
  final bool isDark;
  const _FloatingParticlesWidget({required this.isDark});

  @override
  State<_FloatingParticlesWidget> createState() =>
      _FloatingParticlesWidgetState();
}

class _FloatingParticlesWidgetState extends State<_FloatingParticlesWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_ParticleData> _particles;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 7),
      vsync: this,
    )..repeat();

    final rng = Random(42); // deterministic seed for consistent layout
    _particles = List.generate(20, (i) {
      return _ParticleData(
        x: rng.nextDouble(),
        y: 0.15 + rng.nextDouble() * 0.55, // hero zone area
        size: 2.0 + rng.nextDouble() * 3.0,
        opacity: 0.15 + rng.nextDouble() * 0.45,
        phaseX: rng.nextDouble() * 2 * pi,
        phaseY: rng.nextDouble() * 2 * pi,
        amplitudeX: 2.0 + rng.nextDouble() * 2.0,
        amplitudeY: 5.0 + rng.nextDouble() * 5.0,
        speed: 3.0 + rng.nextDouble() * 4.0,
        colorIndex: rng.nextInt(_BFColors.particleColors.length),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (_, __) => CustomPaint(
            painter: _ParticlesPainter(
              particles: _particles,
              progress: _controller.value,
            ),
            size: Size.infinite,
          ),
        ),
      ),
    );
  }
}

class _ParticlesPainter extends CustomPainter {
  final List<_ParticleData> particles;
  final double progress;

  _ParticlesPainter({required this.particles, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final t = progress * (7.0 / p.speed) + p.phaseY;
      final dx = sin(t * 2 * pi + p.phaseX) * p.amplitudeX;
      final dy = sin(t * 2 * pi) * p.amplitudeY;

      final cx = p.x * size.width + dx;
      final cy = p.y * size.height + dy;

      final color =
          _BFColors.particleColors[p.colorIndex].withValues(alpha: p.opacity);
      final paint = Paint()..color = color;
      canvas.drawCircle(Offset(cx, cy), p.size / 2, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlesPainter old) =>
      old.progress != progress;
}

// =============================================================================
// Previous-read badge — affiché à la place des stats pour les livres
// importés / déjà lus avant LexDay (durée 0, session "fantôme" qui couvre
// tout le livre). Évite l'affichage trompeur "0 min".
// =============================================================================
class _PreviousReadBadge extends StatelessWidget {
  const _PreviousReadBadge();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark
        ? AppColors.gold.withValues(alpha: 0.9)
        : const Color(0xFFB8923A);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: isDark ? 0.20 : 0.12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(
          color: accent.withValues(alpha: 0.4),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.history_edu_rounded, size: 16, color: accent),
          const SizedBox(width: 8),
          Text(
            AppLocalizations.of(context).previousReadTitle,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: accent,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// Stat pill
// =============================================================================
class _StatPillData {
  final IconData icon;
  final String value;
  final String label;
  const _StatPillData(
      {required this.icon, required this.value, required this.label});
}

class _StatPill extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final bool isDark;

  const _StatPill({
    required this.icon,
    required this.value,
    required this.label,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? _BFColors.pillBgDark : _BFColors.pillBgLight,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(
          color: isDark ? _BFColors.pillBorderDark : _BFColors.pillBorderLight,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14,
            color: isDark ? _BFColors.pillLabelDark : _BFColors.pillLabelLight,
          ),
          const SizedBox(width: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color:
                  isDark ? _BFColors.pillValueDark : _BFColors.pillValueLight,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color:
                  isDark ? _BFColors.pillLabelDark : _BFColors.pillLabelLight,
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// Activity details sheet (reused from FriendActivityCard pattern)
// =============================================================================
class _ActivityDetailsSheet extends StatelessWidget {
  final Map<String, dynamic> activity;
  const _ActivityDetailsSheet({required this.activity});

  String _formatDateTime(BuildContext context, String? dateStr) {
    if (dateStr == null) return '-';
    try {
      final date = DateTime.parse(dateStr);
      return AppLocalizations.of(context).dateAtTime(
        '${date.day}/${date.month}/${date.year}',
        '${date.hour}:${date.minute.toString().padLeft(2, '0')}',
      );
    } catch (e) {
      return '-';
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayName = activity['author_name'] as String?;
    final userName =
        displayName ?? activity['author_email'] as String? ?? AppLocalizations.of(context).friendDefaultName;
    final payload = activity['payload'] as Map<String, dynamic>?;
    final pagesRead = payload?['pages_read'] as int?;
    final durationMinutes =
        (payload?['duration_minutes'] as num?)?.toDouble();
    final startPage = payload?['start_page'] as int?;
    final endPage = payload?['end_page'] as int?;
    final bookTitle = payload?['book_title'] as String?;
    final bookAuthor = payload?['book_author'] as String?;
    final createdAt = activity['created_at'] as String?;

    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                AppLocalizations.of(context).detailsTitle,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _DetailStatCard(
                  icon: Icons.menu_book,
                  value: '${pagesRead ?? 0}',
                  label: 'pages',
                  color: const Color(0xFF3D5C55),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _DetailStatCard(
                  icon: Icons.schedule,
                  value: durationMinutes != null
                      ? '${durationMinutes.round()}min'
                      : '-',
                  label: AppLocalizations.of(context).durationStatLabel,
                  color: const Color(0xFF3D5C55),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _InfoRow(icon: Icons.person, label: 'Lecteur', value: userName),
          const SizedBox(height: 12),
          if (bookTitle != null)
            _InfoRow(icon: Icons.book, label: 'Livre', value: bookTitle),
          if (bookAuthor != null) ...[
            const SizedBox(height: 12),
            _InfoRow(icon: Icons.edit, label: 'Auteur', value: bookAuthor),
          ],
          const SizedBox(height: 12),
          _InfoRow(
            icon: Icons.bookmark,
            label: 'Pages',
            value: startPage != null && endPage != null
                ? 'Page $startPage → $endPage'
                : '-',
          ),
          const SizedBox(height: 12),
          _InfoRow(
            icon: Icons.calendar_today,
            label: 'Date',
            value: _formatDateTime(context, createdAt),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _DetailStatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;
  const _DetailStatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: color),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon,
            size: 20,
            color: Theme.of(context)
                .colorScheme
                .onSurface
                .withValues(alpha: 0.6)),
        const SizedBox(width: 12),
        Text(
          label,
          style: TextStyle(
            color: Theme.of(context)
                .colorScheme
                .onSurface
                .withValues(alpha: 0.6),
            fontSize: 14,
          ),
        ),
        const Spacer(),
        Flexible(
          child: Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            textAlign: TextAlign.right,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
