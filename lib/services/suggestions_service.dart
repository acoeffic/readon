// lib/services/suggestions_service.dart

import 'dart:async';
import 'dart:convert';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/book.dart';
import '../models/book_suggestion.dart';
import 'book_catalog_service.dart';
import 'google_books_service.dart';
import 'books_service.dart';
import 'reco_events_service.dart';
import '../utils/device_l10n.dart';

class SuggestionsService {
  /// Vrai quand le quota gratuit de recos IA est atteint et que le serveur
  /// renvoie les dernières recos en cache (champ `limited`).
  static final ValueNotifier<bool> aiLimited = ValueNotifier<bool>(false);

  final SupabaseClient _supabase = Supabase.instance.client;
  final GoogleBooksService _googleBooksService = GoogleBooksService();
  final BooksService _booksService = BooksService();

  /// Exécute une liste de futures par lots de [batchSize] pour limiter la
  /// concurrence et éviter de saturer l'API Google Books.
  static Future<List<T>> _batchedWait<T>(
    List<Future<T> Function()> factories, {
    int batchSize = 2,
  }) async {
    final results = <T>[];
    for (int i = 0; i < factories.length; i += batchSize) {
      final end = (i + batchSize).clamp(0, factories.length);
      final batch = factories.sublist(i, end).map((f) => f()).toList();
      results.addAll(await Future.wait(batch));
    }
    return results;
  }

  /// Suggestions du feed déjà calculées. Le préchargement et le feed les
  /// demandent au même moment, et chaque calcul peut interroger Google Books :
  /// on partage donc le même résultat pendant [_feedTtl].
  static const Duration _feedTtl = Duration(hours: 1);
  static Future<List<BookSuggestion>>? _feedSuggestions;
  static String? _feedKey;
  static DateTime? _feedAt;

  static void _clearFeedCache() {
    _feedSuggestions = null;
    _feedKey = null;
    _feedAt = null;
  }

  /// Générer des suggestions personnalisées (approche hybride)
  ///
  /// Combine plusieurs sources :
  /// - Livres populaires chez les amis
  /// - Livres du même auteur
  /// - Suggestions Google Books basées sur l'historique
  Future<List<BookSuggestion>> getPersonalizedSuggestions({
    int limit = 10,
    Book? basedOnBook, // Pour suggestions après avoir fini un livre
  }) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return [];
    if (basedOnBook != null) {
      return _buildSuggestions(userId, limit: limit, basedOnBook: basedOnBook);
    }

    final key = '$userId|$limit';
    final shared = _feedSuggestions;
    if (shared != null &&
        _feedKey == key &&
        DateTime.now().difference(_feedAt!) < _feedTtl) {
      // Un livre a pu rejoindre la bibliothèque depuis le calcul.
      return _withoutOwned(await shared, _booksService.getUserBooks());
    }

