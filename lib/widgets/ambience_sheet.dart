import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/ambience.dart';
import '../models/feature_flags.dart';
import '../models/paywall_result.dart';
import '../providers/subscription_provider.dart';
import '../services/ambience_service.dart';
import '../services/native_paywall_service.dart';
import '../theme/app_theme.dart';

/// Ligne « Ambiance de lecture » de la page du chrono.
class AmbienceTile extends StatelessWidget {
  const AmbienceTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final service = AmbienceService.instance;
    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final current = service.current;
        return Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            onTap: () => showAmbienceSheet(context),
            leading: Icon(
              current?.icon ?? Icons.graphic_eq_rounded,
              color: AppColors.primary,
            ),
            title: Text(
              l.ambienceTitle,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2D2D2D),
              ),
            ),
            subtitle: Text(
              current?.label(l) ?? l.ambienceNone,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
            trailing:
                Icon(Icons.chevron_right_rounded, color: Colors.grey.shade400),
          ),
        );
      },
    );
  }
}

Future<void> showAmbienceSheet(BuildContext context) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.bgLight,
    constraints: const BoxConstraints(maxWidth: 600),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => const AmbienceSheet(),
  );
  // Un extrait ne survit pas à la feuille.
  await AmbienceService.instance.stopPreview();
}

class AmbienceSheet extends StatelessWidget {
  const AmbienceSheet({super.key, this.service});

  /// Remplaçable dans les tests.
  final AmbienceService? service;

  static const _sleepMinutes = [15, 30, 60];

  AmbienceService get _service => service ?? AmbienceService.instance;

  void _play(AppLocalizations l, Ambience ambience) {
    unawaited(_service.play(
      ambience,
      notificationTitle: l.ambienceTitle,
      notificationText: ambience.label(l),
    ));
  }

  Future<void> _unlock(BuildContext context, Ambience ambience) async {
    final l = AppLocalizations.of(context);
    await _service.stopPreview();
    if (!context.mounted) return;
    final result = await NativePaywallService.present(
      context,
      trigger: 'ambience',
      highlightedFeature: Feature.ambience,
    );
    if (result.outcome == PaywallOutcome.purchased ||
        result.outcome == PaywallOutcome.restored) {
      _play(l, ambience);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final unlocked = FeatureFlags.isAvailable(
      Feature.ambience,
      isPremium: context.watch<SubscriptionProvider>().isPremium,
    );
    // Feuille toujours claire, comme la page du chrono.
    const ink = Color(0xFF2D2D2D);
    return Theme(
      data: ThemeData.light(useMaterial3: true).copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      ),
      child: Material(
        color: Colors.transparent,
        child: ListenableBuilder(
          listenable: _service,
          builder: (context, _) {
            final current = _service.current;
            final preview = _service.preview;
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(8, 20, 8, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      l.ambienceTitle,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: ink,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ListTile(
                    leading: const Icon(Icons.volume_off_outlined),
                    title: Text(l.ambienceNone),
                    selected: current == null && preview == null,
                    trailing: current == null && preview == null
                        ? const Icon(Icons.check_rounded)
                        : null,
                    onTap: () => unawaited(_service.stop()),
                  ),
                  for (final ambience in Ambience.values)
                    _row(
                      context,
                      l,
                      ambience,
                      locked: !unlocked && !ambience.isFree,
                    ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.ambienceSleepTitle,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: ink,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            _sleepChip(l.ambienceSleepSession, null),
                            for (final m in _sleepMinutes)
                              _sleepChip(
                                l.ambienceSleepMinutes(m),
                                Duration(minutes: m),
                              ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l.ambienceCredit,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _row(
    BuildContext context,
    AppLocalizations l,
    Ambience ambience, {
    required bool locked,
  }) {
    final previewing = _service.preview == ambience;
    final selected =
        previewing || (_service.preview == null && _service.current == ambience);
    return ListTile(
      leading: Icon(ambience.icon),
      title: Text(ambience.label(l)),
      subtitle: previewing ? Text(l.ambiencePreviewHint) : null,
      selected: selected,
      trailing: previewing
          ? FilledButton(
              onPressed: () => _unlock(context, ambience),
              child: Text(l.ambienceUnlock),
            )
          : locked
              ? const Icon(Icons.lock_outline_rounded, size: 20)
              : selected
                  ? const Icon(Icons.check_rounded)
                  : null,
      onTap: () {
        if (!locked) {
          _play(l, ambience);
        } else if (previewing) {
          unawaited(_service.stopPreview());
        } else {
          unawaited(_service.playPreview(ambience));
        }
      },
    );
  }

  Widget _sleepChip(String label, Duration? after) => ChoiceChip(
        label: Text(label),
        selected: _service.sleepAfter == after,
        onSelected: (_) => _service.setSleepTimer(after),
      );
}
