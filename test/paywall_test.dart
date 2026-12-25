import 'package:flutter_test/flutter_test.dart';
import 'package:lexday/models/paywall_result.dart';
import 'package:lexday/services/paywall_controller.dart';

void main() {
  group('PaywallResult.fromNative', () {
    test('essai démarré', () {
      final r = PaywallResult.fromNative({
        'outcome': 'purchased',
        'productId': 'fr.lexday.premium.yearly',
        'isTrial': true,
      });
      expect(r.outcome, PaywallOutcome.purchased);
      expect(r.productId, 'fr.lexday.premium.yearly');
      expect(r.isTrial, isTrue);
    });

    test('une réponse inattendue ne compte jamais comme un achat', () {
      for (final raw in [null, true, 'x', {}, {'outcome': 'inconnu'}]) {
        expect(PaywallResult.fromNative(raw).outcome, PaywallOutcome.dismissed);
      }
    });
  });

  group('relance automatique', () {
    bool show({int shown = 0, int launches = 2, bool interval = true}) =>
        PaywallController.shouldShowRecurring(
          shownCount: shown,
          launchesSinceLast: launches,
          intervalElapsed: interval,
        );

    test('une relance après 2 lancements et 3 jours', () {
      expect(show(), isTrue);
      expect(show(launches: 1), isFalse);
      expect(show(interval: false), isFalse);
    });

    test('jamais une deuxième, même chez les anciens déjà au-delà', () {
      for (final n in [1, 2, 4]) {
        expect(show(shown: n, launches: 50), isFalse);
      }
    });
  });
}
