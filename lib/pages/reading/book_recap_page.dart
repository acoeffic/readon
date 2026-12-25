// lib/pages/reading/book_recap_page.dart
// Fiche de fin de livre : 3 questions, à l'écrit ou à la voix, puis la fiche
// rédigée par Muse et ses rappels.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:record/record.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../l10n/app_localizations.dart';
import '../../models/book.dart';
import '../../models/feature_flags.dart';
import '../../models/reading_sheet.dart';
import '../../providers/subscription_provider.dart';
import '../../services/ai_service.dart';
import '../../services/analytics_service.dart';
import '../../services/book_recap_reminder_service.dart';
import '../../services/native_paywall_service.dart';
import '../../services/push_notification_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/constrained_content.dart';
import '../../widgets/reading_sheet_body.dart';
import '../books/reading_sheet_share_service.dart';

/// Même seuil que le serveur (`MIN_TOTAL_CHARS`), espaces exclus.
const int kMinRecapChars = 20;

bool hasEnoughRecapMaterial(Iterable<String> answers) =>
    answers.fold<int>(
        0, (n, a) => n + a.replaceAll(RegExp(r'\s'), '').length) >=
    kMinRecapChars;

class BookRecapPage extends StatefulWidget {
  final Book book;

  /// Fiche existante : affichée directement. Sinon, on pose les questions.
  final ReadingSheet? initialSheet;

  const BookRecapPage({super.key, required this.book, this.initialSheet});

  @override
  State<BookRecapPage> createState() => _BookRecapPageState();
}

class _BookRecapPageState extends State<BookRecapPage> {
  static const _questionCount = 3;
  static const _maxRecording = Duration(minutes: 3);

  final AiService _ai = AiService();
  final List<TextEditingController> _answers =
      List.generate(_questionCount, (_) => TextEditingController());

  ReadingSheet? _sheet;
  late bool _editing = widget.initialSheet == null;
  int _step = 0;
  bool _generating = false;
  bool _usedVoice = false;
  bool _reminderOn = false;

  AudioRecorder? _recorder;
  Timer? _recordingTimer;
  bool _transcribing = false;

  bool get _recording => _recorder != null;
  bool get _busy => _recording || _transcribing || _generating;

  String get _draftKey =>
      'book_recap_draft_${Supabase.instance.client.auth.currentUser?.id}'
      '_${widget.book.id}';

  @override
  void initState() {
    super.initState();
    _sheet = widget.initialSheet;
    if (_sheet != null) {
      _refreshReminder();
    } else {
      unawaited(AnalyticsService().track(AnalyticsEvent.bookRecapStarted));
      _restoreDraft();
    }
  }

  @override
  void dispose() {
    _recordingTimer?.cancel();
    final recorder = _recorder;
    if (recorder != null) unawaited(_discardRecording(recorder));
    for (final c in _answers) {
      c.dispose();
    }
    super.dispose();
  }

  // ── Brouillon : une réponse dictée ne doit pas se perdre sur un retour ──

  Future<void> _restoreDraft() async {
    try {
      final raw = (await SharedPreferences.getInstance()).getString(_draftKey);
      if (raw == null || !mounted) return;
      final saved = (jsonDecode(raw) as List).cast<String>();
      for (var i = 0; i < _questionCount && i < saved.length; i++) {
        if (_answers[i].text.isEmpty) _answers[i].text = saved[i];
      }
      setState(() {});
    } catch (e) {
      debugPrint('Erreur brouillon de fiche: $e');
    }
  }

  Future<void> _saveDraft() async {
    final value = jsonEncode([for (final c in _answers) c.text]);
    await (await SharedPreferences.getInstance()).setString(_draftKey, value);
  }

  // ── Dictée ──

