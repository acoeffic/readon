// lib/services/native_paywall_service.dart
// Router de paywall : sur iOS 17+ on présente la vue native Apple
// `SubscriptionStoreView` (conforme aux dernières directives App Store) ;
// sinon on retombe sur la `UpgradePage` Flutter existante.

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/feature_flags.dart';
import '../models/paywall_result.dart';
import '../pages/profile/upgrade_page.dart';
import 'analytics_service.dart';
import 'subscription_service.dart';

class NativePaywallService {
  static const _channel = MethodChannel('fr.lexday.app/paywall');

  static bool? _cachedAvailability;

  /// Retourne `true` si le paywall natif iOS 17+ est dispo sur cet appareil.
  static Future<bool> isNativeAvailable() async {
    if (!Platform.isIOS) return false;
    if (_cachedAvailability != null) return _cachedAvailability!;
    try {
      final ok = await _channel.invokeMethod<bool>('isAvailable');
      _cachedAvailability = ok == true;
      return _cachedAvailability!;
    } catch (e) {
      debugPrint('NativePaywallService.isNativeAvailable failed: $e');
      _cachedAvailability = false;
      return false;
    }
  }

  /// Présente le paywall natif Apple si possible, sinon push la page Flutter.
  /// Se termine à la **fermeture** du paywall.
  ///
  /// [trigger] : d'où vient l'ouverture, en snake_case stable (clé de
  /// regroupement PostHog). [highlightedFeature] : fonction que la personne
  /// vient de toucher, affichée en tête des arguments.
  static Future<PaywallResult> present(
    BuildContext context, {
    required String trigger,
    Feature? highlightedFeature,
    bool automatic = false,
    int? presentationIndex,
  }) async {
    final native = await isNativeAvailable();
    final props = <String, Object>{
      'trigger': trigger,
      'automatic': automatic,
      'surface': native ? 'native' : 'flutter',
      if (highlightedFeature != null) 'feature': highlightedFeature.name,
      if (presentationIndex != null) 'presentation_index': presentationIndex,
    };
    final clock = Stopwatch()..start();
    unawaited(AnalyticsService().track(
      AnalyticsEvent.paywallShown,
      properties: props,
    ));

    PaywallResult? result;
    if (native) {
      try {
        result = PaywallResult.fromNative(
          await _channel.invokeMethod<Object?>('present', {
            'productIDs': <String>[
              SubscriptionService.monthlyProductId,
              SubscriptionService.annualProductId,
            ],
            'feature': highlightedFeature?.name,
          }),
        );
      } catch (e) {
        debugPrint('Native paywall failed, fallback Flutter: $e');
      }
    }

    if (result == null) {
      if (!context.mounted) return PaywallResult.dismissed;
      result = await Navigator.of(context).push<PaywallResult>(
            MaterialPageRoute(
              builder: (_) =>
                  UpgradePage(highlightedFeature: highlightedFeature),
            ),
          ) ??
          PaywallResult.dismissed;
    }

    _trackClosed(result, props, clock.elapsed);
    return result;
  }

  static void _trackClosed(
    PaywallResult result,
    Map<String, Object> props,
    Duration elapsed,
  ) {
    final purchased = result.outcome == PaywallOutcome.purchased;
    unawaited(AnalyticsService().track(
      purchased
          ? AnalyticsEvent.subscriptionStarted
          : AnalyticsEvent.paywallDismissed,
      properties: {
        ...props,
        'duration_s': elapsed.inSeconds,
        if (!purchased) 'outcome': result.outcome.name,
        if (result.productId != null) 'product_id': result.productId!,
        if (result.isTrial != null) 'is_trial': result.isTrial!,
      },
    ));
  }
}
