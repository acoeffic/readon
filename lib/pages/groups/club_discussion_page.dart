import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../l10n/app_localizations.dart';
import '../../models/book.dart';
import '../../models/reading_group.dart';
import '../../services/club_discussions_service.dart';
import '../../services/moderation_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/cached_book_cover.dart';
import '../../widgets/cached_profile_avatar.dart';
import '../../widgets/constrained_content.dart';
import '../../widgets/report_sheet.dart';
import '../books/user_books_page.dart';

const _kSageGreen = Color(0xFF6B988D);
const _kGold = Color(0xFFC6A85A);

/// Discussion d'un club autour d'un livre.
class ClubDiscussionPage extends StatefulWidget {
  final String groupId;
  final int bookId;
  final ClubDiscussionsService? service;

  const ClubDiscussionPage({
    super.key,
    required this.groupId,
    required this.bookId,
    this.service,
  });

  @override
  State<ClubDiscussionPage> createState() => _ClubDiscussionPageState();
}

class _ClubDiscussionPageState extends State<ClubDiscussionPage> {
  static const _refreshEvery = Duration(seconds: 15);

  late final ClubDiscussionsService _service =
      widget.service ?? ClubDiscussionsService();
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  ReadingGroup? _group;
  Book? _book;

  /// Du plus récent au plus ancien (la liste est inversée à l'écran).
  List<ClubMessage> _messages = [];
  final Set<String> _revealed = {};
  bool _loading = true;
  bool _failed = false;
  bool _hasOlder = false;
  bool _loadingOlder = false;
  bool _sending = false;
  bool _refreshing = false;
  ClubMessage? _replyingTo;
  int? _spoilerPage;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _load();
    _timer = Timer.periodic(_refreshEvery, (_) {
      // Rien à demander au serveur si l'écran n'est pas visible.
      final visible = ModalRoute.of(context)?.isCurrent ?? false;
      final state = WidgetsBinding.instance.lifecycleState;
      if (visible && (state == null || state == AppLifecycleState.resumed)) {
        _refresh();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _failed = false;
    });
    try {
      final (group, book, messages) = await (
        _service.getGroup(widget.groupId),
        _service.getBook(widget.bookId),
        _service.getMessages(widget.groupId, widget.bookId),
      ).wait;
      if (!mounted) return;
      setState(() {
        _group = group;
        _book = book;
        _messages = messages;
        _hasOlder = messages.length >= ClubDiscussionsService.pageSize;
        _loading = false;
      });
    } catch (e) {
      debugPrint('ClubDiscussionPage._load: $e');
      if (!mounted) return;
      setState(() {
        _loading = false;
        _failed = true;
      });
    }
  }

  /// Recharge les messages récents en gardant les plus anciens déjà affichés.
  Future<void> _refresh() async {
    if (_loading || _failed || _refreshing) return;
    _refreshing = true;
    try {
      final latest = await _service.getMessages(widget.groupId, widget.bookId);
      if (!mounted) return;
      setState(() {
        if (latest.length < ClubDiscussionsService.pageSize) {
          _messages = latest;
          _hasOlder = false;
        } else {
          final oldest = latest.last.createdAt;
          _messages = [
            ...latest,
            ..._messages.where((m) => m.createdAt.isBefore(oldest)),
          ];
        }
      });
    } catch (e) {
      debugPrint('ClubDiscussionPage._refresh: $e');
    } finally {
      _refreshing = false;
    }
  }

  Future<void> _loadOlder() async {
    if (_loadingOlder || _messages.isEmpty) return;
    setState(() => _loadingOlder = true);
    try {
      final older = await _service.getMessages(
        widget.groupId,
        widget.bookId,
        before: _messages.last.createdAt,
      );
      if (!mounted) return;
      setState(() {
        final known = _messages.map((m) => m.id).toSet();
        _messages = [..._messages, ...older.where((m) => !known.contains(m.id))];
        _hasOlder = older.length >= ClubDiscussionsService.pageSize;
      });
    } catch (e) {
      debugPrint('ClubDiscussionPage._loadOlder: $e');
    } finally {
      if (mounted) setState(() => _loadingOlder = false);
    }
  }

