import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';
import '../../../theme/app_theme.dart';
import '../../../models/book.dart';
import '../../../services/books_service.dart';
import '../../../services/google_books_service.dart';
import '../../books/scan_book_cover_page.dart';
import '../../books/scan_bookshelf_page.dart';
import '../../../widgets/shelf_scan_promo_card.dart';
import '../../../widgets/cached_book_cover.dart';
import '../../../widgets/manual_add_book_sheet.dart';
import '../../../widgets/search_further_button.dart';

class StepManualAdd extends StatefulWidget {
  final ValueChanged<Book> onBookAdded;
  final VoidCallback onNext;
  final List<Book> addedBooks;

  const StepManualAdd({
    super.key,
    required this.onBookAdded,
    required this.onNext,
    required this.addedBooks,
  });

  @override
  State<StepManualAdd> createState() => _StepManualAddState();
}

class _StepManualAddState extends State<StepManualAdd> {
  final _searchController = TextEditingController();
  final _googleBooksService = GoogleBooksService();
  final _booksService = BooksService();

  List<GoogleBook> _searchResults = [];
  bool _searching = false;
  bool _adding = false;

  /// Dernière requête lancée : permet d'afficher un état « aucun résultat »
  /// (avant : écran vide, « Suivant » grisé, aucune issue → abandon).
  String? _lastQuery;

  /// La dernière recherche n'a pas abouti (catalogues injoignables) : ne pas
  /// affirmer que le livre n'existe pas.
  bool _searchFailed = false;

  Future<void> _search({bool everywhere = false}) async {
    final query =
        everywhere ? _lastQuery ?? '' : _searchController.text.trim();
    if (query.isEmpty) return;
    FocusScope.of(context).unfocus();

    setState(() {
      _searching = true;
      _lastQuery = query;
      _searchFailed = false;
    });
    try {
      // Même recherche que la page « Ajouter un livre » : titre exact,
      // auteur, plein texte FR, fusion + tri par pertinence. L'appel brut
      // `searchBooks` renvoyait des articles/revues pour un nom d'auteur.
      final results = await _googleBooksService.searchBooksRanked(query,
          everywhere: everywhere);
      if (mounted) {
        setState(() {
          _searchResults = results;
          _searching = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _searchResults = [];
          _searching = false;
          _searchFailed = true;
        });
      }
    }
  }

  Future<void> _openScanner() async {
    final googleBook = await Navigator.push<GoogleBook>(
      context,
      MaterialPageRoute(builder: (_) => const ScanBookCoverPage()),
    );
    if (googleBook != null && mounted) {
      await _addBook(googleBook);
    }
  }

  /// Scan d'étagère : toute la bibliothèque d'un coup, c'est le chemin le plus
  /// rapide vers « Suivant » pour qui a des livres papier chez lui.
  Future<void> _openShelfScanner() async {
    final books = await Navigator.push<List<Book>>(
      context,
      MaterialPageRoute(builder: (_) => const ScanBookshelfPage()),
    );
    if (books == null || books.isEmpty || !mounted) return;
    for (final b in books) {
      widget.onBookAdded(b);
    }
  }

