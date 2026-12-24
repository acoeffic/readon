// lib/pages/reading/story_recall_page.dart
// « Où j'en étais ? » : l'histoire et les personnages jusqu'à la page du
// lecteur. Le filtre anti-spoiler est côté serveur (Edge Function story-recall).

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/app_localizations.dart';
import '../../models/book.dart';
import '../../models/feature_flags.dart';
import '../../models/paywall_result.dart';
import '../../models/story_recall.dart';
import '../../services/ai_service.dart';
import '../../services/analytics_service.dart';
import '../../services/native_paywall_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/constrained_content.dart';

class StoryRecallPage extends StatefulWidget {
  final Book book;
  final int currentPage;

  const StoryRecallPage({
    super.key,
    required this.book,
    required this.currentPage,
  });

  @override
  State<StoryRecallPage> createState() => _StoryRecallPageState();
}

class _StoryRecallPageState extends State<StoryRecallPage> {
  final AiService _ai = AiService();
  late final TextEditingController _page =
      TextEditingController(text: '${widget.currentPage}');
  final TextEditingController _total = TextEditingController();

  StoryRecall? _recall;
  bool _loading = false;
  String? _error;

  bool get _needsTotal => (widget.book.pageCount ?? 0) <= 0;

  @override
  void dispose() {
    _page.dispose();
    _total.dispose();
    super.dispose();
  }

  Future<void> _ask() async {
    final l10n = AppLocalizations.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final page = int.tryParse(_page.text) ?? 0;
    final total =
        _needsTotal ? int.tryParse(_total.text) ?? 0 : widget.book.pageCount!;
    if (page < 1 || page > total) {
      setState(() => _error = l10n.storyRecallPageInvalid);
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _loading = true;
      _error = null;
    });
    unawaited(AnalyticsService().track(AnalyticsEvent.storyRecallRequested));
    final clock = Stopwatch()..start();
    void trackResult(String status) => unawaited(AnalyticsService().track(
          AnalyticsEvent.storyRecallResult,
          properties: {
            'status': status,
            'elapsed_s': clock.elapsed.inSeconds,
          },
        ));

    try {
      final recall = await _ai.recallStory(
        widget.book.id,
        page: page,
        lang: lang,
        totalPages: _needsTotal ? total : null,
      );
      trackResult(recall.status.name);
      if (mounted) setState(() => _recall = recall);
    } on AiPremiumRequiredException {
      trackResult('premium_required');
      if (!mounted) return;
      if (FeatureFlags.isUnlocked(context, Feature.storyRecall)) {
        // Achat tout juste validé, pas encore connu du serveur.
        setState(() => _error = l10n.storyRecallError);
        return;
      }
      final result = await NativePaywallService.present(
        context,
        trigger: 'story_recall',
        highlightedFeature: Feature.storyRecall,
      );
      if (mounted &&
          (result.outcome == PaywallOutcome.purchased ||
              result.outcome == PaywallOutcome.restored)) {
        return _ask();
      }
    } on AiSummaryLimitReachedException {
      trackResult('limit_reached');
      if (mounted) setState(() => _error = l10n.storyRecallLimit);
    } catch (e) {
      debugPrint('Erreur story-recall: $e');
      trackResult('error');
      if (mounted) setState(() => _error = l10n.storyRecallError);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final recall = _recall;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.storyRecallCardTitle)),
      body: SafeArea(
        child: ConstrainedContent(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.book.title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                if (_loading)
                  _buildLoading(l10n)
                else if (recall == null)
                  _buildForm(l10n)
                else ...[
                  switch (recall.status) {
                    StoryRecallStatus.ready => StoryRecallBody(
                        recall: recall,
                        page: int.parse(_page.text),
                      ),
                    StoryRecallStatus.unknown => _buildNotice(
                        l10n.storyRecallUnknownTitle,
                        l10n.storyRecallUnknownBody,
                      ),
                    StoryRecallStatus.tooEarly => _buildNotice(
                        l10n.storyRecallEarlyTitle,
                        l10n.storyRecallEarlyBody,
                      ),
                  },
                  if (recall.status != StoryRecallStatus.unknown)
                    TextButton(
                      onPressed: () => setState(() => _recall = null),
                      child: Text(l10n.storyRecallChangePage),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoading(AppLocalizations l10n) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Column(
          children: [
            const CircularProgressIndicator(color: AppColors.primary),
            const SizedBox(height: 20),
            Text(
              l10n.storyRecallLoading,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.storyRecallLoadingDetail,
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).hintColor),
            ),
          ],
        ),
      );

  Widget _buildForm(AppLocalizations l10n) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.storyRecallCardBody,
            style: const TextStyle(fontSize: 15, height: 1.4),
          ),
          const SizedBox(height: 20),
          _numberField(_page, l10n.storyRecallPageLabel),
          if (_needsTotal) ...[
            const SizedBox(height: 12),
            _numberField(_total, l10n.storyRecallTotalLabel),
          ],
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(_error!, style: const TextStyle(color: AppColors.error)),
          ],
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _ask,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Text(l10n.storyRecallStart),
          ),
        ],
      );

  Widget _numberField(TextEditingController controller, String label) =>
      TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(5),
        ],
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      );

  Widget _buildNotice(String title, String body) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          children: [
            const Icon(Icons.auto_stories, size: 44, color: AppColors.primary),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, height: 1.4),
            ),
          ],
        ),
      );
}

/// Le rappel lui-même : ce qui vient de se passer d'abord, puis le début, puis
/// les personnages, avec une recherche par nom.
class StoryRecallBody extends StatefulWidget {
  final StoryRecall recall;
  final int page;

  const StoryRecallBody({super.key, required this.recall, required this.page});

  @override
  State<StoryRecallBody> createState() => _StoryRecallBodyState();
}

class _StoryRecallBodyState extends State<StoryRecallBody> {
  static const _latestCount = 3;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hint = TextStyle(color: Theme.of(context).hintColor, height: 1.4);
    final events = widget.recall.events;
    final split =
        events.length > _latestCount ? events.length - _latestCount : 0;
    final characters = widget.recall.search(_query);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.storyRecallUpToPage(widget.page), style: hint),
        const SizedBox(height: 16),
        _title(l10n.storyRecallLatest),
        ...events.skip(split).map(_event),
        if (split > 0) ...[
          const SizedBox(height: 12),
          _title(l10n.storyRecallEarlier),
          ...events.take(split).map(_event),
        ],
        if (widget.recall.characters.isNotEmpty) ...[
          const SizedBox(height: 12),
          _title(l10n.storyRecallCharacters),
          TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: l10n.storyRecallSearch,
              prefixIcon: const Icon(Icons.search),
              border: const OutlineInputBorder(),
              isDense: true,
            ),
          ),
          const SizedBox(height: 12),
          if (characters.isEmpty) Text(l10n.storyRecallNoCharacter, style: hint),
          ...characters.map(_character),
        ],
        const SizedBox(height: 16),
        Text(l10n.storyRecallDisclaimer, style: hint.copyWith(fontSize: 12)),
      ],
    );
  }

  Widget _title(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
      );

  Widget _event(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 7, right: 10),
              child: Icon(Icons.circle, size: 7, color: AppColors.primary),
            ),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(fontSize: 15, height: 1.4),
              ),
            ),
          ],
        ),
      );

  Widget _character(StoryCharacter c) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              c.name,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 2),
            Text(
              [c.who, ...c.facts].join(' '),
              style: const TextStyle(fontSize: 14, height: 1.4),
            ),
          ],
        ),
      );
}
