import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../models/book.dart';
import '../../models/book_series.dart';
import '../../services/series_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/series_detector.dart';

/// Feuille « Ajouter à une série » : choisir une série existante ou en créer
/// une, et fixer le numéro de tome. Retourne `true` si quelque chose a été
/// enregistré.
///
/// [guess] pré-remplit nom et tome depuis la détection sur le titre ; le
/// lecteur confirme ou corrige toujours.
Future<bool?> showSeriesEditorSheet(
  BuildContext context, {
  required Book book,
  required List<BookSeries> mine,
  BookSeries? current,
  double? currentVolume,
  SeriesGuess? guess,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => _SeriesEditorSheet(
      book: book,
      mine: mine,
      current: current,
      currentVolume: currentVolume,
      guess: guess,
    ),
  );
}

class _SeriesEditorSheet extends StatefulWidget {
  final Book book;
  final List<BookSeries> mine;
  final BookSeries? current;
  final double? currentVolume;
  final SeriesGuess? guess;

  const _SeriesEditorSheet({
    required this.book,
    required this.mine,
    this.current,
    this.currentVolume,
    this.guess,
  });

  @override
  State<_SeriesEditorSheet> createState() => _SeriesEditorSheetState();
}

class _SeriesEditorSheetState extends State<_SeriesEditorSheet> {
  final SeriesService _service = SeriesService();
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _authorCtrl = TextEditingController();
  final TextEditingController _volumeCtrl = TextEditingController();
  final TextEditingController _totalCtrl = TextEditingController();

  /// `null` = nouvelle série.
  int? _selectedId;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _authorCtrl.text = widget.book.author ?? '';
    final guess = widget.guess;
    if (widget.current != null) {
      _selectedId = widget.current!.id;
      final v = widget.currentVolume;
      if (v != null) _volumeCtrl.text = formatSeriesVolume(v);
      return;
    }
    BookSeries? match;
    if (guess?.name != null) {
      match = SeriesService.matchExisting(
          widget.mine, guess!.name!, widget.book.author);
      _nameCtrl.text = guess.name!;
    }
    if (match != null) {
      _selectedId = match.id;
    }
    if (guess != null) {
      _volumeCtrl.text = formatSeriesVolume(guess.volume);
    } else if (match != null) {
      _volumeCtrl.text = formatSeriesVolume(match.suggestedNextVolume);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _authorCtrl.dispose();
    _volumeCtrl.dispose();
    _totalCtrl.dispose();
    super.dispose();
  }

  BookSeries? get _selected {
    for (final s in widget.mine) {
      if (s.id == _selectedId) return s;
    }
    return null;
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final raw = _volumeCtrl.text.trim().replaceAll(',', '.');
    final parsed = double.tryParse(raw);
    if (parsed == null || parsed < 0 || parsed > 9999) {
      setState(() => _error = l10n.bookSeriesInvalidVolume);
      return;
    }
    final volume = (parsed * 10).round() / 10;
    final isNew = _selectedId == null;
    if (isNew && _nameCtrl.text.trim().isEmpty) {
      setState(() => _error = l10n.bookSeriesNameRequired);
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      var seriesId = _selectedId;
      if (isNew) {
        final total = int.tryParse(_totalCtrl.text.trim());
        final created = await _service.createSeries(
          name: _nameCtrl.text,
          author: _authorCtrl.text,
          totalVolumes: (total != null && total >= 1 && total <= 500)
              ? total
              : null,
        );
        seriesId = created.id;
      }
      await _service.setBookInSeries(
        seriesId: seriesId!,
        bookId: widget.book.id,
        volume: volume,
      );
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      debugPrint('Erreur enregistrement série: $e');
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = '$e'.replaceFirst('Exception: ', '');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final isNew = _selectedId == null;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 16 + bottomInset),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.bookSeriesSheetTitle,
              style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              widget.book.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 16),
            if (widget.mine.isNotEmpty) ...[
              Text(l10n.bookSeriesYourSeries,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final s in widget.mine)
                    ChoiceChip(
                      label: Text(s.name),
                      selected: _selectedId == s.id,
                      onSelected: widget.current != null
                          ? null
                          : (_) => setState(() {
                                _selectedId = s.id;
                                if (_volumeCtrl.text.trim().isEmpty) {
                                  _volumeCtrl.text =
                                      formatSeriesVolume(s.suggestedNextVolume);
                                }
                              }),
                    ),
                  if (widget.current == null)
                    ChoiceChip(
                      label: Text(l10n.bookSeriesNew),
                      selected: isNew,
                      onSelected: (_) => setState(() => _selectedId = null),
                    ),
                ],
              ),
              const SizedBox(height: 16),
            ],
            if (isNew) ...[
              TextField(
                controller: _nameCtrl,
                textCapitalization: TextCapitalization.sentences,
                maxLength: 120,
                decoration: InputDecoration(
                  labelText: l10n.bookSeriesNameLabel,
                  counterText: '',
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _authorCtrl,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(labelText: l10n.bookSeriesAuthorLabel),
              ),
              const SizedBox(height: 8),
            ] else if (_selected != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  l10n.bookSeriesProgress(
                      _selected!.finishedCount, _selected!.displayTotal),
                  style: TextStyle(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.6),
                  ),
                ),
              ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextField(
                    controller: _volumeCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration:
                        InputDecoration(labelText: l10n.bookSeriesVolumeLabel),
                  ),
                ),
                if (isNew) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _totalCtrl,
                      keyboardType: TextInputType.number,
                      decoration:
                          InputDecoration(labelText: l10n.bookSeriesTotalLabel),
                    ),
                  ),
                ],
              ],
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(_error!, style: const TextStyle(color: AppColors.error)),
            ],
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _saving ? null : _save,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.sageGreen,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: _saving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.bookSeriesSave),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
