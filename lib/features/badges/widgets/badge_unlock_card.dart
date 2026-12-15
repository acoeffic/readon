// lib/features/badges/widgets/badge_unlock_card.dart
//
// Editorial unlock card — fond sage, médaillon parchemin avec l'artwork du
// badge, typo serif Cormorant + accent or. Utilisable :
//   1. Affichée plein-écran dans BadgeUnlockedDialog (après le confetti d'intro)
//   2. Rendue off-screen et capturée pour le partage (à venir)

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lexday/features/badges/services/badges_service.dart';
import '../../../l10n/app_localizations.dart';
import 'particle_painter.dart';
import 'remote_badge_image.dart';
import 'package:lexday/utils/device_l10n.dart';

class BadgeUnlockCard extends StatelessWidget {
  final UserBadge badge;
  final DateTime date;

  /// Animation de révélation (0 → 1). `null` = carte statique (partage,
  /// capture). Quand elle est fournie, le médaillon jaillit puis les textes
  /// apparaissent l'un après l'autre.
  final Animation<double>? reveal;

  /// Particules de l'explosion (générées une fois par le parent).
  final List<ParticleData>? particles;

  /// Couleur des rayons de lumière derrière le médaillon.
  final Color rayColor;

  const BadgeUnlockCard({
    super.key,
    required this.badge,
    required this.date,
    this.reveal,
    this.particles,
    this.rayColor = _gold,
  });

  // ── Palette éditoriale ──
  static const _bgSage = Color(0xFF3F5A4D);
  static const _bgSageDark = Color(0xFF34493F);
  static const _gold = Color(0xFFD4B570);
  static const _goldSoft = Color(0xFFC6A85A);
  static const _parchment = Color(0xFFF5EFD9);
  static const _parchmentDark = Color(0xFFE8DEC0);

  static const _frenchMonths = [
    '', 'janvier', 'février', 'mars', 'avril', 'mai', 'juin',
    'juillet', 'août', 'septembre', 'octobre', 'novembre', 'décembre',
  ];

