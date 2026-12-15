// lib/widgets/first_session_reminder_sheet.dart
//
// Feuille « Pas ton livre sous la main ? » présentée après une PREMIÈRE
// session trop courte (< kMinFirstSessionDuration) ou abandonnée.
//
// Diagnostic du 15/12/2026 : la plupart des inscrits qui lancent le chrono à
// la fin de l'onboarding sans leur livre ressortent en une minute. Plutôt que
// de les laisser repartir sans rien, on leur propose le même choix de moment
// qu'en fin d'onboarding : c'est la sortie qui convertit le mieux (11 sur 17
// ont lu ensuite, contre 19 sur 43 avec « Sans rappel »).

import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/analytics_service.dart';
import '../services/first_session_reminder_service.dart';
import '../services/push_notification_service.dart';
import '../theme/app_theme.dart';

/// D'où vient la feuille : propriété `trigger` de l'event PostHog.
enum FirstSessionRetryTrigger {
  shortSession('short_session'),
  abandon('abandon');

  final String analyticsValue;
  const FirstSessionRetryTrigger(this.analyticsValue);
}

/// Présente la feuille, puis programme le rappel si un moment est choisi
/// (popup système notifications comprise, si elle peut encore être posée).
/// Ne lève jamais : un échec se traduit par `scheduled: false`.
Future<void> showFirstSessionReminderSheet(
  BuildContext context, {
  required String? bookTitle,
  required FirstSessionRetryTrigger trigger,
}) async {
  final l10n = AppLocalizations.of(context);
  final slot = await showModalBottomSheet<FirstSessionReminderSlot>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _FirstSessionReminderSheet(),
  );

  var scheduled = false;
  if (slot != null) {
    try {
      final push = PushNotificationService();
      if (await push.canStillAskPermission()) {
        await push.promptPermissionAndRegister();
      }
      scheduled = await FirstSessionReminderService.schedule(
        slot: slot,
        title: l10n.onboardingReminderNotifTitle,
        body: bookTitle != null && bookTitle.isNotEmpty
            ? l10n.onboardingReminderNotifBody(bookTitle)
            : l10n.firstSessionRetryNotifBody,
      );
    } catch (e) {
      debugPrint('First session retry reminder error: $e');
    }
  }

  unawaited(AnalyticsService().track(
    AnalyticsEvent.firstSessionRetryReminder,
    properties: {
      'trigger': trigger.analyticsValue,
      'answer': slot?.analyticsValue ?? 'none',
      'scheduled': scheduled,
    },
  ));
}

class _FirstSessionReminderSheet extends StatelessWidget {
  const _FirstSessionReminderSheet();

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
    final l10n = AppLocalizations.of(context);
    final slots = FirstSessionReminderSlot.availableAt(DateTime.now());
    final primary = slots.first;
    final others = slots.skip(1);

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                l10n.firstSessionRetryTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.firstSessionRetryBody,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 15, height: 1.4),
              ),
              const SizedBox(height: 22),
              FilledButton.icon(
                onPressed: () => Navigator.pop(context, primary),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.notifications_active_outlined,
                    color: Colors.white),
                label: Text(
                  l10n.onboardingRemindMeAt(_slotLabel(l10n, primary)),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              if (others.isNotEmpty) ...[
                const SizedBox(height: 10),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: AppSpace.s,
                  runSpacing: AppSpace.xs,
                  children: [
                    for (final slot in others)
                      ActionChip(
                        label: Text(_slotLabel(l10n, slot)),
                        onPressed: () => Navigator.pop(context, slot),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 6),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  l10n.onboardingReminderNone,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
