import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/book.dart';
import '../../../widgets/cached_book_cover.dart';
import '../../../l10n/app_localizations.dart';
import '../../../services/first_session_reminder_service.dart';

class StepFirstSession extends StatelessWidget {
  final Book? selectedBook;
  final VoidCallback onStartSession;
  /// « Sans rappel » : on quitte l'onboarding sans rien programmer.
  final VoidCallback onSkip;

  /// Un créneau a été choisi à la place de lire maintenant : l'appelant
  /// programme le rappel (et demande la permission notifications).
  final ValueChanged<FirstSessionReminderSlot> onRemind;

  const StepFirstSession({
    super.key,
    required this.selectedBook,
    required this.onStartSession,
    required this.onSkip,
    required this.onRemind,
  });

  String _slotLabel(AppLocalizations l10n, FirstSessionReminderSlot slot) =>
      switch (slot) {
        FirstSessionReminderSlot.tonight => l10n.onboardingReminderTonight,
        FirstSessionReminderSlot.tomorrowMorning =>
          l10n.onboardingReminderTomorrowMorning,
        FirstSessionReminderSlot.tomorrowEvening =>
          l10n.onboardingReminderTomorrowEvening,
      };

  @override
  Widget build(BuildContext context) {
    // Sans livre sélectionné (ajout sauté / import Kindle vide), on n'affiche
    // pas un CTA « Lire » trompeur qui ne lance aucune session : on présente
    // un écran de fin clair qui termine l'onboarding.
    return selectedBook == null
        ? _buildNoBook(context)
        : _buildWithBook(context);
  }

  Widget _buildWithBook(BuildContext context) {
    final book = selectedBook!;
    final l10n = AppLocalizations.of(context);
    final slots = FirstSessionReminderSlot.availableAt(DateTime.now());
    final defaultSlot = slots.first;
    final otherSlots = slots.skip(1).toList();
    return Padding(
      padding: const EdgeInsets.all(AppSpace.l),
      child: Column(
        children: [
          const Spacer(),
          CachedBookCover(
            imageUrl: book.coverUrl,
            isbn: book.isbn,
            googleId: book.googleId,
            title: book.title,
            author: book.author,
            // 120×180 (au lieu de 140×210) : place pour le second bouton sur
            // les petits écrans.
            width: 120,
            height: 180,
            borderRadius: BorderRadius.circular(AppRadius.m),
          ),
          const SizedBox(height: AppSpace.l),
          Text(
            book.title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
          ),
          if (book.author != null) ...[
            const SizedBox(height: AppSpace.xs),
            Text(
              book.author!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Colors.black54),
            ),
          ],
          const SizedBox(height: AppSpace.l),
          // 15/12/2026 : la question est posée AVANT le chrono. Sur 82
          // inscrits iOS de novembre arrivés ici, 19 ont appuyé sur « Lire »
          // et ~4 seulement ont fait une vraie session : les autres n'avaient
          // pas leur livre et ressortaient du chrono en une minute. Le « non »
          // mène désormais à un rappel (11 sur 17 lisent ensuite), plus au
          // petit lien « Sans rappel » choisi par la moitié en 7 secondes.
          Text(
            l10n.onboardingBookInHandQuestion,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: AppSpace.s),
          Text(
            l10n.onboardingBookInHandHint,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
              height: 1.4,
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(vertical: AppSpace.m),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
              onPressed: onStartSession,
              icon: const Icon(Icons.play_arrow_rounded, size: 24),
              label: Text(
                l10n.onboardingBookInHandYes,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(height: AppSpace.s),
          // « Non » = rappel au premier créneau disponible (« Ce soir 21h »
          // avant 20h), en un tap. Les autres créneaux et « Sans rappel »
          // restent accessibles en dessous, en secondaire.
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                padding: const EdgeInsets.symmetric(vertical: AppSpace.m),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
              onPressed: () => onRemind(defaultSlot),
              icon: const Icon(Icons.notifications_active_outlined, size: 22),
              label: Text(
                l10n.onboardingBookInHandNo(_slotLabel(l10n, defaultSlot)),
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          if (otherSlots.isNotEmpty) ...[
            const SizedBox(height: AppSpace.s),
            Text(
              l10n.onboardingReminderPick,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpace.xs),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSpace.s,
              runSpacing: AppSpace.xs,
              children: [
                for (final slot in otherSlots)
                  ActionChip(
                    label: Text(_slotLabel(l10n, slot)),
                    onPressed: () => onRemind(slot),
                  ),
              ],
            ),
          ],
          TextButton(
            onPressed: onSkip,
            child: Text(
              l10n.onboardingReminderNone,
              style: const TextStyle(
                  color: AppColors.textSecondary, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoBook(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.all(AppSpace.l),
      child: Column(
        children: [
          const Spacer(),
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.auto_stories_rounded,
              size: 48,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSpace.l),
          Text(
            l10n.onboardingNoBookTitle,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
          ),
          const SizedBox(height: AppSpace.s),
          Text(
            l10n.onboardingNoBookBody,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black54,
              height: 1.4,
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(vertical: AppSpace.m),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
              // onStartSession route vers _completeOnboarding quand le livre
              // est null — termine l'onboarding proprement.
              onPressed: onStartSession,
              icon: const Icon(Icons.check_rounded, size: 24),
              label: Text(
                l10n.onboardingNoBookCta,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(height: AppSpace.m),
        ],
      ),
    );
  }
}
