import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lexday/l10n/app_localizations.dart';
import 'package:lexday/widgets/amazon_disclosure.dart';

void main() {
  testWidgets('affiche la formule officielle du Programme Partenaires',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      locale: Locale('fr'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: AmazonDisclosure()),
    ));
    await tester.pumpAndSettle();
    expect(
      find.text('En tant que Partenaire Amazon, je réalise un bénéfice sur '
          'les achats remplissant les conditions requises.'),
      findsOneWidget,
    );
  });
}
