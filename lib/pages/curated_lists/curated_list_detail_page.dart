import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../l10n/app_localizations.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../models/curated_list.dart';
import '../../services/curated_lists_service.dart';
import '../../services/google_books_service.dart';
import 'package:url_launcher/url_launcher.dart';
import '../bookstores/nearby_bookstores_page.dart';
import '../../models/user_custom_list.dart';
import '../../services/books_service.dart';
import '../../services/user_custom_lists_service.dart';
import '../../widgets/require_account_sheet.dart';
import '../../theme/app_theme.dart';
import '../../widgets/cached_book_cover.dart';
import 'create_custom_list_dialog.dart';
import '../../widgets/constrained_content.dart';
import '../../utils/amazon_affiliate.dart';
import '../../widgets/amazon_disclosure.dart';

class CuratedListDetailPage extends StatefulWidget {
  final CuratedList list;

  const CuratedListDetailPage({super.key, required this.list});

  @override
  State<CuratedListDetailPage> createState() => _CuratedListDetailPageState();
}

class _CuratedListDetailPageState extends State<CuratedListDetailPage> {
  final _curatedService = CuratedListsService();
  final _googleBooksService = GoogleBooksService();
  final _booksService = BooksService();
  final _customListsService = UserCustomListsService();

  bool _isLoading = true;
  bool _isSaved = false;
  Set<String> _readIsbns = {};
  int _readerCount = 0;

  // Google Books data par ISBN
  final Map<String, GoogleBook> _googleBooks = {};

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final results = await Future.wait([
        _curatedService.isListSaved(widget.list.id),
        _curatedService.getReadBookIsbns(widget.list.id),
        _curatedService.getReaderCounts([widget.list.id]),
      ]);

      if (!mounted) return;
      setState(() {
        _isSaved = results[0] as bool;
        _readIsbns = results[1] as Set<String>;
        final counts = results[2] as Map<int, int>;
        _readerCount = counts[widget.list.id] ?? 0;
        _isLoading = false;
      });

