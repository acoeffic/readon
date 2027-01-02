// lib/services/google_books_service.dart

import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:ui' show PlatformDispatcher;
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../config/env.dart';
import 'analytics_service.dart';
import 'book_catalog_service.dart';

/// Aucune source de livres ne répond (quota Google Books épuisé et Open
/// Library sans résultat ou injoignable). À distinguer d'une recherche qui a
/// abouti sans rien trouver.
class BookSearchUnavailableException implements Exception {
  const BookSearchUnavailableException();

  @override
  String toString() => 'BookSearchUnavailableException';
}

class GoogleBooksService {
  /// Langue préférée pour restreindre/classer les résultats : langue de
  /// l'appareil si LexDay la gère, sinon anglais.
  static String get preferredLanguage {
    final code = PlatformDispatcher.instance.locale.languageCode;
    const supported = {'fr', 'en', 'es', 'de', 'it', 'pt'};
    return supported.contains(code) ? code : 'en';
  }

  static const String _baseUrl = 'https://www.googleapis.com/books/v1/volumes';
  static String get _apiKey => Env.googleBooksApiKey;

  /// Clé SharedPreferences pour le cache persistant ISBN → coverUrl
  /// Bumped to v4 : purge des entrées polluées par les ISBN erronés du
  /// catalogue des listes recommandées (la couverture d'un AUTRE livre était
  /// cachée sous l'ISBN d'une entrée curated via cacheBook).
  static const String _coverCacheKey = 'google_books_cover_cache_v4';

  /// Cache en mémoire : ISBN → GoogleBook (évite les appels API répétés)
  static final Map<String, GoogleBook> _isbnCache = {};

  /// Cache persistant : ISBN → coverUrl (survit au redémarrage)
  static Map<String, String>? _persistentCoverCache;

  /// --- Rate limiting (serial queue + circuit breaker) ---
  /// Minimum delay between consecutive API calls.
  static const Duration _minCallInterval = Duration(milliseconds: 800);

  /// Maximum number of retries on 5xx errors (with exponential backoff + jitter).
  static const int _maxRetries = 2;

  /// Serial queue: each call waits for the previous one to finish + delay.
  static Future<void> _queue = Future.value();

  /// Random generator for jitter in exponential backoff.
  static final Random _random = Random();

  /// --- Circuit breaker ---
  /// After [_circuitBreakerThreshold] consecutive 5xx errors, the circuit
  /// "opens" and all subsequent calls immediately return a synthetic 503
  /// for [_circuitBreakerCooldown] duration. This prevents hammering a
  /// rate-limited or down API.
  static const int _circuitBreakerThreshold = 5;
  static const Duration _circuitBreakerCooldown = Duration(minutes: 2);
  static int _consecutive5xxCount = 0;
  static DateTime? _circuitOpenUntil;

  /// --- Quota ---
  /// Le quota Google Books est journalier (remis à zéro à minuit, heure du
  /// Pacifique). Après un 429, on cesse d'appeler Google pendant ce délai :
  /// les recherches passent tout de suite par Open Library.
  static const Duration _quotaCooldown = Duration(minutes: 5);
  static DateTime? _quotaExceededUntil;

  static bool get _isQuotaExceeded =>
      _quotaExceededUntil != null &&
      DateTime.now().isBefore(_quotaExceededUntil!);

  /// Remet à zéro l'état partagé (disjoncteur, quota, cache de recherche).
  @visibleForTesting
  static void resetForTest() {
    _circuitOpenUntil = null;
    _consecutive5xxCount = 0;
    _quotaExceededUntil = null;
    _searchCache.clear();
    _catalogOnly.clear();
  }

  /// Public getter to check if the API is currently unavailable.
  static bool get isCircuitOpen => _isCircuitOpen;

  /// Returns true if the circuit breaker is currently open (API calls blocked).
  static bool get _isCircuitOpen {
    if (_isQuotaExceeded) return true;
    if (_circuitOpenUntil == null) return false;
    if (DateTime.now().isAfter(_circuitOpenUntil!)) {
      // Cooldown expired — close the circuit, reset counter
      _circuitOpenUntil = null;
      _consecutive5xxCount = 0;
      debugPrint('Google Books API: circuit breaker fermé, reprise des appels');
      return false;
    }
    return true;
  }

  /// Waits if needed to respect rate limiting, then executes an HTTP GET
  /// with retry + exponential backoff on 5xx errors.
  /// Also exposed publicly for use by CachedBookCover widget.
  static Future<http.Response> throttledGet(Uri uri, {Map<String, String>? headers}) {
    // If circuit breaker is open, return immediately without queuing
    if (_isCircuitOpen) {
      return Future.value(http.Response('Service Unavailable', 503));
    }

    final completer = Completer<http.Response>();

    // Chain onto the queue — each call runs only after the previous completes
    _queue = _queue.then((_) async {
      try {
        // Re-check circuit breaker (may have opened while waiting in queue)
        if (_isCircuitOpen) {
          completer.complete(http.Response('Service Unavailable', 503));
          return;
        }
        final response = await _executeWithRetry(uri, headers: headers);
        completer.complete(response);
      } catch (e) {
        completer.completeError(e);
      }
      // Enforce minimum interval before the next queued call can start
      await Future.delayed(_minCallInterval);
    });

    return completer.future;
  }

  /// --- Voie rapide pour les recherches interactives ---
  /// Bypasse la file sérialisée (réservée aux appels d'arrière-plan comme
  /// les couvertures) mais respecte le circuit breaker et le retry.
  /// À réserver aux actions utilisateur déjà debouncées.
  static Future<http.Response> _fastGet(Uri uri) {
    if (_isCircuitOpen) {
      return Future.value(http.Response('Service Unavailable', 503));
    }
    return _executeWithRetry(uri);
  }

  /// Restreint la réponse de l'API aux seuls champs parsés par
  /// [GoogleBook.fromJson] — réponse ~3-5x plus légère, parsing plus rapide.
  static const String _searchFields =
      'items(id,volumeInfo(title,authors,publisher,publishedDate,description,'
      'pageCount,imageLinks,industryIdentifiers,language,categories))';