    final fresh = _buildSuggestions(userId, limit: limit);
    _feedSuggestions = fresh;
    _feedKey = key;
    _feedAt = DateTime.now();
    final result = await fresh;
    // Rien trouvé (réseau, panne) : on réessaiera au prochain chargement.
    if (result.isEmpty && identical(_feedSuggestions, fresh)) _clearFeedCache();
    return result;
  }

  /// Retire les livres déjà dans la bibliothèque.
  Future<List<BookSuggestion>> _withoutOwned(
    List<BookSuggestion> suggestions,
    Future<List<Book>> userBooks,
  ) async {
    try {
      final owned = <String>{
        for (final b in await userBooks) ...RecoEventsService.matchKeys(b),
      };
      return suggestions
          .where(
              (s) => !RecoEventsService.matchKeys(s.book).any(owned.contains))
          .toList();
    } catch (e) {
      debugPrint('Erreur filtrage user books: $e');
      return suggestions;
    }
  }

  Future<List<BookSuggestion>> _buildSuggestions(
    String userId, {
    required int limit,
    Book? basedOnBook,
  }) async {
    try {

      // Lancer toutes les sources de suggestions en parallèle
      final List<Future<List<BookSuggestion>>> futures = [
        _getSuggestionsFromFriends(userId, limit: 3),
      ];

      if (basedOnBook != null && basedOnBook.author != null) {
        futures.add(_getSuggestionsFromSameAuthor(
          basedOnBook.author!,
          excludeBookId: basedOnBook.id,
          limit: 2,
        ));
        futures.add(_getGoogleBooksSuggestions(
          basedOnBook: basedOnBook,
          limit: 3,
        ));
      } else {
        futures.add(_getSuggestionsFromHistory(userId, limit: 5));
      }

      futures.add(_getSuggestionsFromGenre(userId, limit: 3));
      futures.add(_getSuggestionsFromAI(limit: 3));

      // Charger les livres utilisateur en parallèle avec les suggestions
      final userBooksFuture = _booksService.getUserBooks();

      final results = await Future.wait(futures);
      List<BookSuggestion> suggestions = results.expand((s) => s).toList();

      // Dédupliquer. Attention : tous les livres issus de Google Books (dont
      // les recos IA) ont id == 0 ; une clé basée sur l'id seul écrasait donc
      // toutes les suggestions sauf la première. On compare sur plusieurs clés
      // (id, google_id, titre+auteur, titre).
      final seen = <String>{};
      suggestions = suggestions.where((s) {
        final keys = RecoEventsService.matchKeys(s.book);
        if (keys.any(seen.contains)) return false;
        seen.addAll(keys);
        return true;
      }).toList();

      // Exclure les livres déjà dans la bibliothèque (mêmes clés)
      suggestions = await _withoutOwned(suggestions, userBooksFuture);

      // Limiter au nombre demandé en réservant des places aux recos IA
      suggestions = _mergeWithAiSlots(suggestions, limit);

      // Enrichir les couvertures manquantes via Google Books
      suggestions = await _enrichMissingCovers(suggestions);

      // Mesure du funnel (affichée → ouverte → ajoutée), best-effort.
      unawaited(RecoEventsService.trackShown(suggestions));

      return suggestions;
    } catch (e) {
      debugPrint('Erreur getPersonalizedSuggestions: $e');
      return [];
    }
  }

  /// Compose la liste finale : les recos IA (payantes, gpt-4o) occupent les
  /// positions 2 et 4 pour ne jamais être coupées par la limite.
  static List<BookSuggestion> _mergeWithAiSlots(
    List<BookSuggestion> all,
    int limit,
  ) {
    final ai = all.where((s) => s.type == SuggestionType.aiRecommended).toList();
    final others =
        all.where((s) => s.type != SuggestionType.aiRecommended).toList();
    final merged = <BookSuggestion>[];
    var o = 0;
    var a = 0;
    while (merged.length < limit && (o < others.length || a < ai.length)) {
      final wantAi = (merged.length == 1 || merged.length == 3) && a < ai.length;
      if (wantAi) {
        merged.add(ai[a++]);
      } else if (o < others.length) {
        merged.add(others[o++]);
      } else {
        merged.add(ai[a++]);
      }
    }
    return merged;
  }

  /// Le résultat Google Books correspond-il à ce que l'IA a proposé ?
  /// (titre équivalent, ou à défaut même nom de famille d'auteur)
  static bool _looksLikeAiPick(GoogleBook g, String aiTitle, String aiAuthor) {
    final gt = RecoEventsService.normalize(g.title);
    final at = RecoEventsService.normalize(aiTitle);
    if (gt.isNotEmpty && at.isNotEmpty && (gt.contains(at) || at.contains(gt))) {
      return true;
    }
    final tokens = RecoEventsService.normalize(aiAuthor).split(' ');
    final surname = tokens.isEmpty ? '' : tokens.last;
    if (surname.length < 3) return false;
    return RecoEventsService.normalize(g.authorsString).contains(surname);
  }

  /// Enrichit les suggestions dont le livre n'a pas de coverUrl
  /// en cherchant par titre+auteur. Avec un ISBN, CachedBookCover trouve la
  /// couverture tout seul, sans passer par Google Books.
  Future<List<BookSuggestion>> _enrichMissingCovers(
    List<BookSuggestion> suggestions,
  ) async {
    final needsEnrichment = <int, BookSuggestion>{};
    for (int i = 0; i < suggestions.length; i++) {
      final book = suggestions[i].book;
      if (book.coverUrl == null || book.coverUrl!.isEmpty) {
        // Vérifier le cache persistant d'abord
        if (book.isbn != null && book.isbn!.isNotEmpty) {
          final cached = _googleBooksService.getCachedCoverUrl(book.isbn!);
          if (cached != null) {
            suggestions[i] = BookSuggestion(
              book: book.copyWith(coverUrl: cached),
              type: suggestions[i].type,
              reason: suggestions[i].reason,
              score: suggestions[i].score,
              metadata: suggestions[i].metadata,
            );
          }
          continue;
        }
        needsEnrichment[i] = suggestions[i];
      }
    }

    if (needsEnrichment.isEmpty) return suggestions;

    // Lancer les lookups par lots de 2 pour limiter la pression sur l'API
    final entries = needsEnrichment.entries.toList();
    final results = await _batchedWait<GoogleBook?>(
      entries.map((entry) {
        return () {
          final book = entry.value.book;
          if (book.title.isNotEmpty) {
            return _googleBooksService
                .searchByTitleAuthor(book.title, book.author ?? '')
                .then((list) => list.isNotEmpty ? list.first : null);
          }
          return Future.value(null);
        };
      }).toList(),
    );

    for (int i = 0; i < entries.length; i++) {
      final googleBook = results[i];
      if (googleBook?.coverUrl != null) {
        final idx = entries[i].key;
        final s = suggestions[idx];
        suggestions[idx] = BookSuggestion(
          book: s.book.copyWith(coverUrl: googleBook!.coverUrl),
          type: s.type,
          reason: s.reason,
          score: s.score,
          metadata: s.metadata,
        );
      }
    }

    return suggestions;
  }

  /// Suggestions basées sur les livres que les amis lisent
  Future<List<BookSuggestion>> _getSuggestionsFromFriends(
    String userId, {
    int limit = 3,
  }) async {
    try {
      // Récupérer les livres que les amis ont récemment lus/lisent
      final response = await _supabase.rpc('get_friends_popular_books', params: {
        'p_user_id': userId,
        'p_limit': limit,
      });

      if (response == null) return [];

      final books = (response as List).map((item) {
        final book = Book.fromJson(item['book']);
        final friendCount = item['friend_count'] as int;
        final friendNames = (item['friend_names'] as List?)
            ?.map((e) => e.toString())
            .toList() ?? [];

        String reason;
        if (friendCount == 1 && friendNames.isNotEmpty) {
          reason = deviceL10n().suggReasonFriendReads(friendNames.first);
        } else if (friendCount > 1) {
          reason = deviceL10n().suggReasonFriendsReading(friendCount);
        } else {
          reason = deviceL10n().suggReasonPopularFriends;
        }

        return BookSuggestion(
          book: book,
          type: SuggestionType.friendsReading,
          reason: reason,
          score: friendCount / 10.0, // Score basé sur popularité
          metadata: {
            'friend_count': friendCount,
            'friend_names': friendNames,
          },
        );
      }).toList();

      return books;
    } catch (e) {
      debugPrint('Erreur _getSuggestionsFromFriends: $e');
      return [];
    }
  }

  /// Suggestions du même auteur
  Future<List<BookSuggestion>> _getSuggestionsFromSameAuthor(
    String author, {
    required int excludeBookId,
    int limit = 2,
  }) async {
    try {
      final response = await _supabase
          .from('books')
          .select()
          .ilike('author', '%$author%')
          .neq('id', excludeBookId)
          .limit(limit);

      return (response as List).map((item) {
        final book = Book.fromJson(item);
        return BookSuggestion(
          book: book,
          type: SuggestionType.sameAuthor,
          reason: deviceL10n().suggReasonSameAuthor,
          score: 0.8,
        );
      }).toList();
    } catch (e) {
      debugPrint('Erreur _getSuggestionsFromSameAuthor: $e');
      return [];
    }
  }

  /// Autres livres du même auteur ou proches : ceux de LexDay d'abord, Google
  /// Books seulement s'il n'y en a aucun.
  Future<List<BookSuggestion>> _getGoogleBooksSuggestions({
    required Book basedOnBook,
    int limit = 3,
  }) async {
    try {
      // Construire une requête de recherche basée sur le livre
      String query = basedOnBook.title;

      // Ajouter l'auteur si disponible
      if (basedOnBook.author != null && basedOnBook.author!.isNotEmpty) {
        query += ' ${basedOnBook.author}';
      }

      // Filtrer pour éviter le livre exact
      List<GoogleBook> others(List<GoogleBook> books) => books
          .where((gb) =>
              gb.id != basedOnBook.googleId &&
              gb.title.toLowerCase() != basedOnBook.title.toLowerCase())
          .take(limit)
          .toList();

      final author = basedOnBook.author ?? '';
      var filtered = author.isEmpty || author == 'Auteur inconnu'
          ? <GoogleBook>[]
          : others(await BookCatalogService.search(author));
      if (filtered.isEmpty) {
        filtered = others(await _googleBooksService.searchBooks(query));
      }

      return filtered.map((googleBook) {
        return BookSuggestion(
          book: Book.fromGoogleBook(googleBook),
          type: SuggestionType.googleBooks,
          reason: deviceL10n().suggReasonLiked(basedOnBook.title),
          score: 0.7,
          metadata: {
            'based_on_book_id': basedOnBook.id,
            'based_on_title': basedOnBook.title,
          },
        );
      }).toList();
    } catch (e) {
      debugPrint('Erreur _getGoogleBooksSuggestions: $e');
      return [];
    }
  }

  /// Suggestions basées sur l'historique de lecture
  Future<List<BookSuggestion>> _getSuggestionsFromHistory(
    String userId, {
    int limit = 5,
  }) async {
    try {
      // Récupérer les derniers livres terminés
      final finishedBooks = await _supabase
          .from('user_books')
          .select('books(*)')
          .eq('user_id', userId)
          .eq('status', 'finished')
          .order('updated_at', ascending: false)
          .limit(3);

      if ((finishedBooks as List).isEmpty) {
        // Si pas d'historique, retourner des suggestions générales
        return _getTrendingSuggestions(limit: limit);
      }

      // Lancer les recherches par lots de 2 pour limiter la concurrence
      final List<Future<List<BookSuggestion>> Function()> factories = [];

      for (final item in (finishedBooks as List).take(2)) {
        final book = Book.fromJson(item['books']);

        if (book.author != null && book.author!.isNotEmpty) {
          factories.add(() => _getSuggestionsFromSameAuthor(
            book.author!,
            excludeBookId: book.id,
            limit: 1,
          ));
        }

        factories.add(() => _getGoogleBooksSuggestions(
          basedOnBook: book,
          limit: 2,
        ));
      }

      final results = await _batchedWait<List<BookSuggestion>>(factories);
      return results.expand((s) => s).take(limit).toList();
    } catch (e) {
      debugPrint('Erreur _getSuggestionsFromHistory: $e');
      return [];
    }
  }

  /// Suggestions de livres tendances (fallback)
  Future<List<BookSuggestion>> _getTrendingSuggestions({int limit = 5}) async {
    try {
      // Récupérer les livres les plus ajoutés récemment
      final response = await _supabase
          .rpc('get_trending_books', params: {'p_limit': limit});

      if (response == null) return [];

      return (response as List).map((item) {
        final book = Book.fromJson(item['book']);
        final userCount = item['user_count'] as int;

        return BookSuggestion(
          book: book,
          type: SuggestionType.trending,
          reason: deviceL10n().suggReasonUsersAdded(userCount),
          score: userCount / 100.0,
        );
      }).toList();
    } catch (e) {
      debugPrint('Erreur _getTrendingSuggestions: $e');
      return [];
    }
  }

  /// Suggestions basées sur les genres favoris de l'utilisateur
  Future<List<BookSuggestion>> _getSuggestionsFromGenre(
    String userId, {
    int limit = 3,
  }) async {
    try {
      // Récupérer les livres terminés avec leur genre
      final finishedBooks = await _supabase
          .from('user_books')
          .select('books(genre)')
          .eq('user_id', userId)
          .eq('status', 'finished')
          .order('updated_at', ascending: false)
          .limit(20);

      if ((finishedBooks as List).isEmpty) return [];

      // Compter la fréquence de chaque genre
      final genreCounts = <String, int>{};
      for (final item in finishedBooks) {
        final genre = item['books']?['genre'] as String?;
        if (genre != null && genre.isNotEmpty) {
          genreCounts[genre] = (genreCounts[genre] ?? 0) + 1;
        }
      }

      if (genreCounts.isEmpty) return [];

      // Trier les genres par fréquence (les plus lus d'abord)
      final sortedGenres = genreCounts.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));

      // Prendre les 2 genres les plus lus
      final topGenres = sortedGenres.take(2).map((e) => e.key).toList();

      // Livres de ces genres : LexDay d'abord, Google Books à défaut
      final genreSubjects = <MapEntry<String, String>>[];
      for (final genre in topGenres) {
        final subject = _genreToGoogleSubject(genre);
        if (subject != null) {
          genreSubjects.add(MapEntry(genre, subject));
        }
      }

      final googleResults = await _batchedWait<List<GoogleBook>>(
        genreSubjects
            .map((e) => () async {
                  final known = await BookCatalogService.byGenre(e.key);
                  if (known.isNotEmpty) return known..shuffle();
                  return _googleBooksService.searchBooks('subject:${e.value}');
                })
            .toList(),
      );

      List<BookSuggestion> suggestions = [];
      for (int i = 0; i < genreSubjects.length; i++) {
        final genre = genreSubjects[i].key;
        final subject = genreSubjects[i].value;
        final genreSuggestions = googleResults[i]
            .take(limit)
            .map((googleBook) => BookSuggestion(
                  book: Book.fromGoogleBook(googleBook),
                  type: SuggestionType.similarGenre,
                  reason: deviceL10n().suggReasonGenre(genre),
                  score: 0.75,
                  metadata: {'genre': genre, 'subject': subject},
                ))
            .toList();
        suggestions.addAll(genreSuggestions);
      }

      return suggestions.take(limit).toList();
    } catch (e) {
      debugPrint('Erreur _getSuggestionsFromGenre: $e');
      return [];
    }
  }

  /// Suggestions générées par IA (ChatGPT) basées sur l'historique complet
  Future<List<BookSuggestion>> _getSuggestionsFromAI({
    int limit = 3,
  }) async {
    try {
      final response = await _supabase.functions.invoke(
        'ai-suggest-books',
        body: {
          'limit': limit,
          'locale': ui.PlatformDispatcher.instance.locale.languageCode,
        },
      );

      final data = response.data;
      final Map<String, dynamic> parsed;
      if (data is Map<String, dynamic>) {
        parsed = data;
      } else if (data is String) {
        parsed = jsonDecode(data) as Map<String, dynamic>;
      } else {
        return [];
      }

      if (parsed.containsKey('error')) return [];
      aiLimited.value = parsed['limited'] == true;

      final aiSuggestions = parsed['suggestions'] as List<dynamic>? ?? [];

      final validItems = aiSuggestions
          .where((item) => (item['title'] as String? ?? '').isNotEmpty)
          .toList();

      final googleResults = await _batchedWait<List<GoogleBook>>(
        validItems
            .map((item) => () => _googleBooksService.findBook(
                  item['title'] as String? ?? '',
                  item['author'] as String? ?? '',
                ))
            .toList(),
      );

      final List<BookSuggestion> results = [];
      for (int i = 0; i < validItems.length; i++) {
        final item = validItems[i];
        final title = item['title'] as String? ?? '';
        final author = item['author'] as String? ?? '';
        final reason = item['reason'] as String? ?? '';
        final googleBooks = googleResults[i];

        // Introuvable dans tous les catalogues → livre probablement inventé par
        // le modèle : on ne l'affiche pas (avant : carte sans couverture).
        final match = googleBooks.where((g) => _looksLikeAiPick(g, title, author));
        if (match.isNotEmpty) {
          results.add(BookSuggestion(
            book: Book.fromGoogleBook(match.first),
            type: SuggestionType.aiRecommended,
            reason: reason.isNotEmpty ? reason : deviceL10n().suggReasonAI,
            score: 0.85,
            metadata: {'source': 'ai', 'ai_title': title, 'ai_author': author},
          ));
        }
      }

      return results;
    } catch (e) {
      debugPrint('Erreur _getSuggestionsFromAI: $e');
      return [];
    }
  }

  /// Mappe un genre français vers un subject Google Books API
  static String? _genreToGoogleSubject(String genre) {
    const mapping = {
      'Jeunesse': 'juvenile fiction',
      'Young Adult': 'young adult fiction',
      'Science-Fiction': 'science fiction',
      'Fantasy': 'fantasy',
      'Thriller': 'thriller',
      'Policier': 'mystery',
      'Horreur': 'horror',
      'Romance': 'romance',
      'Biographie': 'biography',
      'Histoire': 'history',
      'Historique': 'historical fiction',
      'Philosophie': 'philosophy',
      'Développement personnel': 'self-help',
      'Psychologie': 'psychology',
      'Sciences': 'science',
      'Informatique': 'computers',
      'Technologie': 'technology',
      'Business': 'business',
      'Économie': 'economics',
      'Politique': 'political science',
      'Société': 'social science',
      'Religion': 'religion',
      'Spiritualité': 'spirituality',
      'Bien-être': 'body mind spirit',
      'Art': 'art',
      'Musique': 'music',
      'Cinéma': 'performing arts',
      'Cuisine': 'cooking',
      'Santé': 'health',
      'Voyage': 'travel',
      'Nature': 'nature',
      'Sport': 'sports',
      'Éducation': 'education',
      'BD / Comics': 'comics graphic novels',
      'Manga': 'manga',
      'Poésie': 'poetry',
      'Théâtre': 'drama',
      'Humour': 'humor',
      'Roman littéraire': 'literary fiction',
      'Roman': 'fiction',
      'Non-fiction': 'nonfiction',
    };
    return mapping[genre];
  }

  /// Ajouter un livre suggéré à la bibliothèque
  Future<bool> addSuggestedBookToLibrary(BookSuggestion suggestion) async {
    try {
      final book = suggestion.book;

      // Si le livre n'a pas d'ID (vient de Google Books), l'ajouter d'abord
      if (book.id == 0 && book.googleId != null) {
        // Convertir en GoogleBook puis ajouter
        final googleBook = GoogleBook(
          id: book.googleId!,
          title: book.title,
          authors: book.author != null ? [book.author!] : ['Auteur inconnu'],
          publisher: book.publisher,
          publishedDate: book.publishedDate,
          description: book.description,
          pageCount: book.pageCount,
          coverUrl: book.coverUrl,
          isbns: book.isbn != null ? [book.isbn!] : [],
          language: book.language,
        );

        await _booksService.addBookFromGoogleBooks(googleBook);
      } else if (book.id == 0) {
        // Pas de google_id (saisie IA sans correspondance) → chemin manuel
        await _booksService.addBookManually(
          title: book.title,
          author: book.author ?? '',
          isbn: book.isbn,
          coverUrl: book.coverUrl,
          pageCount: book.pageCount,
          description: book.description,
        );
      } else {
        // Le livre existe déjà dans la DB, juste l'ajouter à user_books
        await _supabase.from('user_books').insert({
          'user_id': _supabase.auth.currentUser!.id,
          'book_id': book.id,
          'status': 'to_read',
        });
      }

      return true;
    } catch (e) {
      debugPrint('Erreur addSuggestedBookToLibrary: $e');
      return false;
    }
  }
}
