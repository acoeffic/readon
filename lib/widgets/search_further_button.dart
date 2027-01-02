import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

/// Fin de liste quand les résultats viennent des livres déjà dans LexDay :
/// relance la recherche dans tous les catalogues.
class SearchFurtherButton extends StatelessWidget {
  const SearchFurtherButton({super.key, required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Center(
        child: TextButton.icon(
          onPressed: onPressed,
          icon: const Icon(Icons.travel_explore, size: 18),
          label: Text(AppLocalizations.of(context).bookSearchFurther),
        ),
      );
}
