// lib/pages/feed/widgets/badge_vignette.dart
//
// Vignette ouverte au tap sur un badge du feed (ou sur une notification de
// réaction à un badge) : le badge en grand, sa description, et les réactions.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:lexday/features/badges/services/badges_service.dart';
import 'package:lexday/features/badges/utils/badge_category_label.dart';
import 'package:lexday/features/badges/widgets/remote_badge_image.dart';
import '../../../l10n/app_localizations.dart';
import '../../../providers/subscription_provider.dart';
import '../../../services/activity_reactions_controller.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/reaction_picker.dart';
import '../../../widgets/require_account_sheet.dart';

/// [unlock] porte les clés `badge_*` communes au feed et aux notifications.
/// [reactions] est null quand l'activité est inconnue : la vignette s'affiche
/// alors sans réactions. [isOwn] : on montre les réactions reçues, sans
/// proposer de réagir à son propre badge.
Future<void> showBadgeVignette(
  BuildContext context, {
  required Map<String, dynamic> unlock,
  ActivityReactionsController? reactions,
  String? timeAgo,
  VoidCallback? onOpenProfile,
  bool isOwn = false,
}) {
  return showDialog<void>(
    context: context,
    builder: (_) => BadgeVignette(
      unlock: unlock,
      reactions: reactions,
      timeAgo: timeAgo,
      onOpenProfile: onOpenProfile,
      isOwn: isOwn,
    ),
  );
}

/// Pose [emoji] en respectant les règles communes (compte requis, message en
/// cas d'échec). Partagé par la carte du feed et la vignette.
Future<void> toggleBadgeReaction(
  BuildContext context,
  ActivityReactionsController reactions,
  String emoji,
) async {
  if (Supabase.instance.client.auth.currentUser == null) {
    await showRequireAccountSheet(context, source: 'badge_reaction_toggle');
    return;
  }
  final ok = await reactions.toggle(emoji);
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).actionImpossible)),
    );
  }
}

class BadgeVignette extends StatefulWidget {
  final Map<String, dynamic> unlock;
  final ActivityReactionsController? reactions;
  final String? timeAgo;
  final VoidCallback? onOpenProfile;
  final bool isOwn;

  /// Remplaçable dans les tests.
  final Future<String?> Function(String? id, String name)? loadDescription;

  const BadgeVignette({
    super.key,
    required this.unlock,
    this.reactions,
    this.timeAgo,
    this.onOpenProfile,
    this.isOwn = false,
    this.loadDescription,
  });

  @override
  State<BadgeVignette> createState() => _BadgeVignetteState();
}

class _BadgeVignetteState extends State<BadgeVignette> {
  late final Future<String?> _description;

  String get _name => widget.unlock['badge_name'] as String? ?? '';

  @override
  void initState() {
    super.initState();
    final load = widget.loadDescription ?? BadgesService().getBadgeDescription;
    _description = load(widget.unlock['badge_id'] as String?, _name);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final muted = onSurface.withValues(alpha: 0.65);
    final unlock = widget.unlock;
    final category = badgeCategoryLabel(
      l10n,
      unlock['badge_category'] as String?,
    );
    final author = unlock['display_name'] as String?;
    final reactions = widget.reactions;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 32, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RemoteBadgeImage(
                    badgeId: unlock['badge_id'] as String? ?? '',
                    fallbackEmoji: unlock['badge_icon'] as String?,
                    fallbackColorHex: unlock['badge_color'] as String?,
                    size: 160,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (category != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      category,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: muted),
                    ),
                  ],
                  const SizedBox(height: AppSpace.m),
                  FutureBuilder<String?>(
                    future: _description,
                    builder: (context, snapshot) {
                      final String text;
                      if (snapshot.hasError) {
                        text = l10n.badgeDescriptionError;
                      } else {
                        // Une ligne vide pendant le chargement évite que la
                        // vignette saute à l'arrivée du texte.
                        text = snapshot.data ?? '';
                      }
                      return Text(
                        text,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.35,
                          color: snapshot.hasError ? muted : onSurface,
                        ),
                      );
                    },
                  ),
                  if (author != null) ...[
                    const SizedBox(height: AppSpace.m),
                    _buildAuthor(l10n, author, muted),
                  ],
                  if (reactions != null)
                    ListenableBuilder(
                      listenable: reactions,
                      builder: (context, _) =>
                          _buildReactions(context, l10n, reactions, muted),
                    ),
                ],
              ),
            ),
            Positioned(
              top: 4,
              right: 4,
              child: IconButton(
                icon: Icon(Icons.close, color: muted),
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAuthor(AppLocalizations l10n, String author, Color muted) {
    final timeAgo = widget.timeAgo;
    final label = l10n.badgeUnlockedBy(author);
    final text = Text(
      timeAgo == null ? label : '$label · ${timeAgo.toLowerCase()}',
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 13, color: muted),
    );
    final onOpenProfile = widget.onOpenProfile;
    if (onOpenProfile == null) return text;
    return TextButton(
      onPressed: () {
        Navigator.of(context).pop();
        onOpenProfile();
      },
      child: text,
    );
  }

  Widget _buildReactions(
    BuildContext context,
    AppLocalizations l10n,
    ActivityReactionsController reactions,
    Color muted,
  ) {
    if (widget.isOwn) {
      if (reactions.counts.isEmpty) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(top: AppSpace.l),
        child: Wrap(
          spacing: 16,
          children: [
            for (final e in reactions.counts.entries)
              Text('${e.key} ${e.value}', style: const TextStyle(fontSize: 18)),
          ],
        ),
      );
    }
    return Column(
      children: [
        const Divider(height: 32),
        Text(
          l10n.badgeReactPrompt,
          style: TextStyle(fontSize: 13, color: muted),
        ),
        const SizedBox(height: AppSpace.s),
        ReactionEmojiRow(
          currentEmoji: reactions.userEmoji,
          isPremium: context.watch<SubscriptionProvider>().isPremium,
          counts: reactions.counts,
          onSelected: (emoji) => toggleBadgeReaction(context, reactions, emoji),
          onLocked: () => ReactionEmojiRow.presentPaywall(context),
        ),
      ],
    );
  }
}
