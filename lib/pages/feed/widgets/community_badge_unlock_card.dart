// pages/feed/widgets/community_badge_unlock_card.dart
// Card pour afficher un badge recemment debloque par un membre de la communaute

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../l10n/app_localizations.dart';
import '../../../providers/subscription_provider.dart';
import '../../../services/activity_reactions_controller.dart';
import '../../../services/reaction_service.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/cached_profile_avatar.dart';
import '../../../widgets/reaction_picker.dart';
import '../../../widgets/reactions_bar.dart';
import '../../../widgets/require_account_sheet.dart';
import 'badge_vignette.dart';
import 'package:lexday/features/badges/utils/badge_category_label.dart';
import 'package:lexday/features/badges/widgets/remote_badge_image.dart';

class CommunityBadgeUnlockCard extends StatefulWidget {
  final Map<String, dynamic> unlock;

  /// Tap sur l'auteur. Le reste de la carte ouvre la vignette du badge.
  final VoidCallback? onOpenProfile;

  /// `true` (défaut) : source `get_feed_bundle.badge_unlocks`, un inconnu au
  /// hasard — affiche le badge « Communauté ». `false` : le déblocage vient
  /// du fil d'amis normal (activité `badge_unlocked`, fix 2026-09-26) — le
  /// pill n'a pas lieu d'être, l'auteur EST déjà un ami.
  final bool isCommunity;

  const CommunityBadgeUnlockCard({
    super.key,
    required this.unlock,
    this.onOpenProfile,
    this.isCommunity = true,
  });

  /// Construit la carte depuis une activité de fil d'amis (`type:
  /// 'badge_unlocked'`, payload posé par le trigger serveur
  /// `log_badge_awarded` sur `user_badges`) plutôt que depuis l'entrée
  /// `unlock` de `get_feed_bundle.badge_unlocks`. Les deux sources portent
  /// les mêmes clés de badge (`badge_name`, `badge_icon`, `badge_color`,
  /// `badge_category`) mais l'identité de l'auteur et l'horodatage sont à
  /// des emplacements différents (`author_name`/`author_id`/`created_at`
  /// au lieu de `display_name`/`user_id`/`unlocked_at`).
  factory CommunityBadgeUnlockCard.fromActivity({
    Key? key,
    required Map<String, dynamic> activity,
    VoidCallback? onOpenProfile,
  }) {
    final payload = activity['payload'] as Map<String, dynamic>? ?? {};
    return CommunityBadgeUnlockCard(
      key: key,
      isCommunity: false,
      onOpenProfile: onOpenProfile,
      unlock: {
        ...payload,
        'display_name': activity['author_name'],
        'avatar_url': activity['author_avatar'],
        'unlocked_at': activity['created_at']?.toString(),
        'user_id': activity['author_id'],
        'activity_id': activity['activity_id'] ?? activity['id'],
      },
    );
  }

  @override
  State<CommunityBadgeUnlockCard> createState() =>
      _CommunityBadgeUnlockCardState();
}

class _CommunityBadgeUnlockCardState extends State<CommunityBadgeUnlockCard> {
  Map<String, dynamic> get unlock => widget.unlock;
  bool get isCommunity => widget.isCommunity;

  /// Null tant que le serveur ne renvoie pas `activity_id` : la carte
  /// s'affiche alors sans réactions.
  ///
  /// Volontairement jamais « disposé » : la vignette peut survivre à la carte
  /// (rafraîchissement du feed) et s'en sert encore.
  ActivityReactionsController? _reactions;

  int? get _activityId => (unlock['activity_id'] as num?)?.toInt();

  @override
  void initState() {
    super.initState();
    _initReactions();
  }

  @override
  void didUpdateWidget(CommunityBadgeUnlockCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Les cartes du feed n'ont pas de clé : quand une activité s'insère en
    // tête, cet état est réutilisé pour un autre badge.
    if (_activityId != _reactions?.activityId) _initReactions();
  }

  void _initReactions() {
    final id = _activityId;
    _reactions = id == null ? null : (ActivityReactionsController(id)..load());
  }

  void _openVignette() {
    showBadgeVignette(
      context,
      unlock: unlock,
      reactions: _reactions,
      timeAgo: _getTimeAgo(
        AppLocalizations.of(context),
        unlock['unlocked_at'] as String?,
      ),
      onOpenProfile: widget.onOpenProfile,
    );
  }

  Future<void> _openReactionPicker(
    ActivityReactionsController reactions,
  ) async {
    if (Supabase.instance.client.auth.currentUser == null) {
      await showRequireAccountSheet(context, source: 'badge_reaction_picker');
      return;
    }
    final emoji = await ReactionPicker.show(
      context: context,
      currentEmoji: reactions.userEmoji,
      isPremium: context.read<SubscriptionProvider>().isPremium,
    );
    if (emoji != null && mounted) {
      await toggleBadgeReaction(context, reactions, emoji);
    }
  }