  String get _formattedDate => '${date.day} ${_frenchMonths[date.month]} ${date.year}';

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_bgSage, _bgSageDark],
        ),
      ),
      child: Stack(
        children: [
          // ── Cadre or fin ──
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: _gold.withValues(alpha: 0.45),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),
          ),

          // ── Feuilles décoratives bas-gauche / bas-droite ──
          Positioned(
            left: -10,
            bottom: -10,
            child: Opacity(
              opacity: 0.12,
              child: Text(
                '\u{1F33F}',
                style: TextStyle(fontSize: 110, color: _gold),
              ),
            ),
          ),
          Positioned(
            right: -10,
            bottom: -10,
            child: Opacity(
              opacity: 0.12,
              child: Text(
                '\u{1F33F}',
                style: TextStyle(fontSize: 110, color: _gold),
              ),
            ),
          ),

          // ── Contenu ──
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28, 28, 28, 28),
              child: Column(
                children: [
                  _stage(_buildHeader(), 0.0, 0.14, dy: 0),
                  const Spacer(flex: 2),
                  _stage(_buildBadgeLabel(), 0.30, 0.50),
                  const SizedBox(height: 32),
                  _buildMedallion(),
                  const SizedBox(height: 36),
                  _stage(_buildTitle(), 0.46, 0.70),
                  const SizedBox(height: 14),
                  _stage(_buildSubtitle(context), 0.56, 0.80),
                  const Spacer(flex: 3),
                  _stage(_buildFooter(), 0.70, 0.92, dy: 0),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                border: Border.all(color: _gold.withValues(alpha: 0.7), width: 1),
                borderRadius: BorderRadius.circular(6),
              ),
              alignment: Alignment.center,
              child: Text(
                'L',
                style: GoogleFonts.cormorantGaramond(
                  color: _gold,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'LEXDAY',
              style: GoogleFonts.cormorantGaramond(
                color: _gold,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 3,
              ),
            ),
          ],
        ),
        Text(
          _formattedDate,
          style: GoogleFonts.cormorantGaramond(
            color: _gold.withValues(alpha: 0.85),
            fontSize: 14,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }

  Widget _buildBadgeLabel() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _decorativeLine(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Icon(Icons.emoji_events_outlined, color: _gold, size: 22),
            ),
            _decorativeLine(),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          deviceL10n().badgeUnlockedBanner,
          style: GoogleFonts.cormorantGaramond(
            color: _gold,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 4,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _smallDot(),
            const SizedBox(width: 6),
            _smallDot(),
            const SizedBox(width: 6),
            _smallDot(),
          ],
        ),
      ],
    );
  }

  Widget _decorativeLine() {
    return Container(
      width: 60,
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _gold.withValues(alpha: 0),
            _gold.withValues(alpha: 0.6),
            _gold.withValues(alpha: 0),
          ],
        ),
      ),
    );
  }

  Widget _smallDot() {
    return Container(
      width: 3,
      height: 3,
      decoration: BoxDecoration(
        color: _gold.withValues(alpha: 0.5),
        shape: BoxShape.circle,
      ),
    );
  }

  // ── Animation ──

  /// Progression 0 → 1 d'une portion [a, b] de la révélation.
  double _t(double a, double b, [Curve curve = Curves.easeOutCubic]) {
    final r = reveal;
    if (r == null) return 1.0;
    final x = ((r.value - a) / (b - a)).clamp(0.0, 1.0);
    return curve.transform(x);
  }

  /// Fait apparaître [child] (fondu + léger glissement vers le haut)
  /// entre les instants [a] et [b] de la révélation.
  Widget _stage(Widget child, double a, double b, {double dy = 14}) {
    final r = reveal;
    if (r == null) return child;
    return AnimatedBuilder(
      animation: r,
      child: child,
      builder: (_, c) {
        final t = _t(a, b);
        return Opacity(
          opacity: t,
          child: Transform.translate(offset: Offset(0, dy * (1 - t)), child: c),
        );
      },
    );
  }

  Widget _animatedMedallion(double size, Widget core) {
    final r = reveal;
    if (r == null) return core;
    return AnimatedBuilder(
      animation: r,
      builder: (_, __) {
        final fade = _t(0.05, 0.14, Curves.easeOut);
        final pop = _t(0.05, 0.36, Curves.easeOutBack);
        final rays = _t(0.10, 0.45, Curves.easeOut);
        final burst = _t(0.16, 0.58);
        final shine = _t(0.40, 0.62, Curves.easeInOut);
        final extra = size * 0.6;
        return SizedBox(
          width: size,
          height: size,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              // Rayons de lumière
              Positioned(
                left: -extra,
                right: -extra,
                top: -extra,
                bottom: -extra,
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: _RaysPainter(
                      opacity: rays,
                      rotation: r.value * math.pi * 0.6,
                      color: rayColor,
                    ),
                  ),
                ),
              ),
              // Médaillon qui jaillit, avec reflet
              Opacity(
                opacity: fade,
                child: Transform.scale(
                  scale: pop,
                  child: Stack(
                    children: [
                      core,
                      Positioned.fill(
                        child: IgnorePointer(
                          child: CustomPaint(painter: _ShinePainter(shine)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Explosion de particules
              if (particles != null && burst > 0 && burst < 1)
                Positioned(
                  left: -extra,
                  right: -extra,
                  top: -extra,
                  bottom: -extra,
                  child: IgnorePointer(
                    child: CustomPaint(
                      painter: ParticlePainter(
                        progress: burst,
                        particles: particles!,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMedallion() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = (constraints.maxWidth * 0.75).clamp(160.0, 260.0);
        return _animatedMedallion(size, _medallionCore(size));
      },
    );
  }

  Widget _medallionCore(double size) {
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const RadialGradient(
              colors: [_parchment, _parchmentDark],
              stops: [0.6, 1.0],
            ),
            border: Border.all(color: _gold, width: 4),
            boxShadow: [
              BoxShadow(
                color: _gold.withValues(alpha: 0.35),
                blurRadius: 24,
                spreadRadius: 2,
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: RemoteBadgeImage.fromBadge(badge, size: size - 60),
          ),
        );
  }

  Widget _buildTitle() {
    return Text(
      badge.name,
      textAlign: TextAlign.center,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.cormorantGaramond(
        color: _parchment,
        fontSize: 36,
        fontWeight: FontWeight.w600,
        height: 1.1,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildSubtitle(BuildContext context) {
    if (badge.description.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.badgeUnlockWhy.toUpperCase(),
            textAlign: TextAlign.center,
            style: GoogleFonts.cormorantGaramond(
              color: _gold.withValues(alpha: 0.85),
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            badge.description,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.cormorantGaramond(
              color: _parchment.withValues(alpha: 0.92),
              fontSize: 19,
              fontStyle: FontStyle.italic,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _decorativeLine(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text('❖',
                  style: TextStyle(color: _gold.withValues(alpha: 0.7), fontSize: 10)),
            ),
            _decorativeLine(),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          deviceL10n().badgeShareFollow.toUpperCase(),
          style: GoogleFonts.cormorantGaramond(
            color: _gold.withValues(alpha: 0.85),
            fontSize: 11,
            fontWeight: FontWeight.w500,
            letterSpacing: 3,
          ),
        ),
      ],
    );
  }
}


/// Rayons de lumière dorés qui tournent lentement derrière le médaillon.
class _RaysPainter extends CustomPainter {
  final double opacity; // 0 → 1
  final double rotation; // radians
  final Color color;

  _RaysPainter({
    required this.opacity,
    required this.rotation,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (opacity <= 0) return;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide / 2;
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withValues(alpha: 0.38 * opacity),
          color.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    const rays = 14;
    for (var i = 0; i < rays; i++) {
      final a = rotation + i * 2 * math.pi / rays;
      const spread = 0.075;
      final path = Path()
        ..moveTo(center.dx, center.dy)
        ..lineTo(center.dx + radius * math.cos(a - spread),
            center.dy + radius * math.sin(a - spread))
        ..lineTo(center.dx + radius * math.cos(a + spread),
            center.dy + radius * math.sin(a + spread))
        ..close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _RaysPainter old) =>
      old.opacity != opacity || old.rotation != rotation || old.color != color;
}

/// Reflet blanc diagonal qui traverse le médaillon une fois.
class _ShinePainter extends CustomPainter {
  final double progress; // 0 → 1

  _ShinePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0 || progress >= 1) return;
    final r = size.width / 2;
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: Offset(r, r), radius: r)),
    );
    final band = size.width * 0.28;
    final skew = size.width * 0.3;
    final x = -size.width * 0.4 + size.width * 1.8 * progress;
    final path = Path()
      ..moveTo(x, 0)
      ..lineTo(x + band, 0)
      ..lineTo(x + band - skew, size.height)
      ..lineTo(x - skew, size.height)
      ..close();
    final paint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.white.withValues(alpha: 0.0),
          Colors.white.withValues(alpha: 0.42),
          Colors.white.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(x - skew, 0, band + skew, size.height));
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ShinePainter old) => old.progress != progress;
}
