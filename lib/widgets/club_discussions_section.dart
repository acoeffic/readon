import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../l10n/app_localizations.dart';
import '../pages/groups/club_discussion_page.dart';
import '../services/club_discussions_service.dart';
import '../theme/app_theme.dart';
import 'book_search_sheet.dart';
import 'cached_book_cover.dart';

const _kCard = Color(0xFFF0E8D8);
const _kSageGreen = Color(0xFF6B988D);

/// « Lecture du moment » et discussions d'un club, sur sa page.
class ClubDiscussionsSection extends StatefulWidget {
  final String groupId;
  final bool isAdmin;
  final bool isMember;
  final ClubDiscussionsService? service;

  const ClubDiscussionsSection({
    super.key,
    required this.groupId,
    required this.isAdmin,
    required this.isMember,
    this.service,
  });

  @override
  State<ClubDiscussionsSection> createState() => _ClubDiscussionsSectionState();
}

class _ClubDiscussionsSectionState extends State<ClubDiscussionsSection> {
  late final ClubDiscussionsService _service =
      widget.service ?? ClubDiscussionsService();
  List<ClubDiscussion> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    // Invité sans compte : les discussions demandent d'être connecté.
    if (_service.currentUserId == null) {
      setState(() => _loading = false);
      return;
    }
    try {
      final items = await _service.getDiscussions(widget.groupId);
      if (!mounted) return;
      setState(() {
        _items = items;
        _loading = false;
      });
    } catch (e) {
      debugPrint('ClubDiscussionsSection._load: $e');
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _open(int bookId) async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) =>
          ClubDiscussionPage(groupId: widget.groupId, bookId: bookId),
    ));
    if (mounted) _load();
  }

  Future<int?> _pickBook(String title,
      {Future<void> Function(int bookId)? onPicked}) async {
    int? picked;
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BookSearchSheet(
        title: title,
        onPicked: (bookId) async {
          await onPicked?.call(bookId);
          picked = bookId;
        },
      ),
    );
    return ok == true ? picked : null;
  }

  Future<void> _chooseCurrent() async {
    final id = await _pickBook(
      AppLocalizations.of(context).setCurrentReading,
      onPicked: (bookId) => _service.setCurrentBook(widget.groupId, bookId),
    );
    if (id != null && mounted) _load();
  }

  Future<void> _removeCurrent() async {
    try {
      await _service.setCurrentBook(widget.groupId, null);
      if (mounted) _load();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(AppLocalizations.of(context).actionImpossible)));
    }
  }

  Future<void> _newDiscussion() async {
    final id = await _pickBook(AppLocalizations.of(context).clubNewDiscussion);
    if (id != null && mounted) _open(id);
  }

  Color _on(double alpha) =>
      Theme.of(context).colorScheme.onSurface.withValues(alpha: alpha);

  BoxDecoration get _cardDecoration => BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.surfaceDark
            : _kCard,
        borderRadius: BorderRadius.circular(14),
      );

  Widget _title(String text) => Text(
        text,
        style: GoogleFonts.cormorantGaramond(
            fontSize: 22, fontWeight: FontWeight.w700),
      );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final current = _items.where((d) => d.isCurrent).firstOrNull;
    final others = _items.where((d) => !d.isCurrent).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: _title(l.currentReading)),
            if (widget.isAdmin && current != null)
              PopupMenuButton<bool>(
                icon: Icon(Icons.more_horiz, color: _on(0.5)),
                onSelected: (change) =>
                    change ? _chooseCurrent() : _removeCurrent(),
                itemBuilder: (_) => [
                  PopupMenuItem(
                      value: true, child: Text(l.clubChangeCurrentBook)),
                  PopupMenuItem(
                      value: false, child: Text(l.clubRemoveCurrentBook)),
                ],
              ),
          ],
        ),
        const SizedBox(height: AppSpace.m),
        if (_loading)
          const Center(child: CircularProgressIndicator())
        else if (current != null)
          _buildCurrent(current, l)
        else
          _buildNoCurrent(l),
        if (!_loading && (others.isNotEmpty || widget.isMember)) ...[
          const SizedBox(height: AppSpace.xl),
          Row(
            children: [
              Expanded(child: _title(l.clubDiscussions)),
              if (widget.isMember)
                IconButton(
                  tooltip: l.clubNewDiscussion,
                  onPressed: _newDiscussion,
                  icon: const Icon(Icons.add_comment_outlined,
                      color: _kSageGreen),
                ),
            ],
          ),
          const SizedBox(height: AppSpace.s),
          if (others.isEmpty)
            InkWell(
              onTap: _newDiscussion,
              borderRadius: BorderRadius.circular(14),
              child: Ink(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpace.l),
                decoration: _cardDecoration,
                child: Text(
                  l.clubDiscussionsEmpty,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.dmSans(fontSize: 14, color: _on(0.6)),
                ),
              ),
            )
          else
            ...others.map((d) => _buildOther(d, l)),
        ],
      ],
    );
  }

  Widget _buildNoCurrent(AppLocalizations l) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpace.l),
      decoration: _cardDecoration,
      child: Column(
        children: [
          Icon(Icons.menu_book_outlined, size: 36, color: _on(0.25)),
          const SizedBox(height: AppSpace.s),
          Text(l.noCurrentReading,
              style: GoogleFonts.dmSans(fontSize: 14, color: _on(0.5))),
          if (widget.isAdmin)
            TextButton(
              onPressed: _chooseCurrent,
              child: Text(l.clubChooseCurrentBook,
                  style: GoogleFonts.dmSans(
                      fontWeight: FontWeight.w600, color: _kSageGreen)),
            ),
        ],
      ),
    );
  }

  Widget _cover(ClubDiscussion d, double width) => ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: SizedBox(
          width: width,
          height: width * 1.5,
          child: CachedBookCover(
            imageUrl: d.coverUrl,
            title: d.title,
            // Trop petit pour l'auteur sur une vignette de liste.
            author: width < 60 ? null : d.author,
            width: width,
            height: width * 1.5,
            fit: BoxFit.cover,
          ),
        ),
      );

  Widget _buildCurrent(ClubDiscussion d, AppLocalizations l) {
    return InkWell(
      onTap: () => _open(d.bookId),
      borderRadius: BorderRadius.circular(14),
      child: Ink(
        padding: const EdgeInsets.all(AppSpace.m),
        decoration: _cardDecoration,
        child: Row(
          children: [
            _cover(d, 72),
            const SizedBox(width: AppSpace.m),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    d.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.dmSans(
                        fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  if ((d.author ?? '').isNotEmpty)
                    Text(
                      d.author!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          GoogleFonts.dmSans(fontSize: 13, color: _on(0.6)),
                    ),
                  const SizedBox(height: AppSpace.s),
                  Wrap(
                    spacing: AppSpace.s,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: _kSageGreen,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          l.clubDiscussBook,
                          style: GoogleFonts.dmSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Text(
                        l.clubMessageCount(d.messageCount),
                        style:
                            GoogleFonts.dmSans(fontSize: 12, color: _on(0.5)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOther(ClubDiscussion d, AppLocalizations l) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.s),
      child: InkWell(
        onTap: () => _open(d.bookId),
        borderRadius: BorderRadius.circular(14),
        child: Ink(
          padding: const EdgeInsets.all(AppSpace.s),
          decoration: _cardDecoration,
          child: Row(
            children: [
              _cover(d, 34),
              const SizedBox(width: AppSpace.m),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      d.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.dmSans(
                          fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      l.clubMessageCount(d.messageCount),
                      style:
                          GoogleFonts.dmSans(fontSize: 12, color: _on(0.5)),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: _on(0.3)),
            ],
          ),
        ),
      ),
    );
  }
}
