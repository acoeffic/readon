import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lexday/l10n/app_localizations.dart';
import 'package:lexday/widgets/page_count_dialog.dart';

// Seuls les chemins sans écriture en base sont testés ici : annuler, et
// refuser une valeur invalide (savePageCount n'est jamais appelé).

Future<Future<int?>> _open(
  WidgetTester tester, {
  int? current,
  int? currentPage,
}) async {
  late BuildContext ctx;
  await tester.pumpWidget(MaterialApp(
    locale: const Locale('fr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: Builder(builder: (c) {
      ctx = c;
      return const SizedBox();
    })),
  ));
  final result = editPageCount(
    ctx,
    bookId: 1,
    current: current,
    currentPage: currentPage,
  );
  await tester.pumpAndSettle();
  return result;
}

void main() {
  testWidgets('fiche livre : pré-remplit le total et « Annuler » ne change rien',
      (tester) async {
    final result = await _open(tester, current: 115);
    expect(find.text('Nombre de pages'), findsOneWidget);
    expect(find.widgetWithText(TextField, '115'), findsOneWidget);

    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();
    expect(await result, isNull);
  });

  testWidgets('fin de session : explique le dépassement, « Plus tard » ne change rien',
      (tester) async {
    final result = await _open(tester, current: 115, currentPage: 130);
    expect(find.text('Le livre a plus de pages ?'), findsOneWidget);
    expect(find.textContaining('Tu es page 130'), findsOneWidget);
    expect(find.textContaining('que 115'), findsOneWidget);

    await tester.tap(find.text('Plus tard'));
    await tester.pumpAndSettle();
    expect(await result, isNull);
  });

  testWidgets('refuse un total inférieur à la page atteinte', (tester) async {
    await _open(tester, current: 115, currentPage: 130);
    await tester.enterText(find.byType(TextField), '120');
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    // Le dialogue reste ouvert avec une erreur.
    expect(find.text('Le livre a plus de pages ?'), findsOneWidget);
    expect(find.text('Entre un nombre valide (> 0).'), findsOneWidget);
  });
}
