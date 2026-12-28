import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lexday/l10n/app_localizations.dart';
import 'package:lexday/services/referral_prompt.dart';
import 'package:lexday/services/referral_service.dart';
import 'package:lexday/widgets/referral_invite_card.dart';

void main() {
  final now = DateTime(2026, 12, 28);
  bool allowed(String trigger, {List<String> seen = const [], int? daysAgo}) =>
      ReferralPrompt.isAllowed(
        trigger: trigger,
        seen: seen,
        lastShown: daysAgo == null ? null : now.subtract(Duration(days: daysAgo)),
        now: now,
      );

  group('règles d\'affichage', () {
    test('un autre livre terminé redonne droit à une invitation', () {
      final seen = [ReferralPrompt.bookKey(1)];
      expect(allowed(ReferralPrompt.bookKey(2), seen: seen, daysAgo: 10), isTrue);
      expect(allowed(ReferralPrompt.bookKey(1), seen: seen, daysAgo: 30), isFalse);
    });

    test("l'ancienne clé « book_finished » ne bloque pas les prochains livres",
        () {
      expect(
          allowed(ReferralPrompt.bookKey(2),
              seen: [ReferralPrompt.bookFinished], daysAgo: 12),
          isTrue);
    });

    test('10 jours entre deux invitations, 5 au plus', () {
      expect(allowed(ReferralPrompt.streak(7), seen: ['streak_5'], daysAgo: 2),
          isFalse);
      expect(
          allowed(ReferralPrompt.challengeKey('x'),
              seen: ['a', 'b', 'c', 'd', 'e'], daysAgo: 90),
          isFalse);
    });
  });

  group('message partagé', () {
    tearDown(() => ReferralService.debugSetShareLink(null));

    test('contient le titre, le lien et le code dans chaque langue', () {
      ReferralService.debugSetShareLink('https://www.lexday.fr/r/ABC123');
      for (final locale in AppLocalizations.supportedLocales) {
        final l = lookupAppLocalizations(locale);
        final text = ReferralService.withCodeLine(
            l, l.referralBookShareText('Dune', ReferralService.shareUrl));
        expect(text, contains('Dune'), reason: '$locale');
        expect(text, contains('https://www.lexday.fr/r/ABC123\n'));
        expect(text, endsWith(': ABC123'), reason: '$locale');
      }
    });

    test('sans lien personnel, pas de ligne de code', () {
      final l = lookupAppLocalizations(const Locale('fr'));
      expect(ReferralService.withCodeLine(l, 'texte'), 'texte');
    });
  });

  testWidgets('la carte tient sur un petit écran dans toutes les langues',
      (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    for (final locale in AppLocalizations.supportedLocales) {
      final l = lookupAppLocalizations(locale);
      var shared = 0;
      await tester.pumpWidget(MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(24),
            child: ReferralInviteCard(
              isDark: false,
              title: l.referralPromptBookTitle,
              body: l.referralPromptBookBody,
              onShare: (_) => shared++,
              onLater: () {},
            ),
          ),
        ),
      ));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '$locale');
      await tester.tap(find.text(l.referralPromptCta));
      expect(shared, 1);
    }
  });
}
