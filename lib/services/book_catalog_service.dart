// lib/services/book_catalog_service.dart

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/book.dart';
import 'google_books_service.dart';

/// Livres déjà connus de LexDay (table `books`), consultés avant Google Books
/// pour ménager son quota journalier. Best-effort : en cas d'erreur, renvoie
/// une liste vide et l'appelant passe à la source suivante.
class BookCatalogService {
  /// Remplace les appels Supabase dans les tests.
  @visibleForTesting
  static Future<List<GoogleBook>> Function(String query)? searchOverride;

  static const _timeout = Duration(seconds: 4);

  /// Livres dont le titre et l'auteur contiennent tous les mots de [query].
  static Future<List<GoogleBook>> search(String query, {int limit = 20}) {
    final override = searchOverride;
    if (override != null) return override(query);
    return _guard(() => Supabase.instance.client.rpc('search_books_catalog',
        params: {'p_query': query, 'p_limit': limit}));
  }

  /// Livre complet (couverture et pages) portant exactement cet ISBN.
  static Future<GoogleBook?> byIsbn(String isbn) async {
    final books = await _guard(() => _complete().eq('isbn', isbn).limit(1));
    return books.isEmpty ? null : books.first;
  }

  /// Livres complets d'un genre, les derniers ajoutés d'abord.
  static Future<List<GoogleBook>> byGenre(String genre, {int limit = 30}) =>
      _guard(() => _complete()
          .eq('genre', genre)
          .eq('language', GoogleBooksService.preferredLanguage)
          .order('id', ascending: false)
          .limit(limit));

  static PostgrestFilterBuilder<PostgrestList> _complete() =>
      Supabase.instance.client
          .from('books')
          .select()
          .neq('source', 'manual')
          .not('google_id', 'is', null)
          .not('cover_url', 'is', null)
          .gt('page_count', 0);

  static Future<List<GoogleBook>> _guard(
      Future<dynamic> Function() request) async {
    try {
      final rows = await request().timeout(_timeout);
      return (rows as List)
          .map((r) => toGoogleBook(Book.fromJson(r as Map<String, dynamic>)))
          .where((b) => b.id.isNotEmpty)
          .toList();
    } catch (e) {
      debugPrint('BookCatalogService: $e');
      return [];
    }
  }

  @visibleForTesting
  static GoogleBook toGoogleBook(Book book) => GoogleBook(
        id: book.googleId ?? '',
        title: book.title,
        authors: [
          if ((book.author ?? '').isNotEmpty) book.author! else 'Auteur inconnu',
        ],
        publisher: book.publisher,
        publishedDate: book.publishedDate,
        description: book.description,
        pageCount: book.pageCount,
        coverUrl: book.coverUrl,
        isbns: [if ((book.isbn ?? '').isNotEmpty) book.isbn!],
        language: book.language,
        categories: [if ((book.genre ?? '').isNotEmpty) book.genre!],
      );
}
