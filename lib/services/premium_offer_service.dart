// lib/services/premium_offer_service.dart
//
// Propositions du Premium « au bon moment » : juste après une action où il
// répond à un besoin concret, et non au lancement de l'app.
//
// Diagnostic du 23/12/2026 : le paywall automatique a été vu par 83 personnes
// depuis août, pour un seul essai derrière. Les essais récents partent plutôt
// d'une connexion Kindle ou d'un quota de scans d'étagère épuisé.

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_localizations.dart';
import '../models/feature_flags.dart';
import '../widgets/premium_gate.dart';
import 'paywall_controller.dart';
import 'subscription_service.dart';

class PremiumOfferService {
  static const _kKindleOfferShownKey = 'premium_offer_kindle_shown';

  /// Après une connexion Kindle réussie : propose la synchro automatique.
  /// Une seule fois par appareil, jamais aux abonnés ni en mode invité.
  static Future<void> maybeOfferAfterKindleConnect(BuildContext context) async {
    try {
      if (Supabase.instance.client.auth.currentUser == null) return;
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(_kKindleOfferShownKey) == true) return;
      if (await SubscriptionService().isPremium()) return;
      if (!context.mounted) return;

      await prefs.setBool(_kKindleOfferShownKey, true);
      await PaywallController.noteContextualOffer();
    } catch (e) {
      debugPrint('Erreur maybeOfferAfterKindleConnect: $e');
      return;
    }
    if (!context.mounted) return;
    await showPremiumUpsellSheet(
      context,
      feature: Feature.kindleAutoSync,
      trigger: 'kindle_connected',
      customMessage: AppLocalizations.of(context).kindlePremiumOffer,
    );
  }
}
