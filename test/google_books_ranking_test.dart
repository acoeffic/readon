import 'package:flutter_test/flutter_test.dart';
import 'package:lexday/services/google_books_service.dart';

void main() {
  group('GoogleBooksService.mergeAndRank', () {
    test("une recherche par nom d'auteur classe ses livres devant les articles", () {
      final article = GoogleBook(
        id: 'a',
        title: 'Entretien avec Mounir Laggoune',
        authors: ['Revue Finance & Patrimoine'],
        isbns: const ['9782000000001'],
        language: 'fr',
        publishedDate: '2023',
      );
      final book = GoogleBook(
        id: 'b',
        title: 'Investir pour être libre',
        authors: ['Mounir Laggoune'],
        isbns: const ['9782493012345'],
        language: 'fr',
        publishedDate: '2024',
      );

      final ranked = GoogleBooksService.mergeAndRank(
        [article],
        [book],
        query: 'Mounir Laggoune',
      );

      expect(ranked.first.id, 'b');
    });
  });
}
