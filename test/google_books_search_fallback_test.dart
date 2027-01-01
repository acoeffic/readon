import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lexday/models/book.dart';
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
  setUp(GoogleBooksService.resetForTest);

  Future<List<GoogleBook>> search(
    String query,
    List<Uri> calls,
    http.Response Function(Uri) handler,
  ) =>
      http.runWithClient(
        () => GoogleBooksService().searchBooksRanked(query),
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
}
