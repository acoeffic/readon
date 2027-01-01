import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../l10n/app_localizations.dart';
import '../../models/reading_session.dart';
import '../../models/book.dart';
import '../../models/feature_flags.dart';
import '../../providers/subscription_provider.dart';
import '../../services/native_paywall_service.dart';
import '../../services/reading_session_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/constrained_content.dart';
import '../../widgets/cached_book_cover.dart';
import '../../widgets/reading_for_picker.dart';
import '../../services/referral_service.dart';

class SessionDetailPage extends StatefulWidget {
  final ReadingSession session;
  final Book? book;
  final bool isOwn;

  const SessionDetailPage({
    super.key,
    required this.session,
    this.book,
    this.isOwn = true,
  });

  @override
  State<SessionDetailPage> createState() => _SessionDetailPageState();
}

class _SessionDetailPageState extends State<SessionDetailPage> {
  late bool _isHidden;

  /// « Pour qui » modifiable a posteriori (sessions de l'utilisateur courant
  /// uniquement) — état local, mis à jour en base via updateSessionReadingFor.
  String? _readingFor;
  Map<String, double> _userAverages = {};
  // null = pas encore chargé. Renseigné seulement quand on regarde la session
  // de quelqu'un d'autre, pour décider si on a le droit d'afficher le bloc
  // « Insights » (feature premium qui appartient au propriétaire).
  bool? _ownerIsPremium;

  @override
  void initState() {
    super.initState();
    _isHidden = widget.session.isHidden;
    _readingFor = widget.session.readingFor;
    _loadAverages();
    // Inutile de vérifier le statut premium du propriétaire si les insights
    // sont gratuits pour tout le monde (advancedStats hors premium).
    if (!widget.isOwn &&
        !FeatureFlags.isAvailable(Feature.advancedStats, isPremium: false)) {
      _loadOwnerPremiumStatus();
    }
  }

  Future<void> _loadAverages() async {
    try {
      final averages = await ReadingSessionService().getUserReadingAverages();
      if (!mounted) return;
      setState(() => _userAverages = averages);
    } catch (_) {}
  }

  Future<void> _loadOwnerPremiumStatus() async {
    try {
      final res = await Supabase.instance.client
          .from('profiles')
          .select('is_premium')
          .eq('id', widget.session.userId)
          .maybeSingle();
      if (!mounted) return;
      setState(() => _ownerIsPremium = (res?['is_premium'] as bool?) ?? false);
    } catch (_) {
      if (!mounted) return;
      // En cas d'échec, on reste prudent : on ne révèle pas la feature.
      setState(() => _ownerIsPremium = false);
    }
  }

