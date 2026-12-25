import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/book.dart';
import '../models/feature_flags.dart';
import '../models/paywall_result.dart';
import '../pages/reading/story_recall_page.dart';
import '../providers/subscription_provider.dart';
import '../services/ai_service.dart';
import '../services/analytics_service.dart';
import '../services/native_paywall_service.dart';
import '../theme/app_theme.dart';

/// À partir de quand une reprise mérite qu'on propose un rappel.
const kStoryRecallBreak = Duration(days: 7);

bool isBackAfterBreak(DateTime? lastReadAt, DateTime now) =>
    lastReadAt != null && now.difference(lastReadAt) >= kStoryRecallBreak;

/// Porte d'entrée de « Où j'en étais ? ». Invisible tant que le nombre de
/// rappels offerts restants n'est pas connu (hors ligne, serveur indisponible).
class StoryRecallCard extends StatefulWidget {
  final Book book;
  final int currentPage;

  /// D'où la carte est affichée, pour les statistiques.
  final String source;

  const StoryRecallCard({
    super.key,
    required this.book,
    required this.currentPage,
    required this.source,
  });

  @override
  State<StoryRecallCard> createState() => _StoryRecallCardState();
}

class _StoryRecallCardState extends State<StoryRecallCard> {
  final AiService _ai = AiService();

  /// Rappels offerts restants ; `null` tant qu'on ne sait pas.
  int? _freeLeft;

  @override
  void initState() {
    super.initState();
    _load(track: true);
  }

  Future<void> _load({bool track = false}) async {
    try {
      final used = await _ai.countStoryRecalls();
      if (!mounted) return;
      final left = (FeatureFlags.maxFreeStoryRecalls - used)
          .clamp(0, FeatureFlags.maxFreeStoryRecalls);
      setState(() => _freeLeft = left);
      if (track) {
        final isPremium = context.read<SubscriptionProvider>().isPremium;
        unawaited(AnalyticsService().track(
          AnalyticsEvent.storyRecallOfferShown,
          properties: {
            'source': widget.source,
            'locked': left == 0 && !isPremium,
            'is_premium': isPremium,
          },
        ));
      }
    } catch (e) {
      debugPrint('Erreur StoryRecallCard: $e');
    }
  }

  Future<void> _open({required bool locked}) async {
    if (locked) {
      final result = await NativePaywallService.present(
        context,
        trigger: 'story_recall',
        highlightedFeature: Feature.storyRecall,
      );
      if (!mounted ||
          (result.outcome != PaywallOutcome.purchased &&
              result.outcome != PaywallOutcome.restored)) {
        return;
      }
    }
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => StoryRecallPage(
          book: widget.book,
          currentPage: widget.currentPage,
        ),
      ),
    );
    if (mounted) await _load();
  }

  @override
  Widget build(BuildContext context) {
    final freeLeft = _freeLeft;
    if (freeLeft == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final isPremium = context.watch<SubscriptionProvider>().isPremium;
    final locked = freeLeft == 0 && !isPremium;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.l),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.storyRecallCardTitle,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.textPrimaryDark : Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.storyRecallCardBody,
            style: TextStyle(
              fontSize: 14,
              height: 1.4,
              color:
                  isDark ? AppColors.textSecondaryDark : AppColors.textSecondary,
            ),
          ),
          if (!isPremium && freeLeft > 0) ...[
            const SizedBox(height: 8),
            Text(
              l10n.storyRecallFreeLeft(freeLeft),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.sageGreen,
              ),
            ),
          ],
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => _open(locked: locked),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            icon: Icon(
              locked ? Icons.lock_outline : Icons.auto_awesome,
              size: 18,
            ),
            label: Text(l10n.storyRecallStart),
          ),
        ],
      ),
    );
  }
}
