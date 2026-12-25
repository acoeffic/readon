import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lexday/l10n/app_localizations.dart';
import 'package:lexday/pages/chat/ai_chat_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Régression du 25/12/2026 : dans le chat Muse, faire défiler la conversation
/// ne baissait pas le clavier.
void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await Supabase.initialize(
      url: 'http://localhost',
      anonKey: 'test',
      debug: false,
      authOptions: const FlutterAuthClientOptions(
        localStorage: EmptyLocalStorage(),
        detectSessionInUri: false,
        autoRefreshToken: false,
      ),
      httpClient: MockClient((request) async {
        final body = request.url.path.endsWith('/ai_messages')
            ? [
                for (var i = 0; i < 30; i++)
                  {
                    'id': i,
                    'conversation_id': 1,
                    'role': i.isEven ? 'user' : 'assistant',
                    'content': 'Message $i',
                    'created_at': '2026-12-25T12:00:00Z',
                  },
              ]
            : [];
        return http.Response(
          jsonEncode(body),
          200,
          headers: {'content-type': 'application/json'},
          request: request,
        );
      }),
    );
  });

  Future<void> expectDragHidesKeyboard(
    WidgetTester tester, {
    int? conversationId,
    required Finder scrollable,
    required Offset drag,
  }) async {
    // Hauteur visible réduite, comme avec le clavier affiché. Largeur généreuse :
    // la police de test est bien plus large que celle de l'app.
    tester.view.physicalSize = const Size(800, 400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MaterialApp(
      locale: const Locale('fr'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: AiChatPage(conversationId: conversationId),
    ));
    await tester.pumpAndSettle();

    await tester.showKeyboard(find.byType(TextField));
    await tester.pumpAndSettle();
    expect(tester.testTextInput.isVisible, isTrue);

    await tester.drag(scrollable, drag);
    await tester.pumpAndSettle();
    expect(tester.testTextInput.isVisible, isFalse);
  }

  testWidgets('défiler la conversation baisse le clavier', (tester) async {
    await expectDragHidesKeyboard(
      tester,
      conversationId: 1,
      scrollable: find.byType(ListView),
      drag: const Offset(0, 120),
    );
  });

  testWidgets("défiler l'accueil de Muse baisse le clavier", (tester) async {
    await expectDragHidesKeyboard(
      tester,
      scrollable: find.byType(SingleChildScrollView),
      drag: const Offset(0, -120),
    );
  });
}
