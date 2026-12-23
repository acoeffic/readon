import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../utils/amazon_affiliate.dart';

/// Mention imposée par le Programme Partenaires Amazon, à afficher sous tout
/// bouton menant à un lien affilié. Le texte de chaque langue est la formule
/// officielle d'Amazon : ne pas le reformuler.
///
/// N'affiche rien quand la boutique de l'appareil n'a pas de tag affilié
/// (aucune commission : la mention serait fausse).
class AmazonDisclosure extends StatelessWidget {
  const AmazonDisclosure({super.key, this.textAlign = TextAlign.center});

  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    if (!AmazonAffiliate.isAffiliateStore) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        AppLocalizations.of(context).amazonAffiliateDisclosure,
        textAlign: textAlign,
        style: TextStyle(
          fontSize: 11,
          height: 1.3,
          color:
              Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
        ),
      ),
    );
  }
}