  Future<void> _send() async {
    final content = _controller.text.trim();
    if (content.isEmpty || _sending) return;
    setState(() => _sending = true);
    try {
      await _service.postMessage(
        groupId: widget.groupId,
        bookId: widget.bookId,
        content: content,
        page: _spoilerPage,
        parentId: _replyingTo?.id,
      );
      if (!mounted) return;
      _controller.clear();
      setState(() {
        _replyingTo = null;
        _spoilerPage = null;
      });
      await _refresh();
      // La modération répond en une ou deux secondes.
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) _refresh();
      });
    } catch (e) {
      debugPrint('ClubDiscussionPage._send: $e');
      if (mounted) _snack(AppLocalizations.of(context).clubMessageError);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  void _snack(String text) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(text)));

  Future<void> _toggleSpoiler() async {
    if (_spoilerPage != null) {
      setState(() => _spoilerPage = null);
      return;
    }
    int? mine;
    try {
      mine = await _service.getMyPage(widget.bookId);
    } catch (_) {
      // Pas grave : le champ reste vide.
    }
    if (!mounted) return;
    final page = await showDialog<int>(
      context: context,
      builder: (_) => _SpoilerPageDialog(initialPage: mine),
    );
    if (page != null && mounted) setState(() => _spoilerPage = page);
  }

  Future<void> _delete(ClubMessage message) async {
    try {
      await _service.deleteMessage(message.id);
      if (!mounted) return;
      setState(() => _messages.removeWhere((m) => m.id == message.id));
    } catch (_) {
      if (mounted) _snack(AppLocalizations.of(context).actionImpossible);
    }
  }

  void _showActions(ClubMessage message) {
    final l = AppLocalizations.of(context);
    final isMine = message.authorId == _service.currentUserId;
    final canDelete = isMine || (_group?.isAdmin ?? false);
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (canDelete)
              ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.red),
                title: Text(l.clubMessageDelete),
                onTap: () {
                  Navigator.pop(ctx);
                  _delete(message);
                },
              ),
            if (!isMine) ...[
              ListTile(
                leading: const Icon(Icons.flag_outlined, color: Colors.red),
                title: Text(l.clubMessageReport),
                onTap: () {
                  Navigator.pop(ctx);
                  showReportSheet(
                    context,
                    targetType: ReportTargetType.groupMessage,
                    targetId: message.id,
                    targetUserId: message.authorId,
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.block, color: Colors.red),
                title: Text(l.blockUserAction),
                onTap: () async {
                  Navigator.pop(ctx);
                  final ok =
                      await ModerationService().blockUser(message.authorId);
                  if (!mounted) return;
                  _snack(ok ? l.userBlockedMessage : l.blockUserErrorMessage);
                  if (ok) {
                    setState(() => _messages
                        .removeWhere((m) => m.authorId == message.authorId));
                  }
                },
              ),
            ],
            ListTile(
              leading: const Icon(Icons.close),
              title: Text(l.cancel),
              onTap: () => Navigator.pop(ctx),
            ),
          ],
        ),
      ),
    );
  }

  bool _isMasked(ClubMessage m) => m.isSpoiler && !_revealed.contains(m.id);

  String _timeAgo(DateTime date, AppLocalizations l) {
    final d = DateTime.now().difference(date);
    if (d.inMinutes < 1) return l.justNow;
    if (d.inHours < 1) return l.timeAgoMinutes(d.inMinutes);
    if (d.inDays < 1) return l.timeAgoHours(d.inHours);
    return l.timeAgoDays(d.inDays);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.bgDark : AppColors.bgLight;
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        title: Text(
          _group?.name ?? l.clubDiscussions,
          style: GoogleFonts.cormorantGaramond(
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SafeArea(child: ConstrainedContent(child: _buildBody(l, isDark))),
    );
  }

  Widget _buildBody(AppLocalizations l, bool isDark) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_failed) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l.clubDiscussionLoadError),
            TextButton(onPressed: _load, child: Text(l.clubRetry)),
          ],
        ),
      );
    }
    final isMember = _group!.isGroupMember;
    return Column(
      children: [
        _buildBookHeader(isDark),
        Expanded(
          child: _messages.isEmpty ? _buildEmpty(l) : _buildList(l, isDark),
        ),
        if (isMember)
          _buildComposer(l, isDark)
        else
          Padding(
            padding: const EdgeInsets.all(AppSpace.l),
            child: Text(
              l.clubJoinToTalk,
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(
                  fontWeight: FontWeight.w600, color: _kSageGreen),
            ),
          ),
      ],
    );
  }

  Widget _buildBookHeader(bool isDark) {
    final book = _book!;
    return Material(
      color: isDark ? AppColors.surfaceDark : const Color(0xFFF0E8D8),
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => BookDetailPage(book: book)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: AppSpace.l, vertical: AppSpace.s),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: SizedBox(
                  width: 34,
                  height: 51,
                  child: CachedBookCover(
                    imageUrl: book.coverUrl,
                    title: book.title,
                    width: 34,
                    height: 51,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: AppSpace.m),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.dmSans(
                          fontSize: 15, fontWeight: FontWeight.w700),
                    ),
                    if ((book.author ?? '').isNotEmpty)
                      Text(
                        book.author!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.dmSans(
                            fontSize: 12, color: _faded(0.6)),
                      ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: _faded(0.4)),
            ],
          ),
        ),
      ),
    );
  }

  Color _faded(double alpha) =>
      Theme.of(context).colorScheme.onSurface.withValues(alpha: alpha);

  Widget _buildEmpty(AppLocalizations l) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpace.xl),
        child: Column(
          children: [
            Icon(Icons.forum_outlined,
                size: 48, color: _kSageGreen.withValues(alpha: 0.6)),
            const SizedBox(height: AppSpace.m),
            Text(
              l.clubNoMessagesTitle,
              textAlign: TextAlign.center,
              style:
                  GoogleFonts.dmSans(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSpace.xs),
            Text(
              l.clubNoMessagesHint,
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(fontSize: 14, color: _faded(0.6)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(AppLocalizations l, bool isDark) {
    final byId = {for (final m in _messages) m.id: m};
    return ListView.builder(
      reverse: true,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.symmetric(vertical: AppSpace.s),
      itemCount: _messages.length + (_hasOlder ? 1 : 0),
      itemBuilder: (context, i) {
        if (i == _messages.length) {
          return Center(
            child: TextButton(
              onPressed: _loadingOlder ? null : _loadOlder,
              child: Text(l.clubLoadOlder),
            ),
          );
        }
        final m = _messages[i];
        return _buildMessage(m, byId[m.parentId], l, isDark);
      },
    );
  }

  Widget _buildMessage(
      ClubMessage m, ClubMessage? parent, AppLocalizations l, bool isDark) {
    final isMine = m.authorId == _service.currentUserId;
    final masked = _isMasked(m);
    final name = m.authorName ?? '?';
    return InkWell(
      onTap: masked ? () => setState(() => _revealed.add(m.id)) : null,
      onLongPress: () => _showActions(m),
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpace.l, vertical: AppSpace.s),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedProfileAvatar(
              imageUrl: m.authorAvatar,
              userName: name,
              radius: 17,
              backgroundColor: AppColors.primary.withValues(alpha: 0.15),
              textColor: AppColors.primary,
            ),
            const SizedBox(width: AppSpace.s),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.dmSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: isMine ? _kSageGreen : null,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _timeAgo(m.createdAt, l),
                        style: GoogleFonts.dmSans(
                            fontSize: 12, color: _faded(0.5)),
                      ),
                      if (!m.isApproved) ...[
                        const SizedBox(width: 6),
                        Text(
                          m.isPending
                              ? l.commentPending
                              : l.clubMessageNotPublished,
                          style: GoogleFonts.dmSans(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.orange.shade700,
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (parent != null) _buildQuote(parent, l),
                  const SizedBox(height: 2),
                  if (masked)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppSpace.s),
                      decoration: BoxDecoration(
                        color: _kGold.withValues(alpha: isDark ? 0.2 : 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.visibility_off_outlined,
                              size: 18, color: _kGold),
                          const SizedBox(width: AppSpace.s),
                          Expanded(
                            child: Text(
                              l.clubSpoilerHidden(m.page ?? 0),
                              style: GoogleFonts.dmSans(fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                    )
                  else ...[
                    Text(m.content,
                        style: GoogleFonts.dmSans(fontSize: 15, height: 1.35)),
                    if (m.page != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          l.clubSpoilerUpTo(m.page!),
                          style: GoogleFonts.dmSans(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: _kGold),
                        ),
                      ),
                  ],
                  if (m.isApproved && !masked && _group!.isGroupMember)
                    InkWell(
                      onTap: () {
                        setState(() => _replyingTo = m);
                        _focusNode.requestFocus();
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          l.replyAction,
                          style: GoogleFonts.dmSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: _faded(0.55),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuote(ClubMessage parent, AppLocalizations l) {
    return Container(
      margin: const EdgeInsets.only(top: 4, bottom: 2),
      padding: const EdgeInsets.only(left: 8),
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(color: _kSageGreen.withValues(alpha: 0.5), width: 3),
        ),
      ),
      child: Text(
        '${parent.authorName ?? '?'} · '
        '${_isMasked(parent) ? l.clubSpoilerMaskedShort : parent.content}',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.dmSans(fontSize: 12, color: _faded(0.6)),
      ),
    );
  }

  Widget _buildComposer(AppLocalizations l, bool isDark) {
    final hasSpoiler = _spoilerPage != null;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 6, 8, 8),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: _faded(0.12))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!_group!.isPrivate && _messages.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 2, 4, 6),
              child: Text(
                l.clubPublicNotice,
                style: GoogleFonts.dmSans(fontSize: 12, color: _faded(0.6)),
              ),
            ),
          if (_replyingTo != null)
            Row(
              children: [
                const Icon(Icons.reply_rounded, size: 16, color: _kSageGreen),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l.replyingTo(_replyingTo!.authorName ?? '?'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.dmSans(
                        fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  tooltip: l.cancel,
                  icon: const Icon(Icons.close_rounded, size: 18),
                  onPressed: () => setState(() => _replyingTo = null),
                ),
              ],
            ),
          FilterChip(
            selected: hasSpoiler,
            showCheckmark: false,
            visualDensity: VisualDensity.compact,
            avatar: Icon(Icons.visibility_off_outlined,
                size: 16, color: hasSpoiler ? Colors.white : _kGold),
            label: Text(
              hasSpoiler
                  ? l.clubSpoilerUpTo(_spoilerPage!)
                  : l.clubSpoilerMark,
              style: GoogleFonts.dmSans(
                  fontSize: 12, color: hasSpoiler ? Colors.white : null),
            ),
            selectedColor: _kGold,
            backgroundColor: Colors.transparent,
            side: BorderSide(color: _kGold.withValues(alpha: 0.5)),
            shape: const StadiumBorder(),
            onSelected: (_) => _toggleSpoiler(),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  textCapitalization: TextCapitalization.sentences,
                  minLines: 1,
                  maxLines: 5,
                  maxLength: 1000,
                  buildCounter: (_,
                          {required currentLength,
                          required isFocused,
                          required maxLength}) =>
                      null,
                  decoration: InputDecoration(
                    hintText: l.clubMessageHint,
                    isDense: true,
                    filled: true,
                    fillColor: isDark ? AppColors.surfaceDark : Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                  ),
                ),
              ),
              IconButton(
                onPressed: _sending ? null : _send,
                icon: Icon(Icons.send_rounded,
                    color:
                        _kSageGreen.withValues(alpha: _sending ? 0.3 : 1)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SpoilerPageDialog extends StatefulWidget {
  final int? initialPage;
  const _SpoilerPageDialog({this.initialPage});

  @override
  State<_SpoilerPageDialog> createState() => _SpoilerPageDialogState();
}

class _SpoilerPageDialogState extends State<_SpoilerPageDialog> {
  late final _controller =
      TextEditingController(text: widget.initialPage?.toString() ?? '');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final page = int.tryParse(_controller.text);
    if (page != null && page >= 1 && page <= 20000) {
      Navigator.pop(context, page);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l.clubSpoilerPageTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l.clubSpoilerPageHelp),
          const SizedBox(height: AppSpace.m),
          TextField(
            controller: _controller,
            autofocus: true,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(5),
            ],
            decoration: InputDecoration(labelText: l.clubPageLabel),
            onSubmitted: (_) => _submit(),
          ),
        ],
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        TextButton(onPressed: _submit, child: const Text('OK')),
      ],
    );
  }
}