  Future<void> _addBook(GoogleBook googleBook) async {
    if (_adding) return;
    setState(() => _adding = true);
    try {
      final book = await _booksService.addBookFromGoogleBooks(googleBook);
      if (mounted) {
        widget.onBookAdded(book);
        setState(() {
          _searchResults.clear();
          _searchController.clear();
          _lastQuery = null;
          _adding = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _adding = false);
        _showError();
      }
    }
  }

  /// Dernier recours : livre absent du catalogue (ou nom mal orthographié).
  Future<void> _openManualAdd() async {
    final created =
        await ManualAddBookSheet.show(context, _searchController.text.trim());
    if (created != null && mounted) {
      await _addBook(created);
    }
  }

  /// Cette étape bloque « Suivant » tant qu'aucun livre n'est ajouté : un
  /// échec silencieux laissait l'utilisateur sans issue.
  void _showError() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).errorOccurredRetryLater)),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.all(AppSpace.l),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpace.l),
          Text(
            l10n.onboardingAddBookTitle,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
          ),
          const SizedBox(height: AppSpace.s),
          Text(
            l10n.onboardingAddBookSubtitle,
            style: TextStyle(fontSize: 15, color: Colors.black54),
          ),
          const SizedBox(height: AppSpace.l),
          ShelfScanPromoCard(onTap: _openShelfScanner),
          const SizedBox(height: AppSpace.m),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                padding: const EdgeInsets.symmetric(vertical: AppSpace.m),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.l),
                ),
              ),
              onPressed: _openScanner,
              icon: const Icon(Icons.camera_alt_outlined, size: 20),
              label: Text(
                l10n.scanBookCta,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(height: AppSpace.l),
          Text(
            l10n.onboardingSearchByTitleOrAuthor,
            style: const TextStyle(fontSize: 14, color: Colors.black45),
          ),
          const SizedBox(height: AppSpace.s),
          Row(
            children: [
              Expanded(
                child: TextField(
                  textCapitalization: TextCapitalization.sentences,
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: l10n.onboardingSearchHint,
                    hintStyle: const TextStyle(color: Colors.grey),
                  ),
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _search(),
                ),
              ),
              const SizedBox(width: AppSpace.s),
              IconButton(
                onPressed: _searching ? null : _search,
                icon: const Icon(Icons.search, color: AppColors.primary),
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.accentLight,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.m),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.m),
          if (_searching)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(AppSpace.l),
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
            ),
          if (_searchResults.isNotEmpty)
            Expanded(
              child: ListView.builder(
                // +1 : lien « ajouter à la main » en fin de liste, au cas où
                // le bon livre n'y est pas.
                itemCount: _searchResults.length + 1,
                itemBuilder: (context, index) {
                  if (index == _searchResults.length) {
                    return Column(
                      children: [
                        if (GoogleBooksService.canSearchFurther(
                            _lastQuery ?? ''))
                          SearchFurtherButton(
                            onPressed: _adding || _searching
                                ? null
                                : () => _search(everywhere: true),
                          ),
                        TextButton.icon(
                          onPressed: _adding ? null : _openManualAdd,
                          icon: const Icon(Icons.edit_outlined, size: 18),
                          label: Text(l10n.bookNotFoundAddManually),
                        ),
                      ],
                    );
                  }
                  final gb = _searchResults[index];
                  return _SearchResultTile(
                    googleBook: gb,
                    adding: _adding,
                    onAdd: () => _addBook(gb),
                  );
                },
              ),
            )
          else if (!_searching && _lastQuery != null)
            Expanded(child: _buildNoResults(l10n))
          else if (!_searching && widget.addedBooks.isNotEmpty)
            Expanded(child: _buildAddedBooks())
          else
            const Spacer(),
          if (widget.addedBooks.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpace.s),
              child: Text(
                l10n.onboardingBooksAddedCount(widget.addedBooks.length),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.addedBooks.isNotEmpty
                    ? AppColors.primary
                    : Colors.grey.shade400,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(vertical: AppSpace.m),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
              onPressed:
                  widget.addedBooks.isNotEmpty ? widget.onNext : null,
              child: Text(
                l10n.tutorialNext,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoResults(AppLocalizations l10n) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpace.m),
        child: Column(
          children: [
            Text(
              _searchFailed ? l10n.bookSearchUnavailable : l10n.noBookFound,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: AppSpace.xs),
            Text(
              _searchFailed
                  ? l10n.bookSearchUnavailableHint
                  : l10n.onboardingNoResultHint,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: AppSpace.m),
            OutlinedButton.icon(
              onPressed: _adding ? null : _openManualAdd,
              icon: const Icon(Icons.edit_outlined, size: 18),
              label: Text(l10n.bookNotFoundAddManually),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddedBooks() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context).onboardingBooksAddedHeader,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: AppSpace.s),
        Expanded(
          child: ListView.builder(
            itemCount: widget.addedBooks.length,
            itemBuilder: (context, index) {
              final book = widget.addedBooks[index];
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CachedBookCover(
                  imageUrl: book.coverUrl,
                  isbn: book.isbn,
                  googleId: book.googleId,
                  title: book.title,
                  author: book.author,
                  width: 40,
                  height: 60,
                  borderRadius: BorderRadius.circular(AppRadius.s),
                ),
                title: Text(
                  book.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                subtitle: Text(
                  book.author ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.black54),
                ),
                trailing:
                    const Icon(Icons.check_circle, color: AppColors.primary),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _SearchResultTile extends StatelessWidget {
  final GoogleBook googleBook;
  final bool adding;
  final VoidCallback onAdd;

  const _SearchResultTile({
    required this.googleBook,
    required this.adding,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: AppSpace.xs),
      leading: CachedBookCover(
        imageUrl: googleBook.coverUrl,
        isbn: googleBook.isbn13,
        googleId: googleBook.googleVolumeId,
        width: 40,
        height: 60,
        borderRadius: BorderRadius.circular(AppRadius.s),
      ),
      title: Text(
        googleBook.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black),
      ),
      subtitle: Text(
        googleBook.authors.join(', '),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: Colors.black54),
      ),
      trailing: IconButton(
        onPressed: adding ? null : onAdd,
        icon: adding
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.add_circle_outline, color: AppColors.primary),
      ),
    );
  }
}
