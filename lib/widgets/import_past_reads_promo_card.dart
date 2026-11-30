import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/app_localizations.dart';
import '../services/analytics_service.dart';
import '../theme/app_theme.dart';

/// Ouvre la page d'import web (export Goodreads / StoryGraph). L'export se
/// fait de toute façon sur le site de ces services : on envoie donc vers
/// lexday.fr/import plutôt que de dupliquer l'import dans l'app.
/// `source` alimente PostHog (`import_promo_tapped`).
Future<void> openImportPastReads(String source) async {
  AnalyticsService().track(
    AnalyticsEvent.importPromoTapped,
    properties: {'source': source},
  );
  await launchUrl(
    Uri.parse('https://lexday.fr/import'),
    mode: LaunchMode.externalApplication,
  );
}

/// Carte sobre (contour, sans aplat de couleur) pour ne pas concurrencer
/// [ShelfScanPromoCard] quand les deux sont empilées en haut de la
/// bibliothèque. Toujours fermable : si `onDismiss` est nul, pas de croix.
class ImportPastReadsPromoCard extends StatelessWidget {
  final VoidCallback onTap;
  final VoidCallback? onDismiss;

  const ImportPastReadsPromoCard({super.key, required this.onTap, this.onDismiss});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    // NB : `AppColors.textPrimary` vaut Colors.white (piège) — on reprend le
    // noir utilisé par les autres titres de la bibliothèque en thème clair.
    final textPrimary = isDark ? AppColors.textPrimaryDark : Colors.black;
    final textSecondary =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
                color: AppColors.sageGreen.withValues(alpha: 0.5), width: 1.2),
          ),
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
          child: Row(
            children: [
              const Icon(LucideIcons.download,
                  color: AppColors.sageGreen, size: 24),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.importPastReadsTitle,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      l10n.importPastReadsBody,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12.5,
                        height: 1.3,
                        color: textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.importPastReadsCta,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.sageGreen,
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
                    icon: Icon(LucideIcons.x, size: 18, color: textSecondary),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
