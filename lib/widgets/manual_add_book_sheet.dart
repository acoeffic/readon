// lib/widgets/manual_add_book_sheet.dart

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/google_books_service.dart';
import '../theme/app_theme.dart';

/// Saisie manuelle d'un livre absent de Google Books.
/// Ne fait aucun appel réseau : elle se contente de construire le
/// [GoogleBook] synthétique que le service transformera en ajout manuel.
class ManualAddBookSheet extends StatefulWidget {
  const ManualAddBookSheet({super.key, required this.initialTitle});

  final String initialTitle;

  /// Ouvre la feuille et renvoie le [GoogleBook] synthétique (id vide), ou
  /// null si l'utilisateur ferme sans valider. `addBookFromGoogleBooks`
  /// route un id vide vers `addBookManually`.
  static Future<GoogleBook?> show(BuildContext context, String initialTitle) {
    return showModalBottomSheet<GoogleBook>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.l)),
      ),
      builder: (_) => ManualAddBookSheet(initialTitle: initialTitle),
    );
  }

  @override
  State<ManualAddBookSheet> createState() => _ManualAddBookSheetState();
}

class _ManualAddBookSheetState extends State<ManualAddBookSheet> {
  late final TextEditingController _titleController =
      TextEditingController(text: widget.initialTitle);
  final TextEditingController _authorController = TextEditingController();
  final TextEditingController _pagesController = TextEditingController();

  String? _error;

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _pagesController.dispose();
    super.dispose();
  }

  void _submit() {
    final title = _titleController.text.trim();
    final author = _authorController.text.trim();
    if (title.isEmpty || author.isEmpty) {
      setState(() => _error = AppLocalizations.of(context).titleAuthorRequired);
      return;
    }
    // Le nombre de pages reste facultatif : l'exiger ici recréerait la
    // friction qu'on cherche justement à retirer du parcours.
    final pages = int.tryParse(_pagesController.text.trim());
    Navigator.of(context).pop(
      GoogleBook(
        id: '',
        title: title,
        authors: [author],
        isbns: const [],
        pageCount: pages,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpace.l,
        AppSpace.l,
        AppSpace.l,
        MediaQuery.of(context).viewInsets.bottom + AppSpace.l,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.addBookTitle,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppSpace.m),
          TextField(
            controller: _titleController,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: l10n.titleHint,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: AppSpace.s),
          TextField(
            controller: _authorController,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: l10n.authorHint,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: AppSpace.s),
          TextField(
            controller: _pagesController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: l10n.totalPages,
              border: const OutlineInputBorder(),
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: AppSpace.s),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          const SizedBox(height: AppSpace.m),
          FilledButton(
            onPressed: _submit,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: AppSpace.m),
            ),
            child: Text(l10n.addButton),
          ),
        ],
      ),
    );
  }
}