  /// Execute a GET request with retry + exponential backoff on 5xx errors.
  static Future<http.Response> _executeWithRetry(Uri uri, {Map<String, String>? headers}) async {
    for (int attempt = 0; attempt <= _maxRetries; attempt++) {
      final response = await http
          .get(uri, headers: headers)
          .timeout(const Duration(seconds: 12));
      if (response.statusCode == 429) {
        _quotaExceededUntil = DateTime.now().add(_quotaCooldown);
        AnalyticsService()
            .reportError('google_books_quota', 'HTTP 429 (quota Google Books)');
        return response;
      }
      if (response.statusCode < 500) {
        // Success — reset circuit breaker counter
        _consecutive5xxCount = 0;
        return response;
      }
      if (attempt == _maxRetries) {
        // All retries exhausted — increment circuit breaker counter
        _consecutive5xxCount++;
        if (_consecutive5xxCount >= _circuitBreakerThreshold) {
          _circuitOpenUntil = DateTime.now().add(_circuitBreakerCooldown);
          debugPrint(
            'Google Books API: circuit breaker OUVERT — '
            '$_consecutive5xxCount erreurs consécutives, '
            'pause de ${_circuitBreakerCooldown.inSeconds}s',
          );
        }
        return response;
      }
      // Exponential backoff with jitter: base 1s/2s + random 0-500ms
      final baseMs = 1000 * (1 << attempt);
      final jitterMs = _random.nextInt(500);
      final delay = Duration(milliseconds: baseMs + jitterMs);
      debugPrint(
        'Google Books API ${response.statusCode} — retry ${attempt + 1}/$_maxRetries in ${delay.inMilliseconds}ms',
      );
      await Future.delayed(delay);
    }
    // Should never reach here, but just in case:
    return http.get(uri, headers: headers);
  }

