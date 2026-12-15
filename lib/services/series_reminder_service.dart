import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../l10n/app_localizations.dart';
import '../models/book_series.dart';
import 'deep_link_service.dart';
import 'notification_permission.dart';
import 'series_service.dart';
import 'package:lexday/utils/device_l10n.dart';

/// Rappel local « prêt pour le tome suivant ? », posé quand un tome de série
/// est terminé et qu'un tome suivant est dans la bibliothèque. Un seul rappel
/// à la fois (le dernier tome terminé gagne), annulé dès qu'une session
/// démarre.
///
/// Comme [FirstSessionReminderService], s'appuie sur le plugin initialisé au
/// démarrage par `MonthlyNotificationService.initialize()` et ne présente
/// jamais la popup de permission.
class SeriesReminderService {
  SeriesReminderService._();

  static const int _notificationId = 4002;
  static const String _channelId = 'next_volume_reminder';
  static String get _channelName => deviceL10n().reminderChannelNextVolume;
  static String get _channelDescription =>
      deviceL10n().reminderChannelNextVolumeDesc;

  /// Payload reconnu par `MonthlyNotificationService._onNotificationTapped`.
  static const String payload = 'next_volume';

  /// Heure locale du rappel, le lendemain de la fin du tome.
  static const int _reminderHour = 19;

  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  /// À appeler juste après avoir marqué [bookId] comme terminé. Ne fait rien
  /// si le livre n'est pas dans une série, s'il n'y a pas de tome suivant à
  /// lire dans la bibliothèque, ou si les notifications ne sont pas permises.
  static Future<void> scheduleAfterFinish(
      int bookId, AppLocalizations l10n) async {
    try {
      final series = await SeriesService().getSeriesForBook(bookId);
      final entry = series?.entryForBook(bookId);
      if (series == null || entry == null) return;
      final next = series.nextAfter(entry.volume);
      if (next == null) return;
      if (!await hasNotificationPermission()) return;

      final now = DateTime.now();
      final at = tz.TZDateTime.from(
        DateTime(now.year, now.month, now.day + 1, _reminderHour),
        tz.local,
      );

      await _plugin.cancel(_notificationId);
      await _plugin.zonedSchedule(
        _notificationId,
        l10n.bookSeriesReminderTitle,
        l10n.bookSeriesReminderBody(
            formatSeriesVolume(next.volume), series.name),
        at,
        NotificationDetails(
          android: AndroidNotificationDetails(
            _channelId,
            _channelName,
            channelDescription: _channelDescription,
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
            icon: '@mipmap/ic_launcher',
          ),
          iOS: const DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: payload,
      );
    } catch (e) {
      debugPrint('SeriesReminderService.scheduleAfterFinish error: $e');
    }
  }

  static Future<void> cancel() async {
    try {
      await _plugin.cancel(_notificationId);
    } catch (e) {
      debugPrint('SeriesReminderService.cancel error: $e');
    }
  }

  /// Tap : même route que le rappel de première lecture (`read` → démarrage
  /// de session sur le livre en cours).
  static void handleTap() {
    final handler = DeepLinkService.onRoute;
    if (handler != null) {
      handler('read');
    } else {
      DeepLinkService.pendingRoute = 'read';
    }
  }
}
