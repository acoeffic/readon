import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:lexday/utils/device_l10n.dart';
import 'package:timezone/timezone.dart' as tz;

import 'notification_permission.dart';

/// Rappels locaux d'une fiche de fin de livre : une idée à retenir une
/// semaine après, une autre un mois après.
///
/// S'appuie sur le plugin initialisé par `MonthlyNotificationService` et ne
/// présente jamais la popup de permission.
class BookRecapReminderService {
  BookRecapReminderService._();

  static const String _payloadPrefix = 'book_recap:';
  static const String _channelId = 'book_recap_reminder';

  /// Loin des identifiants fixes des autres rappels (1001 à 4002).
  static const int _baseId = 5000000;
  static const int _hour = 19;

  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  /// Livre visé par un payload ou une route `book_recap:<id>`, sinon `null`.
  static int? bookIdFromPayload(String payload) =>
      payload.startsWith(_payloadPrefix)
          ? int.tryParse(payload.substring(_payloadPrefix.length))
          : null;

  /// Dates des rappels : 7 et 30 jours après [now], en début de soirée.
  @visibleForTesting
  static List<DateTime> reminderDates(DateTime now) => [
        for (final days in const [7, 30])
          DateTime(now.year, now.month, now.day + days, _hour),
      ];

  static int _id(int bookId, int index) =>
      _baseId + (bookId % 100000000) * 2 + index;

  /// Programme les deux rappels (et remplace ceux du même livre). Retourne
  /// `false` sans rien poser si les notifications ne sont pas permises.
  static Future<bool> schedule({
    required int bookId,
    required String title,
    required List<String> takeaways,
  }) async {
    try {
      if (takeaways.isEmpty || !await hasNotificationPermission()) return false;

      final dates = reminderDates(DateTime.now());
      for (var i = 0; i < dates.length; i++) {
        await _plugin.zonedSchedule(
          _id(bookId, i),
          title,
          takeaways[i % takeaways.length],
          tz.TZDateTime.from(dates[i], tz.local),
          NotificationDetails(
            android: AndroidNotificationDetails(
              _channelId,
              deviceL10n().reminderChannelBookRecap,
              channelDescription: deviceL10n().reminderChannelBookRecapDesc,
              icon: '@mipmap/ic_launcher',
              styleInformation: const BigTextStyleInformation(''),
            ),
            iOS: const DarwinNotificationDetails(),
          ),
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          payload: '$_payloadPrefix$bookId',
        );
      }
      return true;
    } catch (e) {
      debugPrint('BookRecapReminderService.schedule error: $e');
      return false;
    }
  }

  static Future<bool> isScheduled(int bookId) async {
    try {
      final pending = await _plugin.pendingNotificationRequests();
      return pending.any((p) => p.payload == '$_payloadPrefix$bookId');
    } catch (e) {
      debugPrint('BookRecapReminderService.isScheduled error: $e');
      return false;
    }
  }

  static Future<void> cancel(int bookId) =>
      _cancelWhere((payload) => payload == '$_payloadPrefix$bookId');

  static Future<void> cancelAll() =>
      _cancelWhere((payload) => payload.startsWith(_payloadPrefix));

  static Future<void> _cancelWhere(bool Function(String payload) test) async {
    try {
      for (final p in await _plugin.pendingNotificationRequests()) {
        if (test(p.payload ?? '')) await _plugin.cancel(p.id);
      }
    } catch (e) {
      debugPrint('BookRecapReminderService.cancel error: $e');
    }
  }
}
