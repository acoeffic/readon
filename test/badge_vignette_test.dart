import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lexday/l10n/app_localizations.dart';
import 'package:lexday/pages/feed/widgets/badge_vignette.dart';
import 'package:lexday/providers/subscription_provider.dart';
import 'package:lexday/services/activity_reactions_controller.dart';
import 'package:lexday/services/reaction_service.dart';
import 'package:provider/provider.dart';

class _FakeReactionService implements ReactionService {
  _FakeReactionService({this.counts = const {}, this.userEmoji});

  final Map<String, int> counts;
  final String? userEmoji;
  bool fail = false;
  final calls = <(String, String?)>[];

  @override
  Future<Map<String, dynamic>> getReactions(int activityId) async =>
      {'counts': counts, 'userEmoji': userEmoji, 'total': counts.length};

  @override
  Future<void> toggleReaction(int activityId, String emoji,
      {String? currentUserEmoji}) async {
    calls.add((emoji, currentUserEmoji));
    if (fail) throw Exception('réseau');
  }
}

class _FakeSubscription extends ChangeNotifier implements SubscriptionProvider {
  @override
  bool get isPremium => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

const _unlock = {
  'badge_id': 'monthly_dec',
  'badge_name': 'Challenge Décembre',
  'badge_icon': '🎄',
  'badge_color': '#EF9A9A',
  'badge_category': 'monthly',
  'display_name': 'Catherine',
};

Future<void> _pump(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    ChangeNotifierProvider<SubscriptionProvider>(
      create: (_) => _FakeSubscription(),
      child: MaterialApp(
        locale: const Locale('fr'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('ActivityReactionsController', () {
    test('pose, change puis retire la réaction', () async {
      final service = _FakeReactionService(counts: {'❤️': 2});
      final c = ActivityReactionsController(1, service: service);
      await c.load();

      await c.toggle('❤️');
      expect(c.counts, {'❤️': 3});
      expect(c.userEmoji, '❤️');

      await c.toggle('🔥');
      expect(c.counts, {'❤️': 2, '🔥': 1});

      await c.toggle('🔥');
      expect(c.counts, {'❤️': 2});
      expect(c.userEmoji, isNull);
      expect(service.calls, [('❤️', null), ('🔥', '❤️'), ('🔥', '🔥')]);
    });

    test("revient à l'état précédent si l'enregistrement échoue", () async {
      final service = _FakeReactionService(counts: {'❤️': 1}, userEmoji: '❤️')
        ..fail = true;
      final c = ActivityReactionsController(1, service: service);
      await c.load();

      expect(await c.toggle('🔥'), isFalse);
      expect(c.counts, {'❤️': 1});
      expect(c.userEmoji, '❤️');
    });
  });

  group('BadgeVignette', () {
    testWidgets('montre le badge, sa description et les réactions, sans '
        'déborder sur un petit écran', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final reactions = ActivityReactionsController(1,
          service: _FakeReactionService(counts: {'❤️': 3}));
      await reactions.load();
      await _pump(
        tester,
        BadgeVignette(
          unlock: _unlock,
          reactions: reactions,
          loadDescription: (_, __) async => 'Lire 10 h en décembre',
        ),
      );

      expect(find.text('Challenge Décembre'), findsOneWidget);
      expect(find.text('Lire 10 h en décembre'), findsOneWidget);
      expect(find.text('Débloqué par Catherine'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.text('🔥'), findsOneWidget);
    });

    testWidgets('sans activité connue, pas de réactions', (tester) async {
      await _pump(
        tester,
        BadgeVignette(
          unlock: _unlock,
          loadDescription: (_, __) async => 'Lire 10 h en décembre',
        ),
      );
      expect(find.text('Lire 10 h en décembre'), findsOneWidget);
      expect(find.text('❤️'), findsNothing);
    });

    testWidgets('description injoignable : message, pas de plantage',
        (tester) async {
      await _pump(
        tester,
        BadgeVignette(
          unlock: _unlock,
          loadDescription: (_, __) => Future.error(Exception('réseau')),
        ),
      );
      expect(find.text("La description n'a pas pu être chargée."),
          findsOneWidget);
    });

    testWidgets('son propre badge : réactions reçues, sans pouvoir réagir',
        (tester) async {
      final reactions = ActivityReactionsController(1,
          service: _FakeReactionService(counts: {'🔥': 2}));
      await reactions.load();
      await _pump(
        tester,
        BadgeVignette(
          unlock: _unlock,
          reactions: reactions,
          isOwn: true,
          loadDescription: (_, __) async => '',
        ),
      );
      expect(find.text('🔥 2'), findsOneWidget);
      expect(find.text('Réagis à ce badge'), findsNothing);
    });
  });
}