      // Charger les données Google Books en arrière-plan
      _loadGoogleBooksData();
    } catch (e) {
      debugPrint('Erreur _loadData: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  /// Clé de cache propre à une entrée curated : certains ISBN du catalogue
  /// sont erronés (parfois le même ISBN pour deux titres différents), donc on
  /// ne cache JAMAIS un résultat de fallback sous l'ISBN seul — cela
  /// polluerait le cache partagé pour les autres listes/pages.
  static String _entryCacheKey(CuratedBookEntry book) =>
      'curated|${book.isbn}|${_normalizeForMatch(book.title)}';

  static final Set<String> _notFound = {};

  Future<void> _loadGoogleBooksData() async {
    // Phase 1 : Afficher immédiatement les couvertures depuis le cache persistant
    for (final book in widget.list.books) {
      if (!mounted) return;
      final cachedUrl =
          _googleBooksService.getCachedCoverUrl(_entryCacheKey(book));
      if (cachedUrl != null) {
        setState(() {
          _googleBooks[book.isbn] = GoogleBook(
            id: 'cached-${book.isbn}',
            title: book.title,
            authors: [book.author],
            coverUrl: cachedUrl,
            isbns: [book.isbn],
          );
        });
      }
    }

    // Phase 2 : Charger les données complètes en arrière-plan pour les ISBN non cachés
    for (final book in widget.list.books) {
      if (!mounted) return;
      // Couverture déjà connue : le reste (pages, résumé) n'est cherché qu'au
      // tap, voir _onBookTap. Sans résultat : pas de nouvel essai avant le
      // prochain lancement de l'app.
      if (_googleBooks.containsKey(book.isbn) ||
          _notFound.contains(_entryCacheKey(book))) {
        continue;
      }
      try {
        GoogleBook? result;

        // 1) Recherche par ISBN (utilise le cache interne du service)
        //    IMPORTANT : certains ISBN du catalogue sont erronés et pointent
        //    vers un AUTRE livre bien réel → on valide le résultat contre le
        //    titre/auteur attendus, sinon on le rejette et on passe aux
        //    fallbacks par titre.
        result = await _googleBooksService.searchByISBN(book.isbn);
        if (result != null &&
            _bestMatchForCuratedBook([result], book.title, book.author) ==
                null) {
          debugPrint(
              'ISBN ${book.isbn} ne correspond pas à "${book.title}" '
              '(Google renvoie "${result.title}") — fallback titre/auteur');
          result = null;
        }

        // 2) Fallback : titre + auteur (opérateurs intitle/inauthor)
        //    IMPORTANT : valider que le résultat correspond bien au livre attendu
        if (result == null) {
          final results = await _googleBooksService.searchByTitleAuthor(
            book.title,
            book.author,
          );
          result = _bestMatchForCuratedBook(results, book.title, book.author);
        }

        // 3) Fallback : recherche libre simplifiée (sans opérateurs)
        //    IMPORTANT : valider aussi pour éviter les faux positifs
        if (result == null) {
          final simplifiedTitle =
              book.title.replaceAll("'", ' ').replaceAll("\u2019", ' ');
          final results = await _googleBooksService
              .searchBooks('$simplifiedTitle ${book.author}');
          result = _bestMatchForCuratedBook(results, book.title, book.author);
        }

        // 4) Dernier recours : objet minimal SANS couverture
        //    Le widget CachedBookCover gèrera le fallback (iTunes, BnF, etc.)
        result ??= GoogleBook(
          id: 'none-${book.isbn}',
          title: book.title,
          authors: [book.author],
          coverUrl: null,
          isbns: [book.isbn],
        );

        // Mettre en cache le résultat (sauf les fallbacks sans couverture),
        // sous une clé propre à l'entrée — jamais sous l'ISBN brut.
        if (result.coverUrl != null) {
          _googleBooksService.cacheBook(_entryCacheKey(book), result);
        } else if (!GoogleBooksService.isCircuitOpen) {
          _notFound.add(_entryCacheKey(book));
        }

        if (mounted) {
          setState(() => _googleBooks[book.isbn] = result!);
        }
      } catch (e) {
        debugPrint('Erreur chargement Google Book ${book.isbn}: $e');
        // En cas d'erreur, créer un objet minimal sans couverture
        // Le widget CachedBookCover gèrera le fallback
        if (mounted && !_googleBooks.containsKey(book.isbn)) {
          final fallback = GoogleBook(
            id: 'none-${book.isbn}',
            title: book.title,
            authors: [book.author],
            coverUrl: null,
            isbns: [book.isbn],
          );
          setState(() => _googleBooks[book.isbn] = fallback);
        }
      }
    }
  }

  /// Sélectionne le meilleur résultat Google Books correspondant au livre attendu.
  /// Retourne null si aucun résultat ne correspond suffisamment (évite les
  /// faux positifs comme Le Petit Prince → 1984).
  GoogleBook? _bestMatchForCuratedBook(
    List<GoogleBook> results,
    String expectedTitle,
    String expectedAuthor,
  ) {
    if (results.isEmpty) return null;

    final normTitle = _normalizeForMatch(expectedTitle);
    final normAuthor = _normalizeForMatch(expectedAuthor);
    GoogleBook? best;
    double bestScore = 0;

    for (final r in results) {
      final normResultTitle = _normalizeForMatch(r.title);
      var score = _jaccardSimilarity(normTitle, normResultTitle);

      // Titre attendu entièrement contenu dans le titre résultat (ou
      // l'inverse) : cas fréquent des sous-titres ("Sapiens" vs "Sapiens :
      // Une brève histoire de l'humanité") que Jaccard pénalise trop.
      if (_containsAllWords(normResultTitle, normTitle) ||
          _containsAllWords(normTitle, normResultTitle)) {
        score += 0.5;
      }

      // Bonus/pénalité auteur
      final authorScore = _jaccardSimilarity(
        normAuthor,
        _normalizeForMatch(r.authorsString),
      );
      if (authorScore > 0.5) {
        score += 0.15;
      } else if (authorScore < 0.15) {
        score -= 0.20;
      }

      if (score > bestScore) {
        bestScore = score;
        best = r;
      }
    }

    // Seuil strict : 0.5 minimum pour accepter un résultat
    return bestScore >= 0.5 ? best : null;
  }

  static String _normalizeForMatch(String s) {
    return s
        .toLowerCase()
        .replaceAll(RegExp('[\\s\\-–—:,;.!?\x27\x22«»\u2019()]+'), ' ')
        .replaceAll('é', 'e').replaceAll('è', 'e').replaceAll('ê', 'e').replaceAll('ë', 'e')
        .replaceAll('à', 'a').replaceAll('â', 'a').replaceAll('ä', 'a')
        .replaceAll('ù', 'u').replaceAll('û', 'u').replaceAll('ü', 'u')
        .replaceAll('ô', 'o').replaceAll('ö', 'o')
        .replaceAll('î', 'i').replaceAll('ï', 'i')
        .replaceAll('ç', 'c')
        .replaceAll('œ', 'oe').replaceAll('æ', 'ae')
        .trim();
  }

  /// True si tous les mots (>1 char) de [needle] sont présents dans [haystack].
  static bool _containsAllWords(String haystack, String needle) {
    final hay = haystack.split(RegExp(r'\s+')).where((w) => w.length > 1).toSet();
    final need = needle.split(RegExp(r'\s+')).where((w) => w.length > 1).toSet();
    if (need.isEmpty) return false;
    return hay.containsAll(need);
  }

  static double _jaccardSimilarity(String a, String b) {
    final wordsA = a.split(RegExp(r'\s+')).where((w) => w.length > 1).toSet();
    final wordsB = b.split(RegExp(r'\s+')).where((w) => w.length > 1).toSet();
    if (wordsA.isEmpty || wordsB.isEmpty) return a == b ? 1.0 : 0.0;
    final common = wordsA.intersection(wordsB).length;
    final union = wordsA.union(wordsB).length;
    return common / union;
  }

  void _toggleSave() async {
    final wasSaved = _isSaved;
    setState(() => _isSaved = !wasSaved);

    try {
      if (!wasSaved) {
        await _curatedService.saveList(widget.list.id);
      } else {
        await _curatedService.unsaveList(widget.list.id);
      }
    } catch (e) {
      if (mounted) setState(() => _isSaved = wasSaved);
    }
  }

  void _toggleBookRead(CuratedBookEntry book) async {
    final wasRead = _readIsbns.contains(book.isbn);
    setState(() {
      if (wasRead) {
        _readIsbns.remove(book.isbn);
      } else {
        _readIsbns.add(book.isbn);
      }
    });

    try {
      if (!wasRead) {
        await _curatedService.markBookRead(widget.list.id, book.isbn);
      } else {
        await _curatedService.unmarkBookRead(widget.list.id, book.isbn);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          if (wasRead) {
            _readIsbns.add(book.isbn);
          } else {
            _readIsbns.remove(book.isbn);
          }
        });
      }
    }
  }

  void _onBookTap(CuratedBookEntry book) {
    final googleBook = _googleBooks[book.isbn];
    if (googleBook != null && !googleBook.id.startsWith('cached-')) {
      _showBookDetailSheet(book, googleBook);
    } else {
      // Données pas encore chargées, on les charge à la volée
      _loadAndShowBook(book);
    }
  }

  Future<void> _loadAndShowBook(CuratedBookEntry book) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      GoogleBook? googleBook;

      // 1) ISBN — validé contre titre/auteur (les ISBN du catalogue peuvent
      //    pointer vers un autre livre réel)
      googleBook = await _googleBooksService.searchByISBN(book.isbn);
      if (googleBook != null &&
          _bestMatchForCuratedBook([googleBook], book.title, book.author) ==
              null) {
        googleBook = null;
      }

      // 2) titre + auteur
      if (googleBook == null) {
        final results = await _googleBooksService.searchByTitleAuthor(
          book.title,
          book.author,
        );
        googleBook = _bestMatchForCuratedBook(results, book.title, book.author);
      }

      // 3) recherche libre simplifiée
      if (googleBook == null) {
        final simplifiedTitle =
            book.title.replaceAll("'", ' ').replaceAll("'", ' ');
        final results = await _googleBooksService
            .searchBooks('$simplifiedTitle ${book.author}');
        googleBook = _bestMatchForCuratedBook(results, book.title, book.author);
      }

      // 4) couverture déjà connue, sinon objet minimal Open Library
      googleBook ??= _googleBooks[book.isbn] ?? GoogleBook(
        id: 'ol-${book.isbn}',
        title: book.title,
        authors: [book.author],
        coverUrl: 'https://covers.openlibrary.org/b/isbn/${book.isbn}-L.jpg',
        isbns: [book.isbn],
      );

      if (!mounted) return;
      Navigator.pop(context);

      setState(() => _googleBooks[book.isbn] = googleBook!);
      _showBookDetailSheet(book, googleBook);
    } catch (e) {
      if (mounted) {
        Navigator.pop(context);
        // Même en erreur, on ouvre avec couverture Open Library
        final fallback = _googleBooks[book.isbn] ?? GoogleBook(
          id: 'ol-${book.isbn}',
          title: book.title,
          authors: [book.author],
          coverUrl:
              'https://covers.openlibrary.org/b/isbn/${book.isbn}-L.jpg',
          isbns: [book.isbn],
        );
        setState(() => _googleBooks[book.isbn] = fallback);
        _showBookDetailSheet(book, fallback);
      }
    }
  }

  void _showBookDetailSheet(CuratedBookEntry entry, GoogleBook googleBook) {
    final pageContext = context;
    final l = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => DraggableScrollableSheet(
        initialChildSize: 0.55,
        minChildSize: 0.3,
        maxChildSize: 0.85,
        expand: false,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Cover — passer title/author et un vrai googleId
                  // pour que le widget puisse utiliser sa chaîne de fallback
                  CachedBookCover(
                    imageUrl: googleBook.coverUrl,
                    isbn: googleBook.isbn13 ?? entry.isbn,
                    googleId: googleBook.id.startsWith('none-') ||
                            googleBook.id.startsWith('ol-') ||
                            googleBook.id.startsWith('cached-')
                        ? null
                        : googleBook.id,
                    title: entry.title,
                    author: entry.author,
                    width: 100,
                    height: 150,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          entry.author,
                          style: TextStyle(
                            fontSize: 14,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withValues(alpha: 0.6),
                          ),
                        ),
                        if (googleBook.pageCount != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            '${googleBook.pageCount} pages',
                            style: TextStyle(
                              fontSize: 13,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.5),
                            ),
                          ),
                        ],
                        if (googleBook.genre != null) ...[
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF6B35)
                                  .withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              googleBook.genre!,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFFFF6B35),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 12),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                            _showAddToListSheet(entry, googleBook);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF6B35)
                                  .withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFFFF6B35)
                                    .withValues(alpha: 0.3),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  LucideIcons.listPlus,
                                  size: 14,
                                  color: Color(0xFFFF6B35),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  l.addToList,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFFFF6B35),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (googleBook.description != null) ...[
                const SizedBox(height: 20),
                Text(
                  l.description,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  googleBook.description!,
                  style: TextStyle(
                    fontSize: 14,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.7),
                    height: 1.6,
                  ),
                ),
              ],
              const SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _buildBuyOption(
                      context: context,
                      emoji: '📖',
                      label: l.inBookstore,
                      onTap: () {
                        final query = Uri.encodeComponent(
                          '${entry.title} ${entry.author}'.trim(),
                        );
                        launchUrl(
                          Uri.parse('https://www.leslibraires.fr/recherche?q=$query'),
                          mode: LaunchMode.externalApplication,
                        );
                      },
                    ),
                    Divider(height: 1, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08)),
                    _buildBuyOption(
                      context: context,
                      emoji: '🏪',
                      label: l.findNearMe,
                      onTap: () {
                        Navigator.pop(context);
                        _openNearbyBookstores(pageContext);
                      },
                    ),
                    Divider(height: 1, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08)),
                    _buildBuyOption(
                      context: context,
                      emoji: '📦',
                      label: l.amazon,
                      onTap: () => AmazonAffiliate.openForBook(
                        isbn: entry.isbn,
                        title: entry.title,
                        author: entry.author,
                        source: AmazonClickSource.curatedList,
                      ),
                    ),
                  ],
                ),
              ),
              const AmazonDisclosure(),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddToListSheet(CuratedBookEntry entry, GoogleBook googleBook) async {
    // Listes curatées visibles en mode invité : sans compte, l'ajout à une
    // liste finissait en RPC 401 (insert_book_if_not_exists) et en erreur
    // muette. Mur de création de compte à la place (fix 14/10/2026).
    if (Supabase.instance.client.auth.currentUser == null) {
      await showRequireAccountSheet(context, source: 'curated_list_add');
      return;
    }
    // Trouver ou créer le livre dans la base sans l'ajouter à la bibliothèque
    try {
      final book = await _booksService.findOrCreateBook(googleBook);

      final results = await Future.wait([
        _customListsService.getUserLists(),
        _customListsService.getListIdsContainingBook(book.id),
      ]);

      final lists = results[0] as List<UserCustomList>;
      final containingIds = results[1] as Set<int>;

      if (!mounted) return;

      showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) => _CuratedAddToListSheet(
          lists: lists,
          containingIds: containingIds,
          bookId: book.id,
          service: _customListsService,
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).errorGeneric(e.toString())), backgroundColor: Colors.red),
        );
      }
    }
  }

  void _openNearbyBookstores(BuildContext parentContext) {
    Navigator.push(
      parentContext,
      MaterialPageRoute(builder: (_) => const NearbyBookstoresPage()),
    );
  }

  Widget _buildBuyOption({
    required BuildContext context,
    required String emoji,
    required String label,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Text(emoji, style: const TextStyle(fontSize: 20)),
      title: Text(label, style: const TextStyle(fontSize: 15)),
      trailing: Icon(
        Icons.chevron_right,
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4),
      ),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final readCount = _readIsbns.length;
    final totalBooks = widget.list.bookCount;
    final progress = totalBooks > 0 ? readCount / totalBooks : 0.0;

    return Scaffold(
      body: ConstrainedContent(
        child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          // Gradient header
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  _isSaved ? Icons.favorite : Icons.favorite_border,
                  color: Colors.white,
                ),
                onPressed: _toggleSave,
              ),
              IconButton(
                icon:
                    const Icon(Icons.share_outlined, color: Colors.white),
                onPressed: () {
                  // TODO: share functionality
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: widget.list.gradientColors,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 20,
                      right: -20,
                      child: Icon(
                        widget.list.icon,
                        size: 160,
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                    Positioned(
                      bottom: 20,
                      left: 20,
                      right: 80,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(widget.list.icon,
                              size: 28, color: Colors.white),
                          const SizedBox(height: 8),
                          Text(
                            widget.list.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.list.subtitle,
                            style: TextStyle(
                              color:
                                  Colors.white.withValues(alpha: 0.8),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        body: Column(
          children: [
            // Stats + description (fixed)
            Padding(
              padding: const EdgeInsets.all(AppSpace.l),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(LucideIcons.bookOpen,
                          size: 16,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withValues(alpha: 0.5)),
                      const SizedBox(width: 4),
                      Text(
                        l.nBooks(totalBooks),
                        style: TextStyle(
                          fontSize: 13,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withValues(alpha: 0.6),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Icon(Icons.people_outline,
                          size: 16,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withValues(alpha: 0.5)),
                      const SizedBox(width: 4),
                      Text(
                        l.nReaders(_readerCount),
                        style: TextStyle(
                          fontSize: 13,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.list.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.7),
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: progress,
                            backgroundColor: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withValues(alpha: 0.1),
                            valueColor:
                                const AlwaysStoppedAnimation<Color>(
                              Color(0xFFFF6B35),
                            ),
                            minHeight: 6,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        l.nRead(readCount, totalBooks),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            // Book list (scrollable)
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 40),
                      itemCount: widget.list.books.length,
                      itemBuilder: (context, index) {
                        final book = widget.list.books[index];
                        final isRead = _readIsbns.contains(book.isbn);
                        final googleBook = _googleBooks[book.isbn];
                        return _BookListItem(
                          book: book,
                          index: index,
                          isRead: isRead,
                          coverUrl: googleBook?.coverUrl,
                          gradientColor: widget.list.gradientColors.last,
                          onToggleRead: () => _toggleBookRead(book),
                          onTap: () => _onBookTap(book),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}

class _BookListItem extends StatelessWidget {
  final CuratedBookEntry book;
  final int index;
  final bool isRead;
  final String? coverUrl;
  final Color gradientColor;
  final VoidCallback onToggleRead;
  final VoidCallback onTap;

  const _BookListItem({
    required this.book,
    required this.index,
    required this.isRead,
    required this.coverUrl,
    required this.gradientColor,
    required this.onToggleRead,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AnimatedOpacity(
        opacity: isRead ? 0.5 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpace.l,
            vertical: 10,
          ),
          child: Row(
            children: [
              // Checkbox
              GestureDetector(
                onTap: onToggleRead,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isRead
                        ? const Color(0xFFFF6B35)
                        : Colors.transparent,
                    border: Border.all(
                      color: isRead
                          ? const Color(0xFFFF6B35)
                          : Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withValues(alpha: 0.3),
                      width: 2,
                    ),
                  ),
                  child: isRead
                      ? const Icon(Icons.check,
                          size: 16, color: Colors.white)
                      : null,
                ),
              ),
              const SizedBox(width: 12),

              // Book cover
              _BookCover(
                coverUrl: coverUrl,
                isbn: book.isbn,
                title: book.title,
                author: book.author,
                gradientColor: gradientColor,
              ),
              const SizedBox(width: 12),

              // Book info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        decoration:
                            isRead ? TextDecoration.lineThrough : null,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      book.author,
                      style: TextStyle(
                        fontSize: 13,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),

              Icon(
                Icons.chevron_right,
                size: 20,
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: 0.3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BookCover extends StatelessWidget {
  final String? coverUrl;
  final String? isbn;
  final String? title;
  final String? author;
  final Color gradientColor;

  const _BookCover({
    required this.coverUrl,
    required this.isbn,
    required this.title,
    required this.author,
    required this.gradientColor,
  });

  @override
  Widget build(BuildContext context) {
    // Always go through CachedBookCover so the fallback chain
    // (Google Books → Amazon → iTunes → OL → BnF → title+author) runs
    // even when Google Books metadata hasn't been resolved yet.
    return CachedBookCover(
      imageUrl: coverUrl,
      isbn: isbn,
      title: title,
      author: author,
      width: 44,
      height: 64,
      borderRadius: BorderRadius.circular(4),
      placeholder: Container(
        width: 44,
        height: 64,
        decoration: BoxDecoration(
          color: gradientColor.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Icon(
          Icons.book,
          size: 20,
          color: gradientColor.withValues(alpha: 0.4),
        ),
      ),
    );
  }
}

class _CuratedAddToListSheet extends StatefulWidget {
  final List<UserCustomList> lists;
  final Set<int> containingIds;
  final int bookId;
  final UserCustomListsService service;

  const _CuratedAddToListSheet({
    required this.lists,
    required this.containingIds,
    required this.bookId,
    required this.service,
  });

  @override
  State<_CuratedAddToListSheet> createState() => _CuratedAddToListSheetState();
}

class _CuratedAddToListSheetState extends State<_CuratedAddToListSheet> {
  late Set<int> _containingIds;

  @override
  void initState() {
    super.initState();
    _containingIds = Set<int>.from(widget.containingIds);
  }

  Future<void> _toggleList(UserCustomList list) async {
    final wasInList = _containingIds.contains(list.id);
    setState(() {
      if (wasInList) {
        _containingIds.remove(list.id);
      } else {
        _containingIds.add(list.id);
      }
    });

    try {
      if (wasInList) {
        await widget.service.removeBookFromList(list.id, widget.bookId);
      } else {
        await widget.service.addBookToList(list.id, widget.bookId);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          if (wasInList) {
            _containingIds.add(list.id);
          } else {
            _containingIds.remove(list.id);
          }
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).errorGeneric(e.toString())), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _createNewList() async {
    final l = AppLocalizations.of(context)!;
    Navigator.pop(context);
    final result = await showCreateCustomListSheet(context);
    if (result != null) {
      try {
        await widget.service.addBookToList(result.id, widget.bookId);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l.addedToList(result.title)),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        debugPrint('Erreur ajout à nouvelle liste: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              l.addToList,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          if (widget.lists.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                l.noPersonalList,
                style: TextStyle(
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.5),
                ),
              ),
            )
          else
            ...widget.lists.map((list) {
              final isInList = _containingIds.contains(list.id);
              final gradientColors = list.gradientColors;
              return ListTile(
                leading: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: gradientColors),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(list.icon, size: 18, color: Colors.white),
                ),
                title: Text(list.title),
                trailing: Icon(
                  isInList ? Icons.check_circle : Icons.circle_outlined,
                  color: isInList ? const Color(0xFFFF6B35) : null,
                ),
                onTap: () => _toggleList(list),
              );
            }),
          const Divider(),
          ListTile(
            leading: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFFF6B35).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(LucideIcons.plus,
                  size: 18, color: Color(0xFFFF6B35)),
            ),
            title: Text(
              l.createNewList,
              style: const TextStyle(color: Color(0xFFFF6B35)),
            ),
            onTap: _createNewList,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