  Future<void> _startRecording() async {
    final l10n = AppLocalizations.of(context);
    FocusScope.of(context).unfocus();
    if (!(await Permission.microphone.request()).isGranted) {
      _snack(l10n.micPermissionRequired);
      return;
    }
    if (!mounted || _busy) return;
    final recorder = AudioRecorder();
    setState(() => _recorder = recorder);
    try {
      final dir = await getTemporaryDirectory();
      await recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          bitRate: 64000,
          numChannels: 1,
        ),
        path: '${dir.path}/book_recap_'
            '${DateTime.now().millisecondsSinceEpoch}.m4a',
      );
      // Page quittée pendant l'ouverture du micro : dispose() a déjà la main.
      if (!mounted) return;
      _recordingTimer = Timer(_maxRecording, _stopRecording);
    } catch (e) {
      debugPrint('Erreur démarrage dictée: $e');
      unawaited(recorder.dispose());
      if (mounted) setState(() => _recorder = null);
      _snack(l10n.recapVoiceError);
    }
  }

  Future<void> _stopRecording() async {
    final recorder = _recorder;
    if (recorder == null) return;
    final l10n = AppLocalizations.of(context);
    final controller = _answers[_step];
    _recordingTimer?.cancel();
    setState(() {
      _recorder = null;
      _transcribing = true;
    });
    File? file;
    try {
      final path = await recorder.stop();
      if (path == null) throw StateError('aucun enregistrement');
      file = File(path);
      final text = await _ai.transcribeRecapAnswer(await file.readAsBytes());
      if (!mounted) return;
      if (text.isEmpty) {
        _snack(l10n.recapVoiceError);
      } else {
        final before = controller.text.trim();
        controller.text = before.isEmpty ? text : '$before $text';
        _usedVoice = true;
        await _saveDraft();
      }
    } on AiPremiumRequiredException {
      await _showPaywall();
    } catch (e) {
      debugPrint('Erreur dictée: $e');
      _snack(l10n.recapVoiceError);
    } finally {
      unawaited(recorder.dispose());
      file?.delete().ignore();
      if (mounted) setState(() => _transcribing = false);
    }
  }

  static Future<void> _discardRecording(AudioRecorder recorder) async {
    try {
      await recorder.cancel(); // arrête et supprime le fichier
    } catch (_) {
    } finally {
      await recorder.dispose();
    }
  }

  // ── Fiche ──

  List<String> _questions(AppLocalizations l10n) =>
      [l10n.recapQuestion1, l10n.recapQuestion2, l10n.recapQuestion3];

  Future<void> _next() async {
    FocusScope.of(context).unfocus();
    if (_step < _questionCount - 1) {
      setState(() => _step++);
      return;
    }
    await _generate();
  }

  Future<void> _generate() async {
    final l10n = AppLocalizations.of(context);
    if (!hasEnoughRecapMaterial(_answers.map((c) => c.text))) {
      _snack(l10n.recapTooShort);
      return;
    }
    final questions = _questions(l10n);
    final answers = [
      for (var i = 0; i < _questionCount; i++)
        if (_answers[i].text.trim().isNotEmpty)
          ReaderAnswer(question: questions[i], answer: _answers[i].text.trim()),
    ];
    final isPremium = context.read<SubscriptionProvider>().isPremium;
    final isFirst = _sheet == null;

    setState(() => _generating = true);
    try {
      final sheet = await _ai.generateBookRecap(widget.book.id, answers);
      unawaited(AnalyticsService().track(
        AnalyticsEvent.bookRecapCreated,
        properties: {
          'answers': answers.length,
          'voice': _usedVoice,
          'is_premium': isPremium,
        },
      ));
      unawaited(SharedPreferences.getInstance()
          .then((prefs) => prefs.remove(_draftKey)));
      // Première fiche du livre : rappels posés d'office si les notifications
      // sont permises. Ensuite, on respecte le choix du lecteur.
      if (isFirst || _reminderOn) await _schedule(sheet, l10n);
      if (!mounted) return;
      setState(() {
        _sheet = sheet;
        _editing = false;
      });
      await _refreshReminder();
    } on AiPremiumRequiredException {
      await _showPaywall();
    } catch (e) {
      debugPrint('Erreur fiche de fin de livre: $e');
      _snack(l10n.recapError);
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  Future<void> _editAnswers() async {
    if (!FeatureFlags.isUnlocked(context, Feature.readingSheet)) {
      await _showPaywall();
      return;
    }
    final questions = _questions(AppLocalizations.of(context));
    final saved = _sheet?.readerAnswers ?? const <ReaderAnswer>[];
    // Appariées par question ; à défaut (langue changée depuis), par ordre.
    final sameLanguage = saved.every((a) => questions.contains(a.question));
    for (var i = 0; i < _questionCount; i++) {
      final match = sameLanguage
          ? saved.where((a) => a.question == questions[i])
          : saved.skip(i).take(1);
      _answers[i].text = match.isEmpty ? '' : match.first.answer;
    }
    setState(() {
      _step = 0;
      _editing = true;
    });
  }

  Future<void> _showPaywall() async {
    if (!mounted) return;
    // Déjà abonné côté app, mais le serveur ne le sait pas encore (achat tout
    // juste validé) : ne pas lui revendre ce qu'il vient de payer.
    if (context.read<SubscriptionProvider>().isPremium) {
      _snack(AppLocalizations.of(context).recapError);
      return;
    }
    await NativePaywallService.present(
      context,
      trigger: 'book_recap',
      highlightedFeature: Feature.readingSheet,
    );
  }

  // ── Rappels ──

  Future<bool> _schedule(ReadingSheet sheet, AppLocalizations l10n) =>
      BookRecapReminderService.schedule(
        bookId: widget.book.id,
        title: l10n.recapReminderTitle(widget.book.title),
        takeaways: sheet.takeaways,
      );

  Future<void> _refreshReminder() async {
    final on = await BookRecapReminderService.isScheduled(widget.book.id);
    if (mounted) setState(() => _reminderOn = on);
  }

  Future<void> _toggleReminder(bool on) async {
    final l10n = AppLocalizations.of(context);
    if (!on) {
      await BookRecapReminderService.cancel(widget.book.id);
    } else {
      final push = PushNotificationService();
      if (await push.canStillAskPermission()) {
        await push.promptPermissionAndRegister();
      }
      if (!await _schedule(_sheet!, l10n)) _snack(l10n.recapReminderDenied);
    }
    await _refreshReminder();
  }

  void _snack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  // ── UI ──

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.myReadingSheet)),
      body: ConstrainedContent(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: _generating
                ? _buildGenerating(l10n)
                : _editing
                    ? _buildQuestion(l10n)
                    : _buildSheet(l10n, _sheet!),
          ),
        ),
      ),
    );
  }

  Widget _buildGenerating(AppLocalizations l10n) => Padding(
        padding: const EdgeInsets.only(top: 120),
        child: Center(
          child: Column(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 20),
              Text(l10n.recapGenerating, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      );

  Widget _buildQuestion(AppLocalizations l10n) {
    final isLast = _step == _questionCount - 1;
    final isEmpty = _answers[_step].text.trim().isEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LinearProgressIndicator(
          value: (_step + 1) / _questionCount,
          color: AppColors.primary,
          backgroundColor: AppColors.primary.withValues(alpha: 0.15),
        ),
        const SizedBox(height: 24),
        Text(
          widget.book.title,
          style: TextStyle(fontSize: 13, color: Theme.of(context).hintColor),
        ),
        const SizedBox(height: 6),
        Text(
          _questions(l10n)[_step],
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 20),
        TextField(
          key: ValueKey(_step),
          controller: _answers[_step],
          enabled: !_recording && !_transcribing,
          minLines: 5,
          maxLines: 10,
          maxLength: 3000,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            hintText: l10n.recapAnswerHint,
            counterText: '',
            border: const OutlineInputBorder(),
          ),
          onChanged: (_) {
            setState(() {});
            unawaited(_saveDraft());
          },
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: _transcribing
              ? null
              : _recording
                  ? _stopRecording
                  : _startRecording,
          icon: _transcribing
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Icon(
                  _recording ? Icons.stop_circle : Icons.mic_none,
                  color: _recording ? AppColors.error : null,
                ),
          label: Text(
            _transcribing
                ? l10n.transcriptionInProgress
                : _recording
                    ? l10n.recapStopDictation
                    : l10n.recapDictate,
          ),
        ),
        if (_recording) ...[
          const SizedBox(height: 8),
          Text(l10n.recordingInProgress, textAlign: TextAlign.center),
        ],
        const SizedBox(height: 24),
        FilledButton(
          onPressed: _busy ? null : _next,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: Text(
            isLast
                ? l10n.recapStart
                : isEmpty
                    ? l10n.recapSkip
                    : l10n.recapNext,
          ),
        ),
        if (_step > 0)
          TextButton(
            onPressed: _busy ? null : () => setState(() => _step--),
            child: Text(l10n.recapBack),
          ),
      ],
    );
  }

  Widget _buildSheet(AppLocalizations l10n, ReadingSheet sheet) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.book.title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
          if (widget.book.author != null) ...[
            const SizedBox(height: 4),
            Text(
              widget.book.author!,
              style: TextStyle(color: Theme.of(context).hintColor),
            ),
          ],
          const SizedBox(height: 20),
          ReadingSheetBody(sheet: sheet),
          if (sheet.takeaways.isNotEmpty)
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.recapReminderToggle),
              subtitle: Text(l10n.recapReminderDetail),
              value: _reminderOn,
              onChanged: _toggleReminder,
            ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => showReadingSheetShareSheet(
              context: context,
              book: widget.book,
              readingSheet: sheet,
            ),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.share_outlined, size: 18),
            label: Text(l10n.share),
          ),
          TextButton(
            onPressed: _editAnswers,
            child: Text(l10n.recapEditAnswers),
          ),
        ],
      );
}
