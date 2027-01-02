import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lexday/models/book.dart';
import 'package:lexday/services/book_catalog_service.dart';
import 'package:lexday/services/google_books_service.dart';

http.Response _json(Object body) => http.Response.bytes(
    utf8.encode(jsonEncode(body)), 200,
    headers: {'content-type': 'application/json; charset=utf-8'});

Map<String, dynamic> _volume(String id, String title, String author) => {
      'id': id,
      'volumeInfo': {
        'title': title,
        'authors': [author],
      },
    };

const _openLibraryDoc = {
  'key': '/works/OL43404673W',
  'title': 'Un coup de hache dans la tête',
  'author_name': ['Raphaël Gaillard'],
  'number_of_pages_median': 254,
  'editions': {
    'docs': [
      {
        'title': 'Un coup de hache dans la tête',
        'language': ['fre'],
        'publisher': ['Bernard Grasset'],
        'isbn': ['9782246829577', '2246829577'],
      }
    ],
  },
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    GoogleBooksService.resetForTest();
    BookCatalogService.searchOverride = (_) async => [];
  });
  tearDown(() => BookCatalogService.searchOverride = null);

  Future<List<GoogleBook>> search(
    String query,
    List<Uri> calls,
    http.Response Function(Uri) handler, {
    bool everywhere = false,
  }) =>
      http.runWithClient(
        () => GoogleBooksService()
            .searchBooksRanked(query, everywhere: everywhere),
        () => MockClient((request) async {
          calls.add(request.url);
          return handler(request.url);
        }),
      );

  test('titre trouvé : 2 requêtes Google au lieu de 4', () async {
    final calls = <Uri>[];
    final results = await search('Le Petit Prince', calls,
        (_) => _json({'items': [_volume('a', 'Le Petit Prince', 'Saint-Exupéry')]}));

    expect(results.single.id, 'a');
    expect(calls, hasLength(2));
  });

  test("nom d'auteur : la requête inauthor part toujours", () async {
    final calls = <Uri>[];
    await search('Mounir Laggoune', calls,
        (_) => _json({'items': [_volume('b', 'Investir', 'Mounir Laggoune')]}));

    expect(calls, hasLength(4));
    expect(calls.any((u) => u.queryParameters['q']!.startsWith('inauthor:')),
        isTrue);
  });

  test('quota épuisé : repli Open Library, puis Google laissé au repos',
      () async {
    final calls = <Uri>[];
    http.Response handler(Uri u) => u.host == 'openlibrary.org'
        ? _json({'docs': [_openLibraryDoc]})
        : http.Response('{}', 429);

    final results = await search('un coup de hache', calls, handler);
    final book = results.single;
    expect(book.title, 'Un coup de hache dans la tête');
    expect(book.isbn13, '9782246829577');
    expect(book.pageCount, 254);
    expect(book.language, 'fr');

    // L'identifiant Open Library ne doit jamais finir dans google_id.
    expect(book.id, isNotEmpty);
    expect(Book.fromGoogleBook(book).googleId, isNull);
    expect(Book.fromGoogleBook(book).source, 'manual');

    calls.clear();
    await search('coup de hache', calls, handler);
    expect(calls.map((u) => u.host), ['openlibrary.org']);
  });

  test('un résultat Open Library sans rapport est écarté', () async {
    final results = search(
        'un coup de hache',
        [],
        (u) => u.host == 'openlibrary.org'
            ? _json({
                'docs': [
                  {
                    'key': '/works/OL23863W',
                    'title': 'Contes des fées',
                    'author_name': ['Charles Perrault'],
                  }
                ]
              })
            : http.Response('{}', 429));
    await expectLater(results, throwsA(isA<BookSearchUnavailableException>()));
  });

  test('les deux sources en panne : exception, pas « aucun livre »', () async {
    await expectLater(
      search('Dune', [], (_) => http.Response('{}', 429)),
      throwsA(isA<BookSearchUnavailableException>()),
    );
  });

  test('Google répond sans résultat : liste vide, sans repli', () async {
    final calls = <Uri>[];
    final results = await search('zzzz', calls, (_) => _json({}));
    expect(results, isEmpty);
    expect(calls.every((u) => u.host == 'www.googleapis.com'), isTrue);
  });

  GoogleBook known(String id, String title, String author) => GoogleBook(
      id: id, title: title, authors: [author], isbns: const []);

  test('titre déjà dans LexDay : aucun appel, puis Google à la demande',
      () async {
    BookCatalogService.searchOverride =
        (_) async => [known('k', 'Dune', 'Frank Herbert')];
    final calls = <Uri>[];
    http.Response handler(Uri _) =>
        _json({'items': [_volume('g', 'Dune', 'Autre Auteur')]});

    final first = await search('Dune', calls, handler);
    expect(first.single.id, 'k');
    expect(calls, isEmpty);
    expect(GoogleBooksService.canSearchFurther('Dune '), isTrue);

    final all = await search('Dune', calls, handler, everywhere: true);
    expect(all.map((b) => b.id), containsAll(['k', 'g']));
    expect(calls, isNotEmpty);
    expect(GoogleBooksService.canSearchFurther('Dune'), isFalse);
  });

  test('livres de LexDay sans le titre cherché : Google est interrogé',
      () async {
    BookCatalogService.searchOverride =
        (_) async => [known('k', 'Le Messie de Dune', 'Frank Herbert')];
    final calls = <Uri>[];
    final results = await search('Dune', calls,
        (_) => _json({'items': [_volume('g', 'Dune', 'Frank Herbert')]}));
    expect(calls, isNotEmpty);
    expect(results.map((b) => b.id), containsAll(['k', 'g']));
  });

  test('auteur bien représenté dans LexDay : aucun appel', () async {
    BookCatalogService.searchOverride = (_) async =>
        [for (var i = 0; i < 5; i++) known('$i', 'Livre $i', 'Freida McFadden')];
    final calls = <Uri>[];
    expect(await search('mcfadden', calls, (_) => _json({})), hasLength(5));
    expect(calls, isEmpty);
  });

  test('Google en panne : les livres de LexDay restent affichés', () async {
    BookCatalogService.searchOverride =
        (_) async => [known('k', 'Le Messie de Dune', 'Frank Herbert')];
    final results =
        await search('Dune', [], (_) => http.Response('{}', 429));
    expect(results.single.id, 'k');
  });

  test('suggestion : Open Library avant Google', () async {
    final calls = <Uri>[];
    Future<List<GoogleBook>> find(String title, String author) =>
        http.runWithClient(
          () => GoogleBooksService().findBook(title, author),
          () => MockClient((r) async {
            calls.add(r.url);
            return r.url.host == 'openlibrary.org'
                ? _json({'docs': [_openLibraryDoc]})
                : _json({});
          }),
        );

    final found =
        await find('Un coup de hache dans la tête', 'Raphaël Gaillard');
    expect(found.single.title, 'Un coup de hache dans la tête');
    expect(calls.map((u) => u.host), ['openlibrary.org']);

    // Le même titre par quelqu'un d'autre ne compte pas.
    calls.clear();
    await find('Un coup de hache dans la tête', 'Jean Dupont');
    expect(calls.last.host, 'www.googleapis.com');
  });

  test("une entrée provisoire de liste n'a pas d'identifiant Google", () {
    expect(known('none-9782246829577', 'x', 'y').googleVolumeId, isNull);
    expect(known('zyTCAlFPjgYC', 'x', 'y').googleVolumeId, 'zyTCAlFPjgYC');
  });
}
