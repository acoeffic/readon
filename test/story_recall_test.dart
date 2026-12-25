import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lexday/l10n/app_localizations.dart';
import 'package:lexday/models/story_recall.dart';
import 'package:lexday/pages/reading/story_recall_page.dart';
import 'package:lexday/widgets/story_recall_card.dart';

final _ready = StoryRecall.fromJson({
  'status': 'ready',
  'events': ['Un.', 'Deux.', 'Trois.', 'Quatre.', 'Cinq.'],
  'characters': [
    {
      'name': 'Léonine',
      'who': 'La fille de Violette.',
      'facts': ['Elle part en colonie.'],
    },
    {'name': 'Marianne Dashwood', 'who': 'La sœur d\'Elinor.', 'facts': []},
  ],
});

void main() {
  test('chaque réponse du serveur est reconnue', () {
    StoryRecallStatus of(String s) => StoryRecall.fromJson({'status': s}).status;
    expect(of('ready'), StoryRecallStatus.ready);
    expect(of('unknown'), StoryRecallStatus.unknown);
    expect(of('too_early'), StoryRecallStatus.tooEarly);
    expect(() => of('autre'), throwsFormatException);
  });

  test('un personnage se retrouve sans accent, majuscule ni nom complet', () {
    expect(_ready.search('leon').single.name, 'Léonine');
    expect(_ready.search(' MARIANNE ').single.name, 'Marianne Dashwood');
    expect(_ready.search('').length, 2);
    expect(_ready.search('Julien'), isEmpty);
  });

  test('le rappel est proposé au retour après une semaine, pas chaque jour', () {
    final now = DateTime(2026, 12, 24, 20);
    expect(isBackAfterBreak(now.subtract(const Duration(days: 10)), now), true);
    expect(isBackAfterBreak(now.subtract(const Duration(days: 6)), now), false);
    expect(isBackAfterBreak(null, now), false);
  });

  testWidgets('le plus récent vient d\'abord, et la recherche filtre',
      (tester) async {
    tester.view.physicalSize = const Size(1000, 3000);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('fr'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: SingleChildScrollView(
          child: StoryRecallBody(recall: _ready, page: 120),
        ),
      ),
    ));
    double y(String text) => tester.getTopLeft(find.text(text)).dy;
    expect(y('Trois.') < y('Cinq.') && y('Cinq.') < y('Un.'), true);

    await tester.enterText(find.byType(TextField), 'marianne');
    await tester.pump();
    expect(find.text('Marianne Dashwood'), findsOneWidget);
    expect(find.text('Léonine'), findsNothing);
  });

  test('les textes du rappel existent dans les six langues', () {
    Set<String> keys(String lang) =>
        (jsonDecode(File('lib/l10n/app_$lang.arb').readAsStringSync()) as Map)
            .keys
            .cast<String>()
            .where((k) => k.contains('toryRecall'))
            .toSet();
    final fr = keys('fr');
    expect(fr, isNotEmpty);
    for (final lang in ['en', 'es', 'de', 'it', 'pt']) {
      expect(keys(lang), fr, reason: lang);
    }
  });
}
