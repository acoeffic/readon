import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_theme.dart';

/// Carte de mise en avant du scan d'étagère (créer sa bibliothèque en une
/// photo). Utilisée dans la bibliothèque et l'onboarding : la fonction n'était
/// accessible que par une petite icône d'en-tête, donc quasi invisible.
///
/// Textes réutilisés de `shelfScanIntroTitle` / `shelfScanIntroBody` /
/// `shelfScanCta` : aucune nouvelle chaîne à traduire.
class ShelfScanPromoCard extends StatelessWidget {
  final VoidCallback onTap;

  /// Si fourni, affiche une croix pour masquer la carte.
  final VoidCallback? onDismiss;

  const ShelfScanPromoCard({super.key, required this.onTap, this.onDismiss});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF7FA497), Color(0xFF6B988D)],
            ),
          ),
          padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(LucideIcons.library,
                    color: Colors.white, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.shelfScanIntroTitle,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      l10n.shelfScanIntroBody,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12.5,
                        height: 1.3,
                        color: Colors.white.withValues(alpha: 0.92),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(LucideIcons.camera,
                              size: 14, color: Color(0xFF4F7A6E)),
                          const SizedBox(width: 6),
                          Text(
                            l10n.shelfScanCta,
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF4F7A6E),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (onDismiss != null)
                Align(
                  alignment: Alignment.topCenter,
                  child: IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: onDismiss,
                    icon: Icon(LucideIcons.x,
                        size: 18, color: Colors.white.withValues(alpha: 0.85)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