  void _toggleFromBar(ActivityReactionsController reactions, String emoji) {
    // Même règle que les autres cartes : un emoji Premium posé par quelqu'un
    // d'autre ne s'ajoute pas d'un tap sans abonnement.
    if (ReactionService.isPremiumEmoji(emoji) &&
        !context.read<SubscriptionProvider>().isPremium) {
      return;
    }
    toggleBadgeReaction(context, reactions, emoji);
  }

  String _getTimeAgo(AppLocalizations l, String? unlockedAt) {
    if (unlockedAt == null) return l.timeAgoRecently;
    try {
      final DateTime time = DateTime.parse(unlockedAt);
      final Duration difference = DateTime.now().difference(time);
      final String text;
      if (difference.inSeconds < 60) {
        text = l.justNow;
      } else if (difference.inMinutes < 60) {
        text = l.timeAgoMinutes(difference.inMinutes);
      } else if (difference.inHours < 24) {
        text = l.timeAgoHours(difference.inHours);
      } else {
        text = l.timeAgoDays(difference.inDays);
      }
      return text.isEmpty ? text : text[0].toUpperCase() + text.substring(1);
    } catch (e) {
      return l.timeAgoRecently;
    }
  }

  Color _parseBadgeColor(String? hexColor) {
    if (hexColor == null || hexColor.isEmpty) return AppColors.primary;
    try {
      final hex = hexColor.replaceFirst('#', '');
      return Color(int.parse('FF$hex', radix: 16));
    } catch (_) {
      return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayName = unlock['display_name'] as String? ?? 'Un lecteur';
    final avatarUrl = unlock['avatar_url'] as String?;
    final badgeName = unlock['badge_name'] as String? ?? '';
    final badgeIcon = unlock['badge_icon'] as String? ?? '🏅';
    final badgeColor = _parseBadgeColor(unlock['badge_color'] as String?);
    final unlockedAt = unlock['unlocked_at'] as String?;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final reactions = _reactions;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: isDark ? 0 : 1,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: _openVignette,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Avatar + Nom + Temps + Badge communaute
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: widget.onOpenProfile,
                child: Row(
                  children: [
                    CachedProfileAvatar(
                      imageUrl: avatarUrl,
                      userName: displayName,
                      radius: 18,
                      backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                      textColor: AppColors.primary.withValues(alpha: 0.9),
                      fontSize: 14,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            displayName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            _getTimeAgo(
                              AppLocalizations.of(context),
                              unlockedAt,
                            ),
                            style: TextStyle(
                              fontSize: 11,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(alpha: 0.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Badge communaute — absent pour une activité d'amis :
                    // l'auteur est déjà un ami, "Communauté" serait trompeur.
                    if (isCommunity)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.primary.withValues(alpha: 0.2)
                              : AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.public,
                              size: 12,
                              color: AppColors.primary.withValues(alpha: 0.8),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Communauté',
                              style: TextStyle(
                                fontSize: 10,
                                color: AppColors.primary.withValues(alpha: 0.8),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Description
              Text(
                AppLocalizations.of(context).badgeUnlockedByFriend,
                style: TextStyle(
                  fontSize: 13,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),

              // Detail du badge
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: isDark ? 0.15 : 0.08),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: badgeColor.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    // Visuel du badge (sticker) ; emoji si l'id est absent
                    // (anciennes activités) ou le visuel manquant.
                    RemoteBadgeImage(
                      badgeId: unlock['badge_id'] as String? ?? '',
                      fallbackEmoji: badgeIcon,
                      fallbackColorHex: unlock['badge_color'] as String?,
                      size: 48,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            badgeName,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: isDark
                                  ? badgeColor.withValues(alpha: 0.9)
                                  : badgeColor,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: badgeColor.withValues(
                                alpha: isDark ? 0.2 : 0.12,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              badgeCategoryLabel(
                                    AppLocalizations.of(context),
                                    unlock['badge_category'] as String?,
                                  ) ??
                                  'Badge',
                              style: TextStyle(
                                fontSize: 10,
                                color: badgeColor.withValues(
                                  alpha: isDark ? 0.8 : 0.9,
                                ),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              if (reactions != null) ...[
                const SizedBox(height: 8),
                ListenableBuilder(
                  listenable: reactions,
                  builder: (context, _) => ReactionsBar(
                    reactionCounts: reactions.counts,
                    userEmoji: reactions.userEmoji,
                    onOpenPicker: () => _openReactionPicker(reactions),
                    onToggleReaction: (emoji) =>
                        _toggleFromBar(reactions, emoji),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
