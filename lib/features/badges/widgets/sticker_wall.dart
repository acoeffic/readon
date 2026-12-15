// lib/features/badges/widgets/sticker_wall.dart
//
// « Mur de stickers » : les badges débloqués sont collés (légère rotation +
// ombre), les badges verrouillés sont des emplacements vides en pointillés.
//
// Aucun HapticFeedback ici : la micro-vibration au tap est globale
// (TapHaptics, cf. CLAUDE.md).

import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Planche d'album sur laquelle les stickers sont collés (grille 3 colonnes).
class StickerBoard extends StatelessWidget {
  final List<Widget> children;

  const StickerBoard({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final paper = isDark ? const Color(0xFF2A2420) : const Color(0xFFF1E2C9);
    final edge = isDark ? const Color(0xFF3A322B) : const Color(0xFFE3CFAE);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: paper,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: edge, width: 2),
      ),
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        children: children,
      ),
    );
  }
}

/// Un emplacement de la planche : sticker collé ou emplacement vide.
class StickerSlot extends StatelessWidget {
  final String badgeId;
  final bool isUnlocked;

  /// Badge secret non débloqué : on n'affiche rien du visuel.
  final bool isHidden;

  /// Badge Premium que l'utilisateur ne peut pas encore débloquer.
  final bool isPremiumLocked;

  /// Visuel du badge (typiquement un `RemoteBadgeImage`).
  final Widget image;
  final VoidCallback onTap;

  const StickerSlot({
    super.key,
    required this.badgeId,
    required this.isUnlocked,
    required this.isHidden,
    required this.isPremiumLocked,
    required this.image,
    required this.onTap,
  });

  /// Angle stable (±7°) dérivé de l'id : le sticker ne « bouge » pas
  /// d'un rebuild à l'autre.
  double get _angle {
    final h = badgeId.codeUnits.fold<int>(0, (a, c) => (a * 31 + c) & 0x7fffffff);
    return ((h % 11) - 5) * 0.025;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: isUnlocked ? _buildSticker() : _buildEmptySlot(context),
          ),
          if (isPremiumLocked)
            const Positioned(
              right: 0,
              top: 0,
              child: Text('👑', style: TextStyle(fontSize: 18)),
            ),
        ],
      ),
    );
  }

  Widget _buildSticker() {
    return Transform.rotate(
      angle: _angle,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.28),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: FittedBox(fit: BoxFit.contain, child: image),
      ),
    );
  }

  Widget _buildEmptySlot(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final dash = onSurface.withValues(alpha: 0.28);

    return Padding(
      padding: const EdgeInsets.all(6),
      child: CustomPaint(
        painter: _DashedCirclePainter(color: dash),
        child: Center(
          child: isHidden
              ? Text(
                  '?',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: onSurface.withValues(alpha: 0.35),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.all(4),
                  child: Opacity(
                    opacity: 0.4,
                    child: ClipOval(
                      child: FittedBox(fit: BoxFit.contain, child: image),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

class _DashedCirclePainter extends CustomPainter {
  final Color color;

  _DashedCirclePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 2.5;
    final radius = (size.shortestSide - strokeWidth) / 2;
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    const dashCount = 28;
    const sweep = 2 * math.pi / dashCount;
    for (var i = 0; i < dashCount; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        i * sweep,
        sweep * 0.55,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DashedCirclePainter old) => old.color != color;
}
