import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lexday/l10n/app_localizations.dart';
import 'package:lexday/models/book.dart';
import 'package:lexday/models/reading_group.dart';
import 'package:lexday/pages/groups/club_discussion_page.dart';
import 'package:lexday/services/club_discussions_service.dart';
import 'package:lexday/services/push_notification_service.dart';
import 'package:lexday/widgets/club_discussions_section.dart';
import 'package:lexday/widgets/club_invitations_list.dart';

class _FakeService implements ClubDiscussionsService {
  _FakeService({
    this.role = 'member',
    this.messages = const [],
    this.discussions = const [],
  });

  final String? role;
  List<ClubMessage> messages;
  final List<ClubDiscussion> discussions;
  bool failPost = false;
  bool failLoad = false;
  final posted = <({String content, int? page, String? parentId})>[];
  final deleted = <String>[];

  @override
  String? get currentUserId => 'moi';

  @override
  Future<ReadingGroup> getGroup(String groupId) async {
    if (failLoad) throw Exception('réseau');
    return ReadingGroup(
      id: groupId,
      name: 'Au coin du feu',
      isPrivate: false,
      creatorId: 'lea',
      createdAt: DateTime(2026),
      userRole: role,
    );
  }

  @override
  Future<Book> getBook(int bookId) async =>
      Book(id: bookId, title: 'Dune', author: 'Frank Herbert');

  @override
  Future<List<ClubMessage>> getMessages(String groupId, int bookId,
          {DateTime? before}) async =>
      [...messages];

  @override
  Future<List<ClubDiscussion>> getDiscussions(String groupId) async =>
      discussions;

  @override
  Future<int?> getMyPage(int bookId) async => 120;

  @override
  Future<void> postMessage({
    required String groupId,
    required int bookId,
    required String content,
    int? page,
    String? parentId,
  }) async {
    if (failPost) throw Exception('réseau');
    posted.add((content: content, page: page, parentId: parentId));
    messages = [
      _msg('new${posted.length}', 'moi', content, status: 'pending'),
      ...messages,
    ];
  }

