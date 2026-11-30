// lib/pages/feed/widgets/buddy_reads_section.dart
//
// « Lire ensemble » dans le feed : invitations reçues, invitations envoyées
// en attente et lectures communes actives (progression côte à côte).
// Se charge seul ; n'affiche rien s'il n'y a rien à montrer.

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../services/buddy_read_service.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/cached_book_cover.dart';
import '../../../widgets/cached_profile_avatar.dart';

class BuddyReadsSection extends StatefulWidget {
  const BuddyReadsSection({super.key});

  @override
  State<BuddyReadsSection> createState() => _BuddyReadsSectionState();
}

class _BuddyReadsSectionState extends State<BuddyReadsSection> {
  final _service = BuddyReadService();
  List<BuddyRead> _reads = [];
  final Set<String> _busy = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final reads = await _service.fetchMine();
    if (!mounted) return;
    setState(() => _reads = reads);
  }

  Future<void> _respond(BuddyRead read, bool accept) async {
    if (_busy.contains(read.id)) return;
    setState(() => _busy.add(read.id));
    final ok = await _service.respond(read, accept: accept);
    if (!mounted) return;
    setState(() => _busy.remove(read.id));
    if (!ok) {
      _showError();
      return;
    }
    await _load();
  }

  Future<void> _end(BuddyRead read) async {
    if (_busy.contains(read.id)) return;
    setState(() => _busy.add(read.id));
    final ok = await _service.end(read);
    if (!mounted) return;
    setState(() => _busy.remove(read.id));
    if (!ok) {
      _showError();
      return;
    }
    await _load();
  }

  void _showError() {
    final l = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l.buddyReadActionError)));
  }

  @override
  Widget build(BuildContext context) {
    if (_reads.isEmpty) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.l),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('🤝', style: TextStyle(fontSize: 16)),
              const SizedBox(width: AppSpace.s),
              Text(
                l.buddyReadTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: AppSpace.s),
          for (final read in _reads) ...[
            _BuddyReadCard(
              read: read,
              busy: _busy.contains(read.id),
              onAccept: () => _respond(read, true),
              onDecline: () => _respond(read, false),
              onEnd: () => _end(read),
            ),
            const SizedBox(height: AppSpace.s),
          ],
        ],
      ),
    );
  }
}

class _BuddyReadCard extends StatelessWidget {
  final BuddyRead read;
  final bool busy;
  final VoidCallback onAccept;
  final VoidCallback onDecline;
  final VoidCallback onEnd;

  const _BuddyReadCard({
    required this.read,
    required this.busy,
    required this.onAccept,
    required this.onDecline,
    required this.onEnd,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryText = isDark ? Colors.white : Colors.black87;
    final secondary = isDark ? Colors.white70 : Colors.black54;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.primary.withValues(alpha: 0.12)
            : AppColors.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CachedBookCover(
            imageUrl: read.coverUrl,
            title: read.title,
            author: read.author,
            width: 54,
            height: 80,
            borderRadius: BorderRadius.circular(6),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (read.isPendingForMe)
                  ..._invitationBody(l, primaryText, secondary)
                else if (read.isPendingForPartner)
                  ..._waitingBody(l, primaryText, secondary)
                else
                  ..._activeBody(l, primaryText, secondary),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _invitationBody(
      AppLocalizations l, Color primaryText, Color secondary) {
    return [
      Row(
        children: [
          CachedProfileAvatar(
            imageUrl: read.partnerAvatar,
            userName: read.partnerName,
            radius: 11,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l.buddyReadInvitedYou(read.partnerName, read.title),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                height: 1.3,
                color: primaryText,
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: 10),
      Row(
        children: [
          FilledButton(
            onPressed: busy ? null : onAccept,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              visualDensity: VisualDensity.compact,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
            ),
            child: Text(l.buddyReadAccept),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: busy ? null : onDecline,
            child: Text(
              l.buddyReadDecline,
              style: TextStyle(fontSize: 13, color: secondary),
            ),
          ),
        ],
      ),
    ];
  }

  List<Widget> _waitingBody(
      AppLocalizations l, Color primaryText, Color secondary) {
    return [
      Text(
        l.buddyReadWaiting(read.partnerName, read.title),
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 1.3,
          color: primaryText,
        ),
      ),
      const SizedBox(height: 6),
      TextButton(
        onPressed: busy ? null : onEnd,
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: const Size(0, 32),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Text(
          l.buddyReadCancelInvite,
          style: TextStyle(fontSize: 13, color: secondary),
        ),
      ),
    ];
  }

  List<Widget> _activeBody(
      AppLocalizations l, Color primaryText, Color secondary) {
    return [
      Row(
        children: [
          Expanded(
            child: Text(
              read.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: primaryText,
              ),
            ),
          ),
          SizedBox(
            width: 32,
            height: 24,
            child: PopupMenuButton<String>(
              padding: EdgeInsets.zero,
              icon: Icon(Icons.more_horiz, size: 20, color: secondary),
              enabled: !busy,
              onSelected: (_) => onEnd(),
              itemBuilder: (_) => [
                PopupMenuItem<String>(
                  value: 'end',
                  child: Text(l.buddyReadStop),
                ),
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      _ProgressRow(
        label: l.buddyReadYou,
        page: read.myPage,
        pageCount: read.pageCount,
        minutes: read.myMinutes7d,
        primaryText: primaryText,
        secondary: secondary,
      ),
      const SizedBox(height: 8),
      _ProgressRow(
        label: read.partnerName,
        page: read.partnerPage,
        pageCount: read.pageCount,
        minutes: read.partnerMinutes7d,
        primaryText: primaryText,
        secondary: secondary,
      ),
    ];
  }
}

class _ProgressRow extends StatelessWidget {
  final String label;
  final int? page;
  final int? pageCount;
  final int? minutes;
  final Color primaryText;
  final Color secondary;

  const _ProgressRow({
    required this.label,
    required this.page,
    required this.pageCount,
    required this.minutes,
    required this.primaryText,
    required this.secondary,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final total = pageCount ?? 0;
    final current = page ?? 0;
    final hasProgress = current > 0;
    final fraction =
        (hasProgress && total > 0) ? (current / total).clamp(0.0, 1.0) : 0.0;

    String detail;
    if (!hasProgress) {
      detail = l.buddyReadNotStarted;
    } else if (total > 0) {
      detail = l.buddyReadPageProgress(current, total);
    } else {
      detail = l.buddyReadPageOnly(current);
    }
    final mins = minutes ?? 0;
    if (mins > 0) {
      detail = '$detail · ${l.buddyReadMinutesWeek(mins)}';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: primaryText,
          ),
        ),
        const SizedBox(height: 3),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: fraction.toDouble(),
            minHeight: 6,
            backgroundColor: AppColors.primary.withValues(alpha: 0.15),
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
        ),
        const SizedBox(height: 3),
        Text(
          detail,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 11, color: secondary),
        ),
      ],
    );
  }
}