  Future<void> _toggleHidden() async {
    final l = AppLocalizations.of(context);
    final newValue = !_isHidden;
    setState(() => _isHidden = newValue);

    try {
      await ReadingSessionService().toggleSessionHidden(
        widget.session.id,
        newValue,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 4),
          content: Text(newValue
              ? l.sessionHiddenInfo
              : l.sessionVisible),
          action: SnackBarAction(
            label: l.cancel,
            onPressed: () async {
              // Le snackbar survit à la page : « Annuler » peut être touché
              // après un retour arrière, sur un State démonté.
              if (mounted) setState(() => _isHidden = !newValue);
              try {
                await ReadingSessionService().toggleSessionHidden(
                  widget.session.id,
                  !newValue,
                );
              } catch (_) {}
            },
          ),
        ),
      );
    } catch (e) {
      setState(() => _isHidden = !newValue);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).errorModifying)),
      );
    }
  }

  Future<void> _deleteSession() async {
    final l = AppLocalizations.of(context);
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.deleteSessionTitle),
        content: Text(l.deleteSessionMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(l.deleteButton),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      try {
        await ReadingSessionService().cancelSession(
          widget.session.id,
          startTime: widget.session.startTime,
          reason: 'deleted_from_detail',
        );
        if (mounted) {
          Navigator.of(context).pop(true);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppLocalizations.of(context).errorDeleting)),
          );
        }
      }
    }
  }

  void _shareSession() {
    final bookTitle = widget.book?.title ?? AppLocalizations.of(context).shareDefaultBook;
    final author = widget.book?.author ?? '';
    final pages = widget.session.pagesRead;
    final duration = _formatDuration(widget.session.durationMinutes);

    final text = AppLocalizations.of(context).sessionShareText(
      pages,
      bookTitle,
      author.isNotEmpty ? AppLocalizations.of(context).shareByAuthor(author) : '',
      duration,
      ReferralService.shareUrl,
    );
    final box = context.findRenderObject() as RenderBox?;
    final origin = box != null
        ? box.localToGlobal(Offset.zero) & box.size
        : null;
    Share.share(text, sharePositionOrigin: origin);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? const Color(0xFF2A2A2A) : Colors.white;
    final terracotta = const Color(0xFFCC8B65);
    final subtitleColor = isDark ? Colors.grey[400]! : Colors.grey[500]!;

    return Scaffold(
      backgroundColor:
          isDark ? Theme.of(context).scaffoldBackgroundColor : AppColors.bgLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: cardColor.withValues(alpha: 0.9),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.chevron_left,
                color: isDark ? Colors.white : Colors.black87, size: 20),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          l.sessionTag,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
            color: isDark ? Colors.white70 : Colors.black54,
          ),
        ),
        centerTitle: true,
        actions: [
          if (widget.isOwn) ...[
            IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: cardColor.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _isHidden ? Icons.visibility : Icons.visibility_off_outlined,
                  color: isDark ? Colors.white70 : Colors.black54,
                  size: 18,
                ),
              ),
              tooltip: _isHidden ? l.makeVisible : l.hideSessionBtn,
              onPressed: _toggleHidden,
            ),
            IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: cardColor.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.delete_outline,
                    color: Colors.red, size: 18),
              ),
              onPressed: _deleteSession,
            ),
          ],
        ],
      ),
      body: ConstrainedContent(
        child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 8),

            // Hidden indicator
            if (_isHidden && widget.isOwn)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.orange.shade900.withValues(alpha: 0.3)
                      : Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.visibility_off, color: Colors.orange.shade700, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l.sessionHiddenInfo,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.orange.shade800,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // Book Header with progress
            _buildBookHeader(isDark, terracotta, subtitleColor),

            // Reading for badge (modifiable si c'est sa propre session)
            if (widget.isOwn || _readingFor != null) ...[
              const SizedBox(height: 12),
              _buildReadingForBadge(isDark),
            ],

            const SizedBox(height: 24),

            // Stats Row (duration, pages, pace)
            if (!widget.session.isActive) ...[
              _buildStatsCard(isDark, cardColor, terracotta, subtitleColor),
              const SizedBox(height: 16),

              // Session Progression
              _buildProgressionCard(isDark, cardColor, terracotta, subtitleColor),
              const SizedBox(height: 16),

              // Insights
              _buildInsightsCard(isDark, cardColor),
              const SizedBox(height: 16),

              // Timeline
              _buildTimelineCard(isDark, cardColor, terracotta, subtitleColor),
              const SizedBox(height: 20),

              // Share Button
              if (widget.isOwn) _buildShareButton(isDark),
            ] else ...[
              _buildActiveSessionCard(isDark, cardColor, terracotta),
            ],

            const SizedBox(height: 32),
          ],
        ),
      ),
      ),
    );
  }

  /// Ouvre le sélecteur et enregistre la modification en base.
  /// 'myself' → NULL (convention identique au démarrage de session).
  Future<void> _editReadingFor() async {
    final selected = await showReadingForPicker(
      context,
      current: _readingFor ?? 'myself',
    );
    if (selected == null || !mounted) return;

    final newValue = selected == 'myself' ? null : selected;
    if (newValue == _readingFor) return;

    final previous = _readingFor;
    setState(() => _readingFor = newValue);
    try {
      await ReadingSessionService()
          .updateSessionReadingFor(widget.session.id, newValue);
    } catch (_) {
      if (!mounted) return;
      setState(() => _readingFor = previous);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).errorModifying)),
      );
    }
  }

  Widget _buildReadingForBadge(bool isDark) {
    final l = AppLocalizations.of(context);
    final hasValue = _readingFor != null;
    final canEdit = widget.isOwn;
    final label = hasValue
        ? l.readingForDisplay(readingForLabel(l, _readingFor!))
        : l.readingForAddPrompt;
    final accentText =
        isDark ? const Color(0xFFCC8B65) : const Color(0xFF9A6840);
    final mutedText =
        isDark ? Colors.white.withValues(alpha: 0.5) : Colors.black45;

    return GestureDetector(
      onTap: canEdit ? _editReadingFor : null,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: hasValue
              ? (isDark
                  ? const Color(0xFFCC8B65).withValues(alpha: 0.15)
                  : const Color(0xFFCC8B65).withValues(alpha: 0.08))
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: hasValue
                ? const Color(0xFFCC8B65).withValues(alpha: 0.25)
                : mutedText.withValues(alpha: 0.35),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              hasValue ? readingForEmoji(_readingFor!) : '\u{1F4D6}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: hasValue ? accentText : mutedText,
              ),
            ),
            if (canEdit) ...[
              const SizedBox(width: 6),
              Icon(
                hasValue ? Icons.edit_rounded : Icons.add_rounded,
                size: 14,
                color: (hasValue ? accentText : mutedText)
                    .withValues(alpha: 0.7),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBookHeader(bool isDark, Color terracotta, Color subtitleColor) {
    final l = AppLocalizations.of(context);
    final progressPercent = _getBookProgress();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Book cover
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: CachedBookCover(
            imageUrl: widget.book?.coverUrl,
            isbn: widget.book?.isbn,
            googleId: widget.book?.googleId,
            title: widget.book?.title,
            author: widget.book?.author,
            width: 80,
            height: 110,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Text(
                widget.book?.title ?? l.unknownBook,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: isDark ? Colors.white : Colors.black87,
                  height: 1.2,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (widget.book?.author != null) ...[
                const SizedBox(height: 4),
                Text(
                  widget.book!.author!,
                  style: TextStyle(
                    fontSize: 14,
                    color: subtitleColor,
                    fontWeight: FontWeight.w400,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              const SizedBox(height: 10),
              // Progress bar
              Row(
                children: [
                  Text(
                    l.bookProgression,
                    style: TextStyle(
                      fontSize: 12,
                      color: subtitleColor,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    progressPercent != null ? '${progressPercent.round()}%' : '',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: terracotta,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progressPercent != null ? progressPercent / 100 : 0,
                  backgroundColor:
                      isDark ? Colors.grey[700] : const Color(0xFFE8E0D8),
                  valueColor:
                      AlwaysStoppedAnimation<Color>(AppColors.primary),
                  minHeight: 5,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    l.pageAbbrev(widget.session.endPage ?? widget.session.startPage),
                    style: TextStyle(
                      fontSize: 11,
                      color: subtitleColor,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    widget.book?.pageCount != null ? l.nPages(widget.book!.pageCount!) : '',
                    style: TextStyle(
                      fontSize: 11,
                      color: subtitleColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsCard(
      bool isDark, Color cardColor, Color terracotta, Color subtitleColor) {
    final l = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatItem(
            '\u{23F1}',
            _formatDuration(widget.session.durationMinutes),
            l.durationLabel,
            terracotta,
            subtitleColor,
          ),
          _buildStatItem(
            '\u{1F4C4}',
            '${widget.session.pagesRead}',
            l.pagesReadLabel,
            terracotta,
            subtitleColor,
          ),
          _buildStatItem(
            '\u{1F4C8}',
            _formatPace(),
            l.paceLabel,
            terracotta,
            subtitleColor,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String emoji, String value, String label,
      Color valueColor, Color labelColor) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 24)),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: valueColor,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: labelColor,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressionCard(
      bool isDark, Color cardColor, Color terracotta, Color subtitleColor) {
    final l = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                l.sessionProgression,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.primary.withValues(alpha: 0.2)
                      : AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  l.plusPages(widget.session.pagesRead),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              // Start page
              _buildPageBubble(
                l.startLabel,
                '${widget.session.startPage}',
                isDark,
                false,
              ),
              // Dashed line with arrow
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomPaint(
                        size: const Size(double.infinity, 2),
                        painter: _DashedLinePainter(
                          color: isDark
                              ? Colors.grey[600]!
                              : const Color(0xFFD0C8C0),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // End page
              _buildPageBubble(
                l.endLabel,
                '${widget.session.endPage ?? widget.session.startPage}',
                isDark,
                true,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPageBubble(
      String label, String page, bool isDark, bool isEnd) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isEnd
            ? (isDark
                ? AppColors.primary.withValues(alpha: 0.15)
                : AppColors.primary.withValues(alpha: 0.08))
            : (isDark ? Colors.grey[800] : const Color(0xFFF5F0EB)),
        borderRadius: BorderRadius.circular(14),
        border: isEnd
            ? Border.all(
                color: AppColors.primary.withValues(alpha: 0.3), width: 1)
            : null,
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isDark ? Colors.grey[400] : Colors.grey[500],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            page,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineCard(
      bool isDark, Color cardColor, Color terracotta, Color subtitleColor) {
    final l = AppLocalizations.of(context);
    final startTime = widget.session.startTime;
    final endTime = widget.session.endTime;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.timeline,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 20),
          // Start time
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 2,
                    height: 60,
                    color: isDark
                        ? Colors.grey[700]
                        : const Color(0xFFE0D8D0),
                  ),
                ],
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        // Session Kindle : l'heure réelle de lecture est
                        // inconnue (c'est celle de la synchro) → pas d'heure.
                        widget.session.isFromKindle
                            ? '--:--'
                            : _formatTime(startTime),
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        l.sessionStart,
                        style: TextStyle(
                          fontSize: 13,
                          color: subtitleColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text('\u{1F4C5}', style: const TextStyle(fontSize: 14)),
                      const SizedBox(width: 4),
                      Text(
                        widget.session.isFromKindle
                            ? _formatDateFull(startTime)
                            : '${_formatDateFull(startTime)} \u00B7 ${_getDayPeriod(startTime)}',
                        style: TextStyle(
                          fontSize: 12,
                          color: subtitleColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          // Duration badge
          Padding(
            padding: const EdgeInsets.only(left: 28),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: isDark
                    ? terracotta.withValues(alpha: 0.15)
                    : terracotta.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('\u{23F1}', style: const TextStyle(fontSize: 13)),
                  const SizedBox(width: 6),
                  Text(
                    l.ofReadingDuration(_formatDuration(widget.session.durationMinutes)),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: terracotta,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          // End time
          Row(
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isDark
                        ? Colors.grey[600]!
                        : const Color(0xFFD0C8C0),
                    width: 2,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Text(
                endTime != null && !widget.session.isFromKindle
                    ? _formatTime(endTime)
                    : '--:--',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                l.sessionEnd,
                style: TextStyle(
                  fontSize: 13,
                  color: subtitleColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildShareButton(bool isDark) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _shareSession,
        icon: const Icon(Icons.share_outlined, size: 20),
        label: const Text(
          'Partager',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
      ),
    );
  }

  Widget _buildActiveSessionCard(
      bool isDark, Color cardColor, Color terracotta) {
    final l = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.orange.shade900.withValues(alpha: 0.3)
            : Colors.orange.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Row(
        children: [
          Icon(Icons.timer, color: Colors.orange.shade700, size: 32),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.inProgressTag,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: Colors.orange.shade800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l.sessionStartedAtPage(widget.session.startPage),
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.orange.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Insights card ──────────────────────────────────────────────────

  Widget _buildInsightsCard(bool isDark, Color cardColor) {
    // advancedStats est désormais gratuit (19/08/2026) : les insights sont
    // visibles pour tout le monde. Si la feature redevenait premium, on
    // retrouve l'ancien comportement (owner premium requis sur la session
    // d'un autre, valeurs floutées + paywall sur la sienne).
    final freeForAll =
        FeatureFlags.isAvailable(Feature.advancedStats, isPremium: false);
    if (!freeForAll && !widget.isOwn && _ownerIsPremium != true) {
      return const SizedBox.shrink();
    }

    final l = AppLocalizations.of(context);
    final viewerUnlocked = FeatureFlags.isAvailable(
      Feature.advancedStats,
      isPremium: context.watch<SubscriptionProvider>().isPremium,
    );
    final showInClear = widget.isOwn ? viewerUnlocked : true;
    // Le call-to-action paywall n'a de sens que sur ma propre session.
    final showPaywall = widget.isOwn && !viewerUnlocked;
    final session = widget.session;

    final pagesPerMin = session.durationMinutes > 0
        ? session.pagesRead / session.durationMinutes
        : 0.0;
    final minPerPage = session.pagesRead > 0
        ? session.durationMinutes / session.pagesRead
        : 0.0;

    // Estimated finish date
    String? estimatedFinish;
    final pageCount = widget.book?.pageCount;
    final endPage = session.endPage;
    if (pageCount != null && endPage != null && pageCount > endPage) {
      final remaining = pageCount - endPage;
      final avgPagesPerDay = _userAverages['avg_pages_per_day'] ?? 0;
      if (avgPagesPerDay > 0) {
        final daysLeft = (remaining / avgPagesPerDay).ceil();
        final finishDate = DateTime.now().add(Duration(days: daysLeft));
        estimatedFinish = '${finishDate.day}/${finishDate.month}/${finishDate.year}';
      }
    }

    // vs. average
    String? vsAverage;
    final userAvgMinPerPage = _userAverages['avg_minutes_per_page'] ?? 0;
    if (userAvgMinPerPage > 0 && minPerPage > 0) {
      final diff = ((userAvgMinPerPage - minPerPage) / userAvgMinPerPage * 100).round();
      if (diff > 0) {
        vsAverage = l.fasterThanAverage(diff);
      } else if (diff < 0) {
        vsAverage = l.slowerThanAverage(diff.abs());
      } else {
        vsAverage = l.withinAverage;
      }
    }

    final paceValue = pagesPerMin >= 1
        ? '${pagesPerMin.toStringAsFixed(1)} p/min'
        : '${pagesPerMin.toStringAsFixed(2)} p/min';
    final timePerPageValue = minPerPage < 1
        ? '${(minPerPage * 60).round()} sec'
        : '${minPerPage.toStringAsFixed(1)} min';

    final insights = [
      _InsightData(emoji: '\u{1F4C8}', label: l.readingPace, value: paceValue),
      _InsightData(emoji: '\u{23F3}', label: l.avgTimePerPage, value: timePerPageValue),
      // Estimation et comparatif s'appuient sur _userAverages (= MES moyennes) :
      // ils n'ont aucun sens sur la session d'un autre utilisateur.
      if (estimatedFinish != null && widget.isOwn)
        _InsightData(emoji: '\u{1F4C5}', label: l.estimatedBookEnd, value: estimatedFinish),
      if (vsAverage != null && widget.isOwn)
        _InsightData(emoji: '\u{1F4CA}', label: l.vsYourAverage, value: vsAverage),
    ];

    if (insights.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: Row(
              children: [
                // Badge PREMIUM seulement si la feature est verrouillée
                if (showPaywall) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD4A54A),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'PREMIUM',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                Text(
                  l.sessionInsights,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...List.generate(insights.length, (i) {
            return Column(
              children: [
                if (i > 0)
                  Divider(
                    height: 1,
                    indent: 20,
                    endIndent: 20,
                    color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.grey.shade200,
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  child: Row(
                    children: [
                      Text(insights[i].emoji, style: const TextStyle(fontSize: 20)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          insights[i].label,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                      if (showInClear)
                        Text(
                          insights[i].value,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFD4A54A),
                          ),
                        )
                      else
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: ImageFiltered(
                            imageFilter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                            child: Text(
                              insights[i].value,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFD4A54A),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            );
          }),
          if (showPaywall) ...[
            const SizedBox(height: 4),
            GestureDetector(
              onTap: () => NativePaywallService.present(
                context,
                trigger: 'session_detail_stats',
                highlightedFeature: Feature.advancedStats,
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                decoration: const BoxDecoration(
                  color: Color(0xFFF9F0D9),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l.unlockInsights,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.brown.shade800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l.paceAndTrends,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.brown.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD4A54A),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        l.tryPremium,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ] else
            const SizedBox(height: 12),
        ],
      ),
    );
  }

  // Helpers

  double? _getBookProgress() {
    if (widget.book?.pageCount == null || widget.book!.pageCount == 0) return null;
    final currentPage = widget.session.endPage ?? widget.session.startPage;
    return (currentPage / widget.book!.pageCount!) * 100;
  }

  String _formatDuration(int minutes) {
    if (minutes < 60) return '${minutes}min';
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    if (mins == 0) return '${hours}h';
    return '${hours}h${mins.toString().padLeft(2, '0')}';
  }

  String _formatPace() {
    if (widget.session.pagesRead == 0 || widget.session.durationMinutes == 0) return '-';
    final minutesPerPage = widget.session.durationMinutes / widget.session.pagesRead;
    if (minutesPerPage < 1) {
      final pagesPerMinute = widget.session.pagesRead / widget.session.durationMinutes;
      return '${pagesPerMinute.toStringAsFixed(1)} p/min';
    }
    return '${minutesPerPage.round()} min/p';
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  String _formatDateFull(DateTime date) {
    const months = [
      'jan', 'fev', 'mar', 'avr', 'mai', 'juin',
      'juil', 'aout', 'sep', 'oct', 'nov', 'dec',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  String _getDayPeriod(DateTime time) {
    const days = [
      'Lundi', 'Mardi', 'Mercredi', 'Jeudi', 'Vendredi', 'Samedi', 'Dimanche'
    ];
    final dayName = days[time.weekday - 1];

    if (time.hour < 12) return '$dayName matin';
    if (time.hour < 18) return '$dayName apres-midi';
    return '$dayName soir';
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;

  _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const dashWidth = 6.0;
    const dashSpace = 4.0;
    double startX = 0;
    final y = size.height / 2;

    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, y),
        Offset(startX + dashWidth, y),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _InsightData {
  final String emoji;
  final String label;
  final String value;

  const _InsightData({
    required this.emoji,
    required this.label,
    required this.value,
  });
}
