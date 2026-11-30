// lib/pages/feed/widgets/friend_challenges_section.dart
//
// « Défi à deux » dans le feed : invitations reçues, invitations envoyées en
// attente, défis en cours (jours validés côte à côte) et résultat des défis
// terminés depuis moins de 3 jours.
// Se charge seul ; n'affiche rien s'il n'y a rien à montrer.

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../services/friend_challenge_service.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/cached_profile_avatar.dart';

class FriendChallengesSection extends StatefulWidget {
  const FriendChallengesSection({super.key});

  @override
  State<FriendChallengesSection> createState() =>
      _FriendChallengesSectionState();
}

class _FriendChallengesSectionState extends State<FriendChallengesSection> {
  final _service = FriendChallengeService();
  List<FriendChallenge> _challenges = [];
  final Set<String> _busy = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await _service.fetchMine();
    if (!mounted) return;
    setState(() => _challenges = items);
  }

  Future<void> _respond(FriendChallenge c, bool accept) async {
    if (_busy.contains(c.id)) return;
    setState(() => _busy.add(c.id));
    final ok = await _service.respond(c, accept: accept);
    if (!mounted) return;
    setState(() => _busy.remove(c.id));
    if (!ok) {
      _showError();
      return;
    }
    await _load();
  }

  Future<void> _end(FriendChallenge c) async {
    if (_busy.contains(c.id)) return;
    setState(() => _busy.add(c.id));
    final ok = await _service.end(c);
    if (!mounted) return;
    setState(() => _busy.remove(c.id));
    if (!ok) {
      _showError();
      return;
    }
    await _load();
  }

  void _showError() {
    final l = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l.challengeDuoActionError)));
  }

  @override
  Widget build(BuildContext context) {
    if (_challenges.isEmpty) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.l),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('🎯', style: TextStyle(fontSize: 16)),
              const SizedBox(width: AppSpace.s),
              Text(
                l.challengeDuoTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: AppSpace.s),
          for (final c in _challenges) ...[
            _FriendChallengeCard(
              challenge: c,
              busy: _busy.contains(c.id),
              onAccept: () => _respond(c, true),
              onDecline: () => _respond(c, false),
              onEnd: () => _end(c),
            ),
            const SizedBox(height: AppSpace.s),
          ],
        ],
      ),
    );
  }
}

class _FriendChallengeCard extends StatelessWidget {
  final FriendChallenge challenge;
  final bool busy;
  final VoidCallback onAccept;
  final VoidCallback onDecline;
  final VoidCallback onEnd;

  const _FriendChallengeCard({
    required this.challenge,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (challenge.isPendingForMe)
            ..._invitationBody(l, primaryText, secondary)
          else if (challenge.isPendingForPartner)
            ..._waitingBody(l, primaryText, secondary)
          else
            ..._progressBody(l, primaryText, secondary),
        ],
      ),
    );
  }

  List<Widget> _invitationBody(
      AppLocalizations l, Color primaryText, Color secondary) {
    final c = challenge;
    return [
      Row(
        children: [
          CachedProfileAvatar(
            imageUrl: c.partnerAvatar,
            userName: c.partnerName,
            radius: 11,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l.challengeDuoInvitedYou(c.partnerName, c.minutesPerDay, c.days),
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
            child: Text(l.challengeDuoAccept),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: busy ? null : onDecline,
            child: Text(
              l.challengeDuoDecline,
              style: TextStyle(fontSize: 13, color: secondary),
            ),
          ),
        ],
      ),
    ];
  }

  List<Widget> _waitingBody(
      AppLocalizations l, Color primaryText, Color secondary) {
    final c = challenge;
    return [
      Text(
        l.challengeDuoWaiting(c.partnerName),
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 1.3,
          color: primaryText,
        ),
      ),
      const SizedBox(height: 2),
      Text(
        l.challengeDuoRules(c.minutesPerDay, c.days),
        style: TextStyle(fontSize: 13, color: secondary),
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
          l.challengeDuoCancelInvite,
          style: TextStyle(fontSize: 13, color: secondary),
        ),
      ),
    ];
  }

  List<Widget> _progressBody(
      AppLocalizations l, Color primaryText, Color secondary) {
    final c = challenge;
    final String headline;
    if (c.isFinished) {
      headline = c.iSucceeded ? l.challengeDuoSuccess : l.challengeDuoFinished;
    } else {
      headline = l.challengeDuoDayOf(c.currentDay, c.days);
    }

    return [
      Row(
        children: [
          Expanded(
            child: Text(
              headline,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: primaryText,
              ),
            ),
          ),
          if (c.isActive)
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
                    child: Text(l.challengeDuoStop),
                  ),
                ],
              ),
            ),
        ],
      ),
      Text(
        l.challengeDuoRules(c.minutesPerDay, c.days),
        style: TextStyle(fontSize: 13, color: secondary),
      ),
      const SizedBox(height: 10),
      _DaysRow(
        label: l.challengeDuoYou,
        done: c.myDays ?? 0,
        total: c.days,
        primaryText: primaryText,
        secondary: secondary,
      ),
      const SizedBox(height: 8),
      _DaysRow(
        label: c.partnerName,
        done: c.partnerDays ?? 0,
        total: c.days,
        primaryText: primaryText,
        secondary: secondary,
      ),
      if (c.isActive) ...[
        const SizedBox(height: 10),
        Text(
          c.todayMinutesLeft == 0
              ? l.challengeDuoTodayDone
              : l.challengeDuoTodayLeft(c.todayMinutesLeft),
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: c.todayMinutesLeft == 0 ? AppColors.primary : secondary,
          ),
        ),
      ],
    ];
  }
}

class _DaysRow extends StatelessWidget {
  final String label;
  final int done;
  final int total;
  final Color primaryText;
  final Color secondary;

  const _DaysRow({
    required this.label,
    required this.done,
    required this.total,
    required this.primaryText,
    required this.secondary,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fraction = total <= 0 ? 0.0 : (done / total).clamp(0.0, 1.0);

    return Row(
      children: [
        SizedBox(
          width: 84,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: primaryText,
            ),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              value: fraction,
              minHeight: 8,
              backgroundColor: secondary.withValues(alpha: 0.2),
              valueColor: const AlwaysStoppedAnimation(AppColors.primary),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          l.challengeDuoDaysProgress(done, total),
          style: TextStyle(fontSize: 12, color: secondary),
        ),
      ],
    );
  }
}
