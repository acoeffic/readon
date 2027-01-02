import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../l10n/app_localizations.dart';
import '../services/books_service.dart';
import '../services/google_books_service.dart';
import 'cached_book_cover.dart';
import 'search_further_button.dart';

const _kSageGreen = Color(0xFF6B988D);

/// Feuille de recherche de livre, utilisée par les clubs (listes, lecture du
/// moment, nouvelle discussion).
class BookSearchSheet extends StatefulWidget {
  /// Reçoit l'id du livre dans `books` (créé si besoin). Si elle réussit, la
  /// feuille se ferme en renvoyant `true` ; sinon l'erreur est affichée.
  final Future<void> Function(int bookId) onPicked;

  /// « Ajouter un livre » par défaut.
  final String? title;

  const BookSearchSheet({super.key, required this.onPicked, this.title});

  @override
  State<BookSearchSheet> createState() => _BookSearchSheetState();
}

class _BookSearchSheetState extends State<BookSearchSheet> {
  final _searchCtrl = TextEditingController();
  final _booksService = BooksService();
  final _googleBooksService = GoogleBooksService();
  Timer? _debounce;
  bool _searching = false;
  int? _addingIndex;
  List<Map<String, dynamic>> _results = [];
  String _lastQuery = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onChanged(String q) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () => _search(q));
  }

  Future<void> _search(String query, {bool everywhere = false}) async {
    final q = query.trim();
    if (q.length < 2) {
      setState(() => _results = []);
      return;
    }
    setState(() => _searching = true);
    try {
      // Même moteur que « Ajouter un livre » (titre, auteur, pertinence).
      final books = await _googleBooksService.searchBooksRanked(q,
          everywhere: everywhere);
      if (!mounted) return;
      setState(() {
        _lastQuery = q;
        _results = books
            .map((b) => <String, dynamic>{
                  'title': b.title,
                  'author': b.authorsString,
                  'isbn': b.isbn13,
                  'cover_url': b.coverUrl,
                  'page_count': b.pageCount,
                  'description': b.description,
                  'google_id': b.googleVolumeId,
                  'publisher': b.publisher,
                  'language': b.language ?? 'fr',
                  'published_date': b.publishedDate,
                })
            .toList();
        _searching = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _searching = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).bookSearchUnavailable)),
      );
    }
  }

  Future<void> _pick(int index) async {
    if (_addingIndex != null) return;
    setState(() => _addingIndex = index);
    try {
      final r = _results[index];
      final bookId = await _booksService.insertBookIfNotExists(
        title: r['title'] as String? ?? '',
        author: r['author'] as String? ?? r['authors']?.toString() ?? '',
        isbn: r['isbn'] as String?,
        coverUrl: r['cover_url'] as String? ?? r['thumbnail'] as String?,
        pageCount: (r['page_count'] as num?)?.toInt() ??
            (r['pageCount'] as num?)?.toInt(),
        description: r['description'] as String?,
        googleId: r['google_id'] as String? ?? r['id'] as String?,
        source: r['google_id'] == null ? 'manual' : 'google_books',
        publisher: r['publisher'] as String?,
        language: r['language'] as String? ?? 'fr',
        publishedDate: r['published_date'] as String? ??
            r['publishedDate'] as String?,
      );
      await widget.onPicked(bookId);
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _addingIndex = null);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).errorGeneric(e.toString()))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final media = MediaQuery.of(context);
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (_, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: Theme.of(context).dividerColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Text(
                  widget.title ?? l.groupLibraryAddBook,
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  textCapitalization: TextCapitalization.sentences,
                  controller: _searchCtrl,
                  autofocus: true,
                  onChanged: _onChanged,
                  decoration: InputDecoration(
                    hintText: l.groupLibraryAddBookFromSearch,
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: _searching
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.builder(
                        controller: scrollController,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        itemCount: _results.length +
                            (_results.isNotEmpty &&
                                    GoogleBooksService.canSearchFurther(
                                        _lastQuery)
                                ? 1
                                : 0),
                        itemBuilder: (_, i) {
                          if (i == _results.length) {
                            return SearchFurtherButton(
                              onPressed: () =>
                                  _search(_lastQuery, everywhere: true),
                            );
                          }
                          final r = _results[i];
                          final cover = r['cover_url'] as String? ??
                              r['thumbnail'] as String?;
                          final title = r['title'] as String? ?? '';
                          final author = r['author'] as String? ??
                              (r['authors'] is List
                                  ? (r['authors'] as List).join(', ')
                                  : r['authors']?.toString() ?? '');
                          final isAdding = _addingIndex == i;
                          return ListTile(
                            leading: SizedBox(
                              width: 36,
                              height: 54,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: CachedBookCover(
                                  imageUrl: cover,
                                  title: title,
                                  author: author,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            title: Text(
                              title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.dmSans(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              author,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.dmSans(fontSize: 12),
                            ),
                            trailing: isAdding
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child:
                                        CircularProgressIndicator(strokeWidth: 2),
                                  )
                                : const Icon(Icons.add_circle_outline,
                                    color: _kSageGreen),
                            onTap: () => _pick(i),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
