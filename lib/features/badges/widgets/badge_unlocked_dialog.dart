// lib/features/badges/widgets/badge_unlocked_dialog.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lexday/theme/app_theme.dart';
import 'package:lexday/features/badges/services/badges_service.dart';
import '../services/badge_share_service.dart';
import 'badge_unlock_card.dart';
import 'particle_painter.dart';

class BadgeUnlockedDialog extends StatefulWidget {
  final UserBadge badge;

  const BadgeUnlockedDialog({
    super.key,
    required this.badge,
  });

  @override
  State<BadgeUnlockedDialog> createState() => _BadgeUnlockedDialogState();
}

class _BadgeUnlockedDialogState extends State<BadgeUnlockedDialog>
    with SingleTickerProviderStateMixin {
  // Une seule horloge pilote toute la chorégraphie (cf. BadgeUnlockCard) :
  // médaillon qui jaillit (~0,15–1 s), rayons, explosion de particules,
  // reflet, puis textes et bouton en cascade. Durée totale ~3 s.
  late final AnimationController _reveal;
  late final Animation<double> _shareFade;
  late final List<ParticleData> _particles;
  bool _started = false;

  static const _gold = Color(0xFFD4B570);

  Color get _accent =>
      widget.badge.isSecret ? Colors.purple.shade200 : _gold;

  @override
  void initState() {
    super.initState();
    _reveal = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );
    _shareFade = CurvedAnimation(
      parent: _reveal,
      curve: const Interval(0.78, 1.0, curve: Curves.easeOutCubic),
    );
    _particles = generateParticles(
      primaryColor: _accent,
      secondaryColor: AppColors.sageGreen,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    // Accessibilité : « réduire les animations » → carte directement finie.
    if (MediaQuery.of(context).disableAnimations) {
      _reveal.value = 1.0;
      HapticFeedback.mediumImpact();
      return;
    }

    _reveal.forward();
    // Vibration forte au moment où le médaillon « atterrit ».
    Future.delayed(const Duration(milliseconds: 450), () {
      if (mounted) HapticFeedback.mediumImpact();
    });
  }

  @override
  void dispose() {
    _reveal.dispose();
    super.dispose();
  }

  /// Un tap saute directement à la fin de l'animation.
  void _skip() {
    if (_reveal.isCompleted) return;
    _reveal.value = 1.0;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
      backgroundColor: const Color(0xFF34493F),
      child: Stack(
        children: [
          // ── Card éditoriale animée (plein écran) ──
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _skip,
              child: BadgeUnlockCard(
                badge: widget.badge,
                date: DateTime.now(),
                reveal: _reveal,
                particles: _particles,
                rayColor: _accent,
              ),
            ),
          ),

          // ── Close button (toujours visible) ──
          Positioned(
            top: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: IconButton(
                  icon: Icon(
                    Icons.close,
                    color: const Color(0xFFD4B570).withValues(alpha: 0.85),
                    size: 24,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
          ),

          // ── Share button — apparaît en fin d'animation ──
          Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SafeArea(
                child: FadeTransition(
                  opacity: _shareFade,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(28, 0, 28, 24),
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        HapticFeedback.mediumImpact();
                        // Ne PAS pop avant : le context serait détruit et la
                        // sheet ne s'ouvrirait jamais (l'écran sous-jacent
                        // apparaîtrait à la place). On ouvre la sheet
                        // par-dessus le dialogue, puis on ferme le dialogue.
                        await showBadgeShareSheet(
                          context: context,
                          badge: widget.badge,
                        );
                        if (context.mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                      icon: const Icon(Icons.ios_share_rounded, size: 18),
                      label: const Text(
                        'Partager',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xFFD4B570).withValues(alpha: 0.95),
                        foregroundColor: const Color(0xFF34493F),
                        minimumSize: const Size.fromHeight(50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