  @override
  Future<void> deleteMessage(String messageId) async => deleted.add(messageId);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

ClubMessage _msg(String id, String author, String content,
        {String status = 'approved',
        int? page,
        bool spoiler = false,
        String? parentId}) =>
    ClubMessage(
      id: id,
      authorId: author,
      authorName: author,
      content: content,
      status: status,
      page: page,
      isSpoiler: spoiler,
      parentId: parentId,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    );

Future<void> _pump(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(MaterialApp(
    locale: const Locale('fr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: child,
  ));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

Widget _page(_FakeService s) =>
    ClubDiscussionPage(groupId: 'g', bookId: 1, service: s);

void main() {
  GoogleFonts.config.allowRuntimeFetching = false;

  testWidgets('un spoiler est masqué, sa citation aussi, puis révélé au tap',
      (tester) async {
    await _pump(
      tester,
      _page(_FakeService(messages: [
        _msg('2', 'tom', 'Je ne m\'y attendais pas', parentId: '1'),
        _msg('1', 'lea', 'Leto meurt', page: 200, spoiler: true),
      ])),
    );
    expect(find.textContaining('Leto meurt'), findsNothing);
    expect(find.textContaining('Message masqué'), findsOneWidget);

    await tester.tap(find.textContaining('parle de la page 200'));
    await tester.pump();
    expect(find.text('Leto meurt'), findsOneWidget);
    expect(find.text('lea · Leto meurt'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('envoi avec réponse et page de spoiler proposée', (tester) async {
    final s = _FakeService(messages: [_msg('1', 'lea', 'Vous en êtes où ?')]);
    await _pump(tester, _page(s));

    await tester.tap(find.text('Répondre'));
    await tester.pump();
    expect(find.text('Réponse à lea'), findsOneWidget);

    await tester.tap(find.text('Contient un spoiler'));
    await tester.pumpAndSettle();
    expect(find.text('120'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Spoiler jusqu\'à la page 120'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '  Page 120 !  ');
    await tester.tap(find.byIcon(Icons.send_rounded));
    await tester.pump();
    await tester.pump();
    expect(s.posted, [(content: 'Page 120 !', page: 120, parentId: '1')]);
    expect(find.text('En attente'), findsOneWidget);
    expect(find.text('Réponse à lea'), findsNothing);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('échec d\'envoi : le texte reste dans le champ', (tester) async {
    final s = _FakeService()..failPost = true;
    await _pump(tester, _page(s));
    await tester.enterText(find.byType(TextField), 'Bonjour');
    await tester.tap(find.byIcon(Icons.send_rounded));
    await tester.pump();
    await tester.pump();
    expect(find.text('Bonjour'), findsOneWidget);
    expect(find.textContaining('Impossible d\'envoyer'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('non-membre : lit mais n\'écrit pas', (tester) async {
    await _pump(tester,
        _page(_FakeService(role: null, messages: [_msg('1', 'lea', 'Salut')])));
    expect(find.text('Salut'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    expect(find.text('Répondre'), findsNothing);
    expect(find.textContaining('Rejoins le club'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('chargement raté : on peut réessayer', (tester) async {
    final s = _FakeService()..failLoad = true;
    await _pump(tester, _page(s));
    s.failLoad = false;
    await tester.tap(find.text('Réessayer'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Dune'), findsWidgets);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('on supprime son message, on signale celui des autres',
      (tester) async {
    final s = _FakeService(messages: [
      _msg('2', 'moi', 'Mon message'),
      _msg('1', 'lea', 'Le sien'),
    ]);
    await _pump(tester, _page(s));
    await tester.longPress(find.text('Le sien'));
    await tester.pumpAndSettle();
    expect(find.text('Signaler le message'), findsOneWidget);
    expect(find.text('Supprimer le message'), findsNothing);
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();

    await tester.longPress(find.text('Mon message'));
    await tester.pumpAndSettle();
    expect(find.text('Signaler le message'), findsNothing);
    await tester.tap(find.text('Supprimer le message'));
    await tester.pumpAndSettle();
    expect(s.deleted, ['2']);
    expect(find.text('Mon message'), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('section du club : choix du livre réservé aux admins',
      (tester) async {
    Widget section(bool admin) => Scaffold(
          body: SingleChildScrollView(
            child: ClubDiscussionsSection(
              key: ValueKey(admin),
              groupId: 'g',
              isAdmin: admin,
              isMember: true,
              service: _FakeService(discussions: const [
                ClubDiscussion(bookId: 2, title: 'Emma', messageCount: 3),
              ]),
            ),
          ),
        );
    await _pump(tester, section(false));
    expect(find.text('Aucun livre en cours'), findsOneWidget);
    expect(find.text('Choisir un livre'), findsNothing);
    expect(find.text('3 messages'), findsOneWidget);
    await _pump(tester, section(true));
    expect(find.text('Choisir un livre'), findsOneWidget);
  });

  testWidgets('invitation : accepter ou refuser', (tester) async {
    final answers = <bool>[];
    final inv = GroupInvitation(
      id: 'i',
      groupId: 'g',
      groupName: 'Au coin du feu',
      inviterId: 'lea',
      inviterName: 'Léa',
      status: 'pending',
      createdAt: DateTime(2026),
    );
    await _pump(
      tester,
      Scaffold(
        body: ClubInvitationsList(
          invitations: [inv],
          processing: const {},
          onAnswer: (_, accept) => answers.add(accept),
        ),
      ),
    );
    expect(find.text('Léa t\'invite à rejoindre « Au coin du feu »'),
        findsOneWidget);
    await tester.tap(find.text('Accepter'));
    await tester.tap(find.text('Refuser'));
    expect(answers, [true, false]);
  });

  test('route ouverte par un push de club', () {
    String? r(Map<String, dynamic> d) => PushNotificationService.clubRouteFor(d);
    expect(r({'type': 'group_message', 'groupId': 'g', 'bookId': '7'}),
        'club/g/7');
    expect(r({'type': 'group_reply', 'groupId': 'g', 'bookId': ''}), isNull);
    expect(r({'type': 'group_invitation', 'groupId': 'g'}), 'notifications');
    expect(r({'type': 'like'}), isNull);
  });
}
