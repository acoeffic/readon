import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_localizations.dart';
import '../models/book.dart';
import '../models/feature_flags.dart';
import '../models/paywall_result.dart';
import '../models/reading_sheet.dart';
import '../pages/reading/book_recap_page.dart';
import '../providers/subscription_provider.dart';
import '../services/ai_service.dart';
import '../services/analytics_service.dart';
import '../services/native_paywall_service.dart';
import '../theme/app_theme.dart';

/// Porte d'entrée de la fiche de fin de livre. Invisible tant que l'état
/// n'est pas connu, et pour un livre que le lecteur n'a pas lui-même terminé
/// (la page de bilan s'ouvre aussi depuis l'activité d'un ami).
class BookRecapCard extends StatefulWidget {
  final Book book;
  final bool isDark;

  const BookRecapCard({super.key, required this.book, required this.isDark});

  @override
  State<BookRecapCard> createState() => _BookRecapCardState();
}

class _BookRecapCardState extends State<BookRecapCard> {
  final AiService _ai = AiService();
  bool _visible = false;
  bool _freeUsed = false;
  ReadingSheet? _sheet;

  bool get _isPremium => context.read<SubscriptionProvider>().isPremium;

  @override
  void initState() {
    super.initState();
    _load(track: true);
  }

  Future<void> _load({bool track = false}) async {
    try {
      final client = Supabase.instance.client;
      final userId = client.auth.currentUser?.id;
      if (userId == null) return;
      final row = await client
          .from('user_books')
          .select('status')
          .eq('user_id', userId)
          .eq('book_id', widget.book.id)
          .maybeSingle();
      if (row?['status'] != 'finished') return;

      final sheet = await _ai.getCachedReadingSheet(widget.book.id);
      final freeUsed = await _ai.hasUsedFreeBookRecap();
      if (!mounted) return;
      setState(() {
        _sheet = sheet;
        _freeUsed = freeUsed;
        _visible = true;
      });
      if (track && sheet == null) {
        unawaited(AnalyticsService().track(
          AnalyticsEvent.bookRecapOfferShown,
          properties: {
            'locked': freeUsed && !_isPremium,
            'is_premium': _isPremium,
          },
        ));
      }
    } catch (e) {
      debugPrint('Erreur BookRecapCard: $e');
    }
  }

  Future<void> _open() async {
    if (_sheet == null && _freeUsed && !_isPremium) {
      final result = await NativePaywallService.present(
        context,
        trigger: 'book_recap',
        highlightedFeature: Feature.readingSheet,
      );
      if (!mounted ||
          (result.outcome != PaywallOutcome.purchased &&
              result.outcome != PaywallOutcome.restored)) {
        return;
      }
    }
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BookRecapPage(book: widget.book, initialSheet: _sheet),
      ),
    );
    if (mounted) await _load();
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final isPremium = context.watch<SubscriptionProvider>().isPremium;
    final hasSheet = _sheet != null;
    final locked = !hasSheet && _freeUsed && !isPremium;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: widget.isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.l),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            hasSheet ? l10n.myReadingSheet : l10n.recapCardTitle,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color:
                  widget.isDark ? AppColors.textPrimaryDark : Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            hasSheet ? _sheet!.summary : l10n.recapCardBody,
            maxLines: hasSheet ? 3 : null,
            overflow: hasSheet ? TextOverflow.ellipsis : null,
            style: TextStyle(
              fontSize: 14,
              height: 1.4,
              color: widget.isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondary,
            ),
          ),
          if (!hasSheet && !isPremium && !_freeUsed) ...[
            const SizedBox(height: 8),
            Text(
              l10n.recapFirstFree,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.sageGreen,
              ),
            ),
          ],
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _open,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              icon: Icon(
                locked
                    ? Icons.lock_outline
                    : hasSheet
                        ? Icons.menu_book
                        : Icons.auto_awesome,
                size: 18,
              ),
              label: Text(hasSheet ? l10n.recapView : l10n.recapStart),
            ),
          ),
        ],
      ),
    );
  }
}
