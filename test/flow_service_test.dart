import 'package:flutter_test/flutter_test.dart';
import 'package:lexday/services/flow_service.dart';

void main() {
  final now = DateTime(2026, 12, 25, 14);
  DateTime day(int d) => DateTime(2026, 12, d);

  int current(List<DateTime> read, [List<DateTime> frozen = const []]) =>
      FlowService.calculateFlowWithFreezes(read, frozen, clock: now)['current']!;

  group('flow affiché sur le timer', () {
    test('pas encore lu aujourd\'hui : la série jusqu\'à hier est gardée', () {
      expect(current([day(24), day(23), day(22)]), 3);
    });

    test('déjà lu aujourd\'hui : aujourd\'hui compte, au-delà de 2 jours', () {
      expect(current([day(25), day(24), day(23), day(22)]), 4);
    });

    test('un jour gelé ne casse pas la série', () {
      expect(current([day(24), day(23), day(20)], [day(22), day(21)]), 5);
    });

    test('ni lu ni gelé hier : la série est à zéro', () {
      expect(current([day(23), day(22)]), 0);
    });
  });
}
