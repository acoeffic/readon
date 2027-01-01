import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_localizations.dart';

/// Écrit le nombre de pages d'un livre. `books.page_count` est commun à tous
/// les lecteurs (le GRANT UPDATE par colonne sur `books` l'autorise).
Future<void> savePageCount(int bookId, int pageCount) async {
  await Supabase.instance.client
      .from('books')
      .update({'page_count': pageCount}).eq('id', bookId);
}

/// Demande le nombre de pages d'un livre et l'enregistre.
///
/// - [current] : valeur actuelle, pré-remplie (null si inconnue).
/// - [currentPage] : si fourni et supérieur à [current], le dialogue explique
///   que la page atteinte dépasse le total (cas « fin de session »).
///
/// Retourne le nouveau nombre enregistré, ou null si la personne a annulé
/// ou si l'enregistrement a échoué (un message est alors affiché).
Future<int?> editPageCount(
  BuildContext context, {
  required int bookId,
  int? current,
  int? currentPage,
}) async {
  final l = AppLocalizations.of(context);
  final overTotal = currentPage != null &&
      current != null &&
      current > 0 &&
      currentPage > current;

  final value = await showDialog<int>(
    context: context,
    builder: (ctx) => _PageCountDialog(
      title: overTotal ? l.pageCountOverTitle : l.pageCountEditTitle,
      message: overTotal
          ? l.pageCountOverBody(currentPage, current)
          : l.pageCountEditHint,
      initial: overTotal ? null : current,
      minValue: currentPage ?? 1,
      cancelLabel: overTotal ? l.pageCountLater : l.cancel,
    ),
  );
  if (value == null || value == current) return null;
  if (!context.mounted) return null;

  final messenger = ScaffoldMessenger.of(context);
  try {
    await savePageCount(bookId, value);
    messenger.showSnackBar(SnackBar(content: Text(l.totalPagesSaved)));
    return value;
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(l.totalPagesSaveError)));
    return null;
  }
}

class _PageCountDialog extends StatefulWidget {
  final String title;
  final String message;
  final int? initial;
  final int minValue;
  final String cancelLabel;

  const _PageCountDialog({
    required this.title,
    required this.message,
    required this.initial,
    required this.minValue,
    required this.cancelLabel,
  });

  @override
  State<_PageCountDialog> createState() => _PageCountDialogState();
}

class _PageCountDialogState extends State<_PageCountDialog> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.initial?.toString() ?? '');
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final parsed = int.tryParse(_controller.text.trim());
    if (parsed == null || parsed <= 0 || parsed < widget.minValue) {
      setState(() => _error = AppLocalizations.of(context).totalPagesInvalid);
      return;
    }
    Navigator.of(context).pop(parsed);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.message),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            autofocus: true,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              hintText: l.totalPagesPlaceholder,
              errorText: _error,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(widget.cancelLabel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(l.totalPagesSaveBtn),
        ),
      ],
    );
  }
}