  /// Charge le cache persistant depuis SharedPreferences
  static Future<void> loadPersistentCache() async {
    if (_persistentCoverCache != null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_coverCacheKey);
      if (raw != null) {
        final decoded = jsonDecode(raw) as Map<String, dynamic>;
        _persistentCoverCache = decoded.map((k, v) => MapEntry(k, v as String));
      } else {
        _persistentCoverCache = {};
      }
    } catch (e) {
      debugPrint('Erreur chargement cache couvertures: $e');
      _persistentCoverCache = {};
    }
  }

  /// Sauvegarde le cache persistant
  static Future<void> _savePersistentCache() async {
    if (_persistentCoverCache == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_coverCacheKey, jsonEncode(_persistentCoverCache));
    } catch (e) {
      debugPrint('Erreur sauvegarde cache couvertures: $e');
    }
  }

  /// Retourne la coverUrl en cache pour un ISBN (persistant), ou null
  String? getCachedCoverUrl(String isbn) {
    return _persistentCoverCache?[isbn];
  }

  /// Vide le cache (utile pour les tests ou un refresh forcé)
  static void clearCache() {
    _isbnCache.clear();
    _searchCache.clear();
    _catalogOnly.clear();
    _persistentCoverCache?.clear();
    _savePersistentCache();
  }

  /// Rechercher des livres via Google Books API (1 seul appel).
  /// [fast] : bypasse la file d'attente sérialisée (recherche interactive).
  Future<List<GoogleBook>> searchBooks(String query,
      {bool langRestrict = false, bool fast = false, int maxResults = 10}) async {
    return await _fetchBooks(query,
            langRestrict: langRestrict, fast: fast, maxResults: maxResults) ??
        [];
  }

  /// Comme [searchBooks], mais renvoie null si Google n'a pas répondu (quota,
  /// panne, réseau) au lieu de le confondre avec « aucun résultat ».
  Future<List<GoogleBook>?> _fetchBooks(String query,
      {bool langRestrict = false, bool fast = false, int maxResults = 10}) async {
    try {
      final langParam = langRestrict ? '&langRestrict=$preferredLanguage' : '';
      final uri = Uri.parse(
          '$_baseUrl?q=${Uri.encodeComponent(query)}&maxResults=$maxResults$langParam'
          // printType=books : exclut les magazines/revues que Google Books
          // remonte sinon pour un nom d'auteur peu connu (retour 14/12/2026 :
          // « des papiers et des publications à la place de bouquins »).
          '&printType=books'
          '&fields=${Uri.encodeComponent(_searchFields)}&key=$_apiKey');
      final response = await (fast ? _fastGet(uri) : throttledGet(uri));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final items = data['items'] as List<dynamic>?;

        if (items == null || items.isEmpty) return [];
        return items.map((item) => GoogleBook.fromJson(item)).toList();
      } else {
        debugPrint('Erreur Google Books API: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      debugPrint('Erreur searchBooks: $e');
      return null;
    }
  }

  /// Rechercher par ISBN (1 appel, pas de restriction de langue).
  /// Les résultats sont cachés en mémoire et la coverUrl est persistée sur disque.
  /// [catalog] : cherche d'abord parmi les livres déjà dans LexDay. À couper
  /// pour compléter un livre de la base avec des données de Google.
  Future<GoogleBook?> searchByISBN(String isbn, {bool catalog = true}) async {
    final clean = isbn.replaceAll(RegExp(r'[\s-]'), '');
    // Vérifier le cache mémoire d'abord
    if (_isbnCache.containsKey(clean)) return _isbnCache[clean];
    if (_isbnCache.containsKey(isbn)) return _isbnCache[isbn];

    if (catalog) {
      final known = await BookCatalogService.byIsbn(clean);
      if (known != null) return _isbnCache[clean] = known;
    }

    final normIsbn = _normalizeIsbn(clean);

    // Google Books `isbn:` est une recherche plein texte (pas un lookup
    // exact) : on prend le premier résultat dont la liste d'ISBN contient
    // vraiment celui demandé. Voie rapide (hors file d'arrière-plan, qui
    // pouvait être bloquée par le circuit breaker des couvertures).
    GoogleBook? pick(List<dynamic>? items) {
      if (items == null) return null;
      for (final item in items) {
        final book = GoogleBook.fromJson(item as Map<String, dynamic>);
        if (book.isbns.any((b) => _normalizeIsbn(b) == normIsbn)) return book;
      }
      return null;
    }

    Future<GoogleBook?> query(String q) async {
      try {
        final uri = Uri.parse(
            '$_baseUrl?q=${Uri.encodeQueryComponent(q)}&maxResults=10&key=$_apiKey');
        final response = await _fastGet(uri);
        if (response.statusCode != 200) return null;
        final data = jsonDecode(response.body);
        return pick(data['items'] as List<dynamic>?);
      } catch (e) {
        debugPrint('searchByISBN query "$q" error: $e');
        return null;
      }
    }

    GoogleBook? found = await query('isbn:$clean');
    // Repli 1 : requête brute sur l'ISBN (index texte différent)
    found ??= await query(clean);
    // Repli 2 : Open Library → titre/auteur → Google Books (re-vérifié par ISBN)
    found ??= await _searchByIsbnViaOpenLibrary(clean, normIsbn, pick);

    if (found != null) {
      _isbnCache[clean] = found;
      _persistCoverUrl(clean, found.coverUrl);
    } else {
      debugPrint('searchByISBN: introuvable pour $clean');
    }
    return found;
  }

  Future<GoogleBook?> _searchByIsbnViaOpenLibrary(
    String isbn,
    String normIsbn,
    GoogleBook? Function(List<dynamic>?) pick,
  ) async {
    try {
      final r = await http
          .get(Uri.parse(
              'https://openlibrary.org/api/books?bibkeys=ISBN:$isbn&format=json&jscmd=data'))
          .timeout(const Duration(seconds: 10));
      if (r.statusCode != 200) return null;
      final json = jsonDecode(r.body) as Map<String, dynamic>;
      final entry = json['ISBN:$isbn'] as Map<String, dynamic>?;
      if (entry == null) return null;
      final title = (entry['title'] as String?)?.trim();
      if (title == null || title.isEmpty) return null;
      final authors = (entry['authors'] as List<dynamic>?)
              ?.map((a) => (a as Map)['name'] as String?)
              .whereType<String>()
              .toList() ??
          const <String>[];

      // Google au repos (quota, panne) : la fiche Open Library suffit.
      if (_isCircuitOpen) {
        final key = (entry['key'] as String?)?.split('/').last;
        return GoogleBook(
          id: key == null ? '' : '${GoogleBook._openLibraryPrefix}$key',
          title: title,
          authors: authors.isEmpty ? ['Auteur inconnu'] : authors,
          pageCount: (entry['number_of_pages'] as num?)?.toInt(),
          coverUrl: (entry['cover'] as Map?)?['large'] as String?,
          isbns: [isbn],
        );
      }

      // Même édition si possible, sinon le meilleur candidat titre+auteur.
      final q = authors.isEmpty
          ? 'intitle:"$title"'
          : 'intitle:"$title" inauthor:"${authors.first}"';
      final uri = Uri.parse(
          '$_baseUrl?q=${Uri.encodeQueryComponent(q)}&maxResults=10&key=$_apiKey');
      final resp = await _fastGet(uri);
      if (resp.statusCode != 200) return null;
      final items = jsonDecode(resp.body)['items'] as List<dynamic>?;
      final exact = pick(items);
      if (exact != null) return exact;
      if (items == null || items.isEmpty) return null;
      // Pas la même édition : on renvoie quand même le livre (titre+auteur
      // concordants), l'utilisateur confirme sur la fiche.
      return GoogleBook.fromJson(items.first as Map<String, dynamic>);
    } catch (e) {
      debugPrint('searchByISBN OpenLibrary error: $e');
      return null;
    }
  }

  /// Normalize an ISBN for comparison: strip hyphens/spaces, lowercase X.
  static String _normalizeIsbn(String isbn) =>
      isbn.replaceAll(RegExp(r'[\s-]'), '').toLowerCase();

  /// Met en cache un GoogleBook pour un ISBN donné (utile après un fallback).
  void cacheBook(String isbn, GoogleBook book) {
    _isbnCache[isbn] = book;
    _persistCoverUrl(isbn, book.coverUrl);
  }

  /// Persiste la coverUrl sur disque
  void _persistCoverUrl(String isbn, String? coverUrl) {
    if (coverUrl == null || _persistentCoverCache == null) return;
    _persistentCoverCache![isbn] = coverUrl;
    _savePersistentCache();
  }

  /// Rechercher par titre et auteur : livres déjà dans LexDay, puis Google
  /// (1 appel). [catalog] : voir [searchByISBN].
  Future<List<GoogleBook>> searchByTitleAuthor(String title, String author,
      {bool catalog = true}) async {
    if (catalog) {
      final known = await BookCatalogService.search('$title $author');
      if (known.isNotEmpty) return known;
    }
    final query = 'intitle:$title+inauthor:$author';
    return searchBooks(query);
  }

  /// Retrouve un livre précis sans consommer le quota si possible : LexDay,
  /// Open Library, puis Google en dernier.
  Future<List<GoogleBook>> findBook(String title, String author) async {
    final known = await BookCatalogService.search('$title $author');
    if (known.isNotEmpty) return known;

    final t = _normalize(title);
    final surname = _normalize(author).split(' ').last;
    final open = (await _searchOpenLibrary('$title $author')).where((b) {
      final bt = _normalize(b.title);
      return bt.isNotEmpty &&
          (bt.startsWith(t) || t.startsWith(bt)) &&
          _normalize(b.authorsString).contains(surname);
    }).toList();
    if (open.isNotEmpty) return open;

    return searchByTitleAuthor(title, author, catalog: false);
  }

  /// --- Recherche interactive : cache mémoire des requêtes ---
  static final Map<String, List<GoogleBook>> _searchCache = {};
  static const int _searchCacheMax = 40;

  /// Recherches servies par les seuls livres de LexDay, sans appel à Google.
  static final Set<String> _catalogOnly = {};

  /// Vrai si [query] n'a été cherchée que dans LexDay : proposer alors
  /// [searchBooksRanked] avec `everywhere: true`.
  static bool canSearchFurther(String query) =>
      _catalogOnly.contains(query.trim().toLowerCase());

  /// Livres d'un même auteur à partir desquels LexDay suffit.
  static const int _enoughByAuthor = 5;

  static bool _isCatalogEnough(String query, List<GoogleBook> books) {
    if (isTitleFound(query, books)) return true;
    final q = _normalize(query);
    return q.length >= 4 &&
        books.where((b) => _normalize(b.authorsString).contains(q)).length >=
            _enoughByAuthor;
  }

  /// Recherche interactive. Les livres déjà dans LexDay répondent seuls s'ils
  /// contiennent le titre cherché, sauf si [everywhere] est vrai.
  ///
  /// Sinon Google, en deux temps pour ménager le quota journalier : d'abord
  /// 2 requêtes en parallèle (titre FR, brute FR), puis 2 autres
  /// (titre toutes langues, auteur) seulement si le titre cherché n'est pas
  /// déjà trouvé. Fusion, déduplication, tri par pertinence, cache mémoire.
  ///
  /// Si Google ne répond pas, repli sur Open Library. Lève
  /// [BookSearchUnavailableException] si cette source ne donne rien non plus.
  Future<List<GoogleBook>> searchBooksRanked(String query,
      {bool everywhere = false}) async {
    final q = query.trim();
    if (q.isEmpty) return [];

    final cacheKey = q.toLowerCase();
    final cached = _searchCache[cacheKey];
    if (cached != null && !(everywhere && _catalogOnly.contains(cacheKey))) {
      return cached;
    }

    final known = await BookCatalogService.search(q);
    if (!everywhere && _isCatalogEnough(q, known)) {
      _catalogOnly.add(cacheKey);
      return _remember(cacheKey, mergeAndRank(known, const [], query: q));
    }

    // Google Books indexe le texte intégral : « un coup de hache » sans
    // guillemets matche des dictionnaires numérisés du XIXe qui contiennent
    // ces mots. Et `intitle:un coup de hache` n'applique intitle qu'au 1er
    // mot. D'où ces requêtes (1 et 3 d'abord, 2 et 4 si besoin) :
    //  1. phrase exacte dans le titre, FR  → le bon livre en tête
    //  2. phrase exacte dans le titre, toutes langues
    //  3. requête brute FR → tolère un dernier mot incomplet pendant la frappe
    //  4. phrase exacte dans l'auteur → beaucoup tapent le nom de l'auteur
    //     (« Mounir Laggoune ») : sans ça, la requête brute plein texte
    //     renvoie des articles qui *citent* l'auteur plutôt que ses livres.
    final phrase = q.replaceAll('"', '');
    final first = await Future.wait([
      _fetchBooks('intitle:"$phrase"', langRestrict: true, fast: true),
      _fetchBooks(q, langRestrict: true, fast: true),
    ]);
    final titleMatches = first[0] ?? const <GoogleBook>[];
    final rawMatches = first[1] ?? const <GoogleBook>[];

    var second = const <List<GoogleBook>?>[];
    if (!isTitleFound(q, [...titleMatches, ...rawMatches])) {
      second = await Future.wait([
        _fetchBooks('intitle:"$phrase"', fast: true),
        _fetchBooks('inauthor:"$phrase"', fast: true),
      ]);
    }

    final merged = mergeAndRank(
        [...known, ...titleMatches, for (final r in second) ...?r], rawMatches,
        query: q);

    final incomplete = [...first, ...second].contains(null);
    final googleFailed = first.every((r) => r == null);
    if (incomplete && (merged.isEmpty || googleFailed)) {
      final fallback =
          mergeAndRank(known, await _searchOpenLibrary(q), query: q);
      if (fallback.isEmpty) throw const BookSearchUnavailableException();
      return fallback;
    }

    // Une réponse partielle n'est pas mise en cache : on réessaiera.
    if (merged.isNotEmpty && !incomplete) {
      _catalogOnly.remove(cacheKey);
      _remember(cacheKey, merged);
    }
    return merged;
  }

  static List<GoogleBook> _remember(String key, List<GoogleBook> books) {
    _searchCache[key] = books;
    if (_searchCache.length > _searchCacheMax) {
      _searchCache.remove(_searchCache.keys.first);
    }
    return books;
  }

  /// Vrai si [results] contient déjà le titre cherché. Faux dès qu'un auteur
  /// correspond à la requête : c'est alors sans doute un nom d'auteur, et il
  /// faut la requête `inauthor`.
  @visibleForTesting
  static bool isTitleFound(String query, List<GoogleBook> results) {
    final q = _normalize(query);
    if (q.isEmpty) return false;
    if (results.any((b) => _normalize(b.authors.join(' ')).contains(q))) {
      return false;
    }
    return results.any((b) => _normalize(b.title).startsWith(q));
  }

  static const _openLibraryLanguages = {
    'fre': 'fr',
    'eng': 'en',
    'spa': 'es',
    'ger': 'de',
    'ita': 'it',
    'por': 'pt',
  };

  /// Source de secours, sans clé ni quota journalier.
  Future<List<GoogleBook>> _searchOpenLibrary(String query) async {
    try {
      final uri = Uri.https('openlibrary.org', '/search.json', {
        'q': query,
        'limit': '20',
        // Fait remonter l'édition dans la langue du lecteur.
        'lang': preferredLanguage,
        'fields': 'key,title,author_name,cover_i,number_of_pages_median,'
            'editions,editions.title,editions.isbn,editions.cover_i,'
            'editions.language,editions.publisher',
      });
      final response = await http.get(uri).timeout(const Duration(seconds: 10));
      if (response.statusCode != 200) return [];
      final data =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      final docs = data['docs'] as List<dynamic>? ?? const [];
      final books = docs
          .map((d) => GoogleBook.fromOpenLibrary(d as Map<String, dynamic>))
          .whereType<GoogleBook>()
          .where((b) => _matchesQuery(query, b))
          .toList();
      return mergeAndRank(books, const [], query: query);
    } catch (e) {
      debugPrint('Erreur recherche Open Library: $e');
      return [];
    }
  }

  /// Open Library cherche aussi dans les sujets et les sommaires : on exige
  /// qu'au moins la moitié des mots soient dans le titre ou l'auteur.
  static bool _matchesQuery(String query, GoogleBook book) {
    final all = _normalize(query).split(' ');
    final long = all.where((w) => w.length >= 3).toList();
    final words = long.isEmpty ? all : long;
    final text = _normalize('${book.title} ${book.authorsString}');
    final hits = words.where(text.contains).length;
    return hits * 2 >= words.length;
  }

  /// Fusionne deux listes de résultats, déduplique (id Google, ISBN,
  /// titre+auteur normalisé) et trie par pertinence.
  static List<GoogleBook> mergeAndRank(
      List<GoogleBook> primary, List<GoogleBook> secondary,
      {String? query}) {
    final seen = <String>{};
    final all = <GoogleBook>[];

    void addIfNew(GoogleBook book) {
      if (seen.contains(book.id)) return;
      for (final isbn in book.isbns) {
        if (seen.contains(isbn)) return;
      }
      final key =
          '${book.title.toLowerCase().trim()}|${book.authorsString.toLowerCase().trim()}';
      if (seen.contains(key)) return;

      seen.add(book.id);
      seen.addAll(book.isbns);
      seen.add(key);
      all.add(book);
    }

    for (final book in primary) {
      addIfNew(book);
    }
    for (final book in secondary) {
      addIfNew(book);
    }

    all.sort(
        (a, b) => relevanceScore(b, query: query)
            .compareTo(relevanceScore(a, query: query)));
    return all;
  }

  /// Minuscules, sans accents ni ponctuation, espaces réduits.
  static String _normalize(String s) {
    const from = 'àâäáãåçéèêëíìîïñóòôöõúùûüýÿœæ';
    const to = 'aaaaaaceeeeiiiinooooouuuuyyoa';
    final sb = StringBuffer();
    for (final ch in s.toLowerCase().runes) {
      final c = String.fromCharCode(ch);
      final i = from.indexOf(c);
      if (i >= 0) {
        sb.write(to[i]);
      } else if (RegExp(r'[a-z0-9 ]').hasMatch(c)) {
        sb.write(c);
      } else {
        sb.write(' ');
      }
    }
    return sb.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  /// Score de pertinence : plus c'est haut, plus c'est pertinent.
  /// [query] permet de booster les correspondances de titre exactes.
  static int relevanceScore(GoogleBook book, {String? query}) {
    int score = 0;

    // Correspondance du titre avec la requête tapée
    if (query != null && query.isNotEmpty) {
      final title = _normalize(book.title);
      final q = _normalize(query);
      final authors = _normalize(book.authors.join(' '));
      // Recherche par nom d'auteur : le livre de l'auteur doit passer devant
      // un titre qui contiendrait ces mots par hasard.
      if (q.length >= 3 && authors.contains(q)) {
        score += 8;
      }
      if (title == q) {
        score += 10;
      } else if (title.startsWith(q)) {
        score += 7;
      } else if (title.contains(q)) {
        score += 4;
      } else {
        // Proportion des mots de la requête présents dans le titre
        // (tolère un dernier mot incomplet pendant la frappe).
        final words = q.split(' ').where((w) => w.length >= 2).toList();
        if (words.isNotEmpty) {
          final hits = words.where((w) => title.contains(w)).length;
          score += (4 * hits / words.length).round();
        }
      }
    }

    // Vieux scans plein texte (dictionnaires, journaux du XIXe) : pénalité
    final year = int.tryParse((book.publishedDate ?? '').split('-').first);
    if (year != null && year < 1950) {
      score -= 4;
    }
    if (book.isbns.isEmpty) {
      score -= 2;
    }

    if (book.language == preferredLanguage) {
      score += 5;
    }
    if (book.coverUrl != null && !book.coverUrl!.contains('openlibrary')) {
      score += 3;
    }
    if (book.authors.isNotEmpty && book.authors.first != 'Auteur inconnu') {
      score += 2;
    }
    if (book.pageCount != null && book.pageCount! > 0) {
      score += 1;
    }
    if (book.description != null && book.description!.isNotEmpty) {
      score += 1;
    }
    if (book.isbns.isNotEmpty) {
      score += 1;
    }
    return score;
  }

  /// Tous les livres d'un auteur : requête inauthor stricte, 40 résultats
  /// par langue, en parallèle via la voie rapide, filtrés pour ne garder que
  /// les livres dont l'auteur correspond vraiment (inauthor est flou).
  Future<List<GoogleBook>> searchBooksByAuthor(String author) async {
    final a = author.trim();
    if (a.isEmpty) return [];

    final cacheKey = 'inauthor:${a.toLowerCase()}';
    final cached = _searchCache[cacheKey];
    if (cached != null) return cached;

    final query = 'inauthor:"$a"';
    final results = await Future.wait([
      searchBooks(query, langRestrict: true, fast: true, maxResults: 40),
      searchBooks(query, fast: true, maxResults: 40),
    ]);

    final folded = foldForCompare(a);
    final merged = mergeAndRank(results[0], results[1])
        .where((book) => book.authors
            .any((name) => foldForCompare(name).contains(folded)))
        .toList();

    if (merged.isNotEmpty) {
      _searchCache[cacheKey] = merged;
      if (_searchCache.length > _searchCacheMax) {
        _searchCache.remove(_searchCache.keys.first);
      }
    }
    return merged;
  }

  /// Détecte si [query] est vraisemblablement un nom d'auteur au vu des
  /// [results] : retourne le nom d'auteur (forme d'affichage) le plus
  /// fréquent qui correspond à la requête, s'il signe au moins 3 résultats.
  static String? detectAuthorQuery(String query, List<GoogleBook> results) {
    final q = foldForCompare(query.trim());
    if (q.length < 3 || results.isEmpty) return null;

    final counts = <String, int>{};
    final displayNames = <String, String>{};

    for (final book in results) {
      for (final author in book.authors) {
        if (author == 'Auteur inconnu') continue;
        final folded = foldForCompare(author);
        if (folded.contains(q) || q.contains(folded)) {
          counts[folded] = (counts[folded] ?? 0) + 1;
          displayNames[folded] ??= author;
        }
      }
    }

    if (counts.isEmpty) return null;
    final best =
        counts.entries.reduce((a, b) => a.value >= b.value ? a : b);
    if (best.value < 3) return null;
    return displayNames[best.key];
  }

  /// Normalisation pour comparaison : minuscules + accents repliés.
  static String foldForCompare(String input) {
    var out = input.toLowerCase();
    const accents = {
      'à': 'a', 'â': 'a', 'ä': 'a', 'á': 'a', 'ã': 'a', 'å': 'a',
      'ç': 'c',
      'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e',
      'î': 'i', 'ï': 'i', 'í': 'i', 'ì': 'i',
      'ô': 'o', 'ö': 'o', 'ó': 'o', 'ò': 'o', 'õ': 'o',
      'ù': 'u', 'û': 'u', 'ü': 'u', 'ú': 'u',
      'ÿ': 'y', 'ñ': 'n', 'œ': 'oe', 'æ': 'ae',
    };
    accents.forEach((k, v) => out = out.replaceAll(k, v));
    return out;
  }
}

class GoogleBook {
  final String id;
  final String title;
  final List<String> authors;
  final String? publisher;
  final String? publishedDate;
  final String? description;
  final int? pageCount;
  final String? coverUrl;
  final List<String> isbns;
  final String? language;
  final List<String> categories;

  GoogleBook({
    required this.id,
    required this.title,
    required this.authors,
    this.publisher,
    this.publishedDate,
    this.description,
    this.pageCount,
    this.coverUrl,
    required this.isbns,
    this.language,
    this.categories = const [],
  });

  /// Résultat de la recherche Open Library, ou null s'il est inexploitable.
  static GoogleBook? fromOpenLibrary(Map<String, dynamic> doc) {
    final key = (doc['key'] as String?)?.split('/').last;
    final editions = (doc['editions'] as Map<String, dynamic>?)?['docs'] as List?;
    final edition = editions == null || editions.isEmpty
        ? const <String, dynamic>{}
        : editions.first as Map<String, dynamic>;
    final title = (edition['title'] ?? doc['title']) as String?;
    if (key == null || key.isEmpty || title == null || title.isEmpty) {
      return null;
    }
    List<String> strings(Object? v) =>
        v is List ? v.whereType<String>().toList() : const [];

    final authors = strings(doc['author_name']);
    final cover = edition['cover_i'] ?? doc['cover_i'];
    final languages = strings(edition['language']);
    return GoogleBook(
      id: '$_openLibraryPrefix$key',
      title: title,
      authors: authors.isEmpty ? ['Auteur inconnu'] : authors,
      publisher: strings(edition['publisher']).firstOrNull,
      pageCount: (doc['number_of_pages_median'] as num?)?.toInt(),
      coverUrl: cover == null
          ? null
          : 'https://covers.openlibrary.org/b/id/$cover-L.jpg',
      isbns: strings(edition['isbn']),
      language: languages.isEmpty
          ? null
          : GoogleBooksService._openLibraryLanguages[languages.first],
    );
  }

  static const _openLibraryPrefix = 'ol-';

  /// Identifiant Google Books réel, ou null pour un livre venu d'ailleurs
  /// (saisie manuelle, Open Library, entrée provisoire d'une liste). C'est lui, et non [id], qu'il faut
  /// enregistrer en base ou utiliser pour une couverture Google.
  String? get googleVolumeId =>
      id.isEmpty || _notGoogle.hasMatch(id) ? null : id;

  static final _notGoogle =
      RegExp(r'^(ol-OL\d+[A-Z]|(ol|none|cached)-[\dXx-]{10,})$');

  factory GoogleBook.fromJson(Map<String, dynamic> json) {
    final volumeInfo = json['volumeInfo'] as Map<String, dynamic>? ?? {};
    
    // Extract ISBNs — only keep ISBN_10 and ISBN_13 types.
    // Google Books also returns OTHER identifiers (OCLC, library catalog
    // numbers like "UCSC:32106009590941") which are NOT valid ISBNs and
    // break cover lookups downstream.
    final identifiers = volumeInfo['industryIdentifiers'] as List<dynamic>?;
    final isbns = identifiers
            ?.where((id) {
              final type = id['type'] as String? ?? '';
              return type == 'ISBN_10' || type == 'ISBN_13';
            })
            .map((id) => id['identifier'] as String)
            .toList() ??
        [];
    
    // Extract cover image
    final imageLinks = volumeInfo['imageLinks'] as Map<String, dynamic>?;
    String? coverUrl;
    if (imageLinks != null) {
      // Prefer larger images
      coverUrl = imageLinks['extraLarge'] ??
                 imageLinks['large'] ??
                 imageLinks['medium'] ??
                 imageLinks['small'] ??
                 imageLinks['thumbnail'] ??
                 imageLinks['smallThumbnail'];

      // Replace http with https for security
      if (coverUrl != null && coverUrl.startsWith('http:')) {
        coverUrl = coverUrl.replaceFirst('http:', 'https:');
      }
    }

    // NOTE: Open Library fallback removed — CoverUrlService handles fallback
    // chain at display time (Google Books API → Open Library → placeholder).
    
    // Extract categories
    final categories = (volumeInfo['categories'] as List<dynamic>?)
        ?.map((c) => c as String)
        .toList() ?? [];

    return GoogleBook(
      id: json['id'] as String,
      title: volumeInfo['title'] as String? ?? 'Titre inconnu',
      authors: (volumeInfo['authors'] as List<dynamic>?)
          ?.map((a) => a as String)
          .toList() ?? ['Auteur inconnu'],
      publisher: volumeInfo['publisher'] as String?,
      publishedDate: volumeInfo['publishedDate'] as String?,
      description: volumeInfo['description'] as String?,
      pageCount: volumeInfo['pageCount'] as int?,
      coverUrl: coverUrl,
      isbns: isbns,
      language: volumeInfo['language'] as String?,
      categories: categories,
    );
  }
  
  String get authorsString => authors.join(', ');

  /// Retourne le genre mappé depuis les catégories Google Books
  String? get genre {
    if (categories.isEmpty) return null;
    // Joindre toutes les catégories pour chercher les mots-clés
    final raw = categories.join(' / ').toLowerCase();
    return mapGoogleBooksCategory(raw);
  }

  String? get isbn13 {
    if (isbns.isEmpty) return null;
    // Prefer ISBN-13 (13 digits).
    final isbn13Match = isbns.cast<String?>().firstWhere(
      (isbn) => isbn != null && isbn.length == 13 && RegExp(r'^\d{13}$').hasMatch(isbn),
      orElse: () => null,
    );
    if (isbn13Match != null) return isbn13Match;
    // Fall back to ISBN-10 (9 digits + check digit which may be X).
    final isbn10Match = isbns.cast<String?>().firstWhere(
      (isbn) => isbn != null && isbn.length == 10 && RegExp(r'^\d{9}[\dXx]$').hasMatch(isbn),
      orElse: () => null,
    );
    return isbn10Match;
  }
}

/// Mappe une catégorie brute Google Books vers un genre lisible en français.
/// Les catégories Google Books sont en anglais ou en français, souvent sous forme
/// "Category / Subcategory / Detail" (ex: "Fiction / Science Fiction / General").
/// L'ordre des vérifications est important : les plus spécifiques d'abord.
String? mapGoogleBooksCategory(String raw) {
  final lower = raw.toLowerCase();

  // --- Science-Fiction & Fantasy ---
  if (lower.contains('science fiction') || lower.contains('science-fiction')) return 'Science-Fiction';
  if (lower.contains('fantasy')) return 'Fantasy';
  if (lower.contains('dystopi')) return 'Science-Fiction'; // dystopia, dystopian
  if (lower.contains('space opera') || lower.contains('cyberpunk') || lower.contains('steampunk') ||
      lower.contains('post-apocalyptic') || lower.contains('postapocalyptic')) return 'Science-Fiction';

  // --- Policier / Thriller / Suspense ---
  if (lower.contains('thriller')) return 'Thriller';
  if (lower.contains('suspense')) return 'Thriller';
  if (lower.contains('espionage') || lower.contains('espionnage')) return 'Thriller';
  if (lower.contains('mystery') || lower.contains('mystère')) return 'Policier';
  if (lower.contains('detective') || lower.contains('détective')) return 'Policier';
  if (lower.contains('crime')) return 'Policier';
  if (lower.contains('true crime')) return 'Policier';
  if (lower.contains('polar')) return 'Policier';
  if (lower.contains('policier')) return 'Policier';
  if (lower.contains('enquête')) return 'Policier';
  if (lower.contains('whodunit')) return 'Policier';

  // --- Horreur ---
  if (lower.contains('horror') || lower.contains('horreur')) return 'Horreur';
  if (lower.contains('ghost') || lower.contains('fantôme')) return 'Horreur';
  if (lower.contains('occult') || lower.contains('occulte')) return 'Horreur';
  if (lower.contains('épouvante')) return 'Horreur';
  if (lower.contains('vampire') || lower.contains('zombie') || lower.contains('werewolf') ||
      lower.contains('loup-garou')) return 'Horreur';

  // --- Romance ---
  if (lower.contains('romance')) return 'Romance';
  if (lower.contains('erotica') || lower.contains('érotique')) return 'Romance';
  if (lower.contains('love') || lower.contains('amour')) return 'Romance';
  if (lower.contains('sentimental')) return 'Romance';
  if (lower.contains('chick lit')) return 'Romance';

  // --- Biographie & Autobiographie ---
  if (lower.contains('biograph') || lower.contains('biograph')) return 'Biographie'; // biography, biographical, biographie
  if (lower.contains('autobiograph')) return 'Biographie'; // autobiography, autobiographie
  if (lower.contains('memoir') || lower.contains('mémoire')) return 'Biographie';
  if (lower.contains('témoignage')) return 'Biographie';
  if (lower.contains('récit personnel')) return 'Biographie';
  if (lower.contains('récit de vie')) return 'Biographie';
  if (lower.contains('portrait')) return 'Biographie';

  // --- Histoire ---
  if (lower.contains('history') || lower.contains('histoire')) return 'Histoire';
  if (lower.contains('historical') || lower.contains('historique')) return 'Historique';

  // --- Philosophie ---
  if (lower.contains('philosoph')) return 'Philosophie'; // philosophy, philosophie

  // --- Psychologie / Développement personnel ---
  if (lower.contains('self-help') || lower.contains('self help')) return 'Développement personnel';
  if (lower.contains('développement personnel')) return 'Développement personnel';
  if (lower.contains('personal growth') || lower.contains('croissance personnelle')) return 'Développement personnel';
  if (lower.contains('motivation')) return 'Développement personnel';
  if (lower.contains('coaching')) return 'Développement personnel';
  if (lower.contains('psycholog')) return 'Psychologie'; // psychology, psychologie

  // --- Sciences ---
  if (lower.contains('mathématique') || lower.contains('mathematics')) return 'Sciences';
  if (lower.contains('physics') || lower.contains('physique')) return 'Sciences';
  if (lower.contains('chemistry') || lower.contains('chimie')) return 'Sciences';
  if (lower.contains('biology') || lower.contains('biologie')) return 'Sciences';
  if (lower.contains('evolution') || lower.contains('évolution')) return 'Sciences';
  if (lower.contains('science') && !lower.contains('fiction') && !lower.contains('political') && !lower.contains('politique')) {
    return 'Sciences';
  }

  // --- Informatique / Technologie ---
  if (lower.contains('computer') || lower.contains('informatique') || lower.contains('ordinateur')) return 'Informatique';
  if (lower.contains('programming') || lower.contains('programmation')) return 'Informatique';
  if (lower.contains('software') || lower.contains('logiciel')) return 'Informatique';
  if (lower.contains('technology') || lower.contains('technologie')) return 'Technologie';

  // --- Business / Économie ---
  if (lower.contains('business') || lower.contains('affaires')) return 'Business';
  if (lower.contains('economics') || lower.contains('économie')) return 'Économie';
  if (lower.contains('finance')) return 'Business';
  if (lower.contains('entrepreneur')) return 'Business';
  if (lower.contains('management') || lower.contains('gestion')) return 'Business';

  // --- Politique / Société ---
  if (lower.contains('politic') || lower.contains('politique')) return 'Politique';
  if (lower.contains('social science') || lower.contains('sciences sociales')) return 'Société';
  if (lower.contains('sociolog') || lower.contains('société')) return 'Société'; // sociology, sociologie

  // --- Religion / Spiritualité ---
  if (lower.contains('religion')) return 'Religion';
  if (lower.contains('spiritual') || lower.contains('spiritualité')) return 'Spiritualité';
  if (lower.contains('body, mind') || lower.contains('mind & body') || lower.contains('bien-être')) return 'Bien-être';

  // --- Art / Musique / Cinéma ---
  if (lower.contains('musique') || lower.contains('music')) return 'Musique';
  if (lower.contains('film') || lower.contains('cinéma')) return 'Cinéma';
  if (lower.contains('photography') || lower.contains('photographie')) return 'Art';
  if (lower.contains('architecture')) return 'Art';
  if (lower.contains('art') || lower.contains('beaux-arts')) return 'Art';

  // --- Cuisine / Lifestyle ---
  if (lower.contains('cooking') || lower.contains('cuisine') || lower.contains('gastronomie')) return 'Cuisine';
  if (lower.contains('food') || lower.contains('recette')) return 'Cuisine';
  if (lower.contains('health') || lower.contains('santé')) return 'Santé';
  if (lower.contains('fitness')) return 'Santé';
  if (lower.contains('travel') || lower.contains('voyage')) return 'Voyage';
  if (lower.contains('nature')) return 'Nature';
  if (lower.contains('garden') || lower.contains('jardin')) return 'Nature';

  // --- Sport ---
  if (lower.contains('sport')) return 'Sport';

  // --- Éducation / Référence ---
  if (lower.contains('education') || lower.contains('éducation') || lower.contains('enseignement')) return 'Éducation';
  if (lower.contains('reference') || lower.contains('référence')) return 'Référence';
  if (lower.contains('study') || lower.contains('étude')) return 'Éducation';
  if (lower.contains('language') || lower.contains('langue')) return 'Langues';

  // --- Jeunesse ---
  if (lower.contains('juvenile') || lower.contains('jeunesse')) return 'Jeunesse';
  if (lower.contains('young adult')) return 'Young Adult';
  if (lower.contains('children') || lower.contains('enfant')) return 'Jeunesse';

  // --- Bande dessinée / Comics ---
  if (lower.contains('comic') || lower.contains('bande dessinée') || lower.contains('bd')) return 'BD / Comics';
  if (lower.contains('graphic novel') || lower.contains('roman graphique')) return 'BD / Comics';
  if (lower.contains('manga')) return 'Manga';

  // --- Poésie / Théâtre ---
  if (lower.contains('poetry') || lower.contains('poésie')) return 'Poésie';
  if (lower.contains('drama') || lower.contains('théâtre')) return 'Théâtre';

  // --- Humour ---
  if (lower.contains('humor') || lower.contains('humour')) return 'Humour';
  if (lower.contains('comedy') || lower.contains('comédie')) return 'Humour';

  // --- Essai (FR spécifique, avant fiction générique) ---
  if (lower.contains('essai')) return 'Non-fiction';

  // --- Fiction générique (en dernier car très large) ---
  if (lower.contains('literary fiction') || lower.contains('fiction littéraire')) return 'Roman littéraire';
  if (lower.contains('roman')) return 'Roman';
  if (lower.contains('fiction')) return 'Roman';
  if (lower.contains('novel') || lower.contains('nouvelle')) return 'Roman';
  if (lower.contains('conte')) return 'Roman';
  if (lower.contains('récit')) return 'Roman';

  // --- Non-fiction générique ---
  if (lower.contains('nonfiction') || lower.contains('non-fiction')) return 'Non-fiction';

  return null;
}

/// Tente d'inférer le genre d'un livre à partir de son titre et/ou auteur.
/// Utilisé en fallback quand Google Books ne retourne aucune catégorie.
/// Retourne null si aucun pattern n'est détecté.
String? inferGenreFromTitle(String title, String? author) {
  final lower = title.toLowerCase();

  // --- Biographie / Autobiographie (patterns très courants) ---
  if (lower.contains('biographie') || lower.contains('autobiography')) return 'Biographie';
  if (lower.contains('autobiographie')) return 'Biographie';
  if (RegExp(r'\bmémoires?\b').hasMatch(lower)) return 'Biographie';
  if (lower.contains('vie de ') || lower.contains('la vie de ')) return 'Biographie';
  if (lower.contains('journal de ') || lower.contains("journal d'")) return 'Biographie';
  if (lower.contains('correspondance')) return 'Biographie';
  if (lower.contains('lettres de ') || lower.contains('lettres à ')) return 'Biographie';
  if (lower.contains('portrait de ') || lower.contains("portrait d'")) return 'Biographie';
  if (lower.contains('témoignage')) return 'Biographie';
  if (lower.contains('confessions')) return 'Biographie';
  if (lower.contains('souvenirs')) return 'Biographie';

  // --- Histoire ---
  if (RegExp(r"\bhistoire (de |du |des |d')").hasMatch(lower)) return 'Histoire';

  // --- Philosophie ---
  if (lower.contains('philosophie') || lower.contains('philosopher')) return 'Philosophie';
  if (RegExp(r'\bessai sur\b').hasMatch(lower)) return 'Non-fiction';

  // --- Développement personnel ---
  if (lower.contains('développement personnel')) return 'Développement personnel';
  if (lower.contains('comment réussir') || lower.contains('les clés de')) return 'Développement personnel';
  if (lower.contains('habitudes') && lower.contains('succès')) return 'Développement personnel';

  // --- Cuisine ---
  if (lower.contains('recettes') || lower.contains('cuisine')) return 'Cuisine';
  if (lower.contains('gastronomie')) return 'Cuisine';

  // --- Guide / Manuel ---
  if (RegExp(r"\bguide (de |du |des |d')").hasMatch(lower)) return 'Non-fiction';
  if (RegExp(r"\bmanuel (de |du |des |d')").hasMatch(lower)) return 'Non-fiction';

  // --- Poésie ---
  if (lower.contains('poèmes') || lower.contains('poésie') || lower.contains('poésies')) return 'Poésie';

  // --- Conte ---
  if (RegExp(r'\bcontes?\b').hasMatch(lower)) return 'Roman';

  return null;
}