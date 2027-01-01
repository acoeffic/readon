import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:lexday/services/session_pause_service.dart';

void main() {
  late SessionPauseService service;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    service = SessionPauseService();
  });

  test('pause restée d\'une session précédente : ignorée, fin jamais avant le début',
      () async {
    final start = DateTime.now().subtract(const Duration(minutes: 36));
    // Pause ouverte deux jours plus tôt, jamais effacée (cas du 29/12/2026).
    await service.savePauseStart(
        DateTime.now().subtract(const Duration(hours: 47)));

    final pause = await service.getTotalPauseDuration(sessionStart: start);
    expect(pause, Duration.zero);

    final end = await service.effectiveEnd(start);
    expect(end.isBefore(start), isFalse);
    expect(end.difference(start).inMinutes, 36);
  });

  test('cumul plus long que la session : ignoré', () async {
    SharedPreferences.setMockInitialValues(
        {'session_accumulated_pause_secs': 3 * 3600});
    final start = DateTime.now().subtract(const Duration(minutes: 20));

    final pause = await service.getTotalPauseDuration(sessionStart: start);
    expect(pause, Duration.zero);
    final elapsed = await service.effectiveElapsed(start);
    expect(elapsed.inMinutes, 20);
  });

  test('pauses de la session en cours : toujours déduites', () async {
    SharedPreferences.setMockInitialValues(
        {'session_accumulated_pause_secs': 5 * 60});
    final start = DateTime.now().subtract(const Duration(minutes: 30));
    await service.savePauseStart(
        DateTime.now().subtract(const Duration(minutes: 10)));

    final pause = await service.getTotalPauseDuration(sessionStart: start);
    expect(pause.inMinutes, 15);
    final elapsed = await service.effectiveElapsed(start);
    expect(elapsed.inMinutes, 15);
  });

  test('sans début connu : ancien calcul inchangé', () async {
    SharedPreferences.setMockInitialValues(
        {'session_accumulated_pause_secs': 3 * 3600});
    final pause = await service.getTotalPauseDuration();
    expect(pause.inHours, 3);
  });
}
