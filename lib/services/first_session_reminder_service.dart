import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import 'deep_link_service.dart';
import 'notification_permission.dart';
import 'package:lexday/utils/device_l10n.dart';

/// En dessous de cette durée effective (hors pauses), une session ne compte
/// pas comme « première session ».
///
/// Diagnostic du 15/12/2026 (inscrits iOS de novembre) : sur 19 personnes qui
/// ont appuyé sur « Lire 5 minutes » à la fin de l'onboarding, 6 ont abandonné
/// au bout d'environ une minute et 5 ont terminé à 0 minute. Elles n'avaient
/// pas leur livre sous la main. Ces sessions faisaient pourtant passer
/// `has_completed_first_session` à `true`, ce qui débloquait le paywall
/// immédiatement (9 des 19 l'ont vu).
const Duration kMinFirstSessionDuration = Duration(minutes: 2);

/// Moments proposés à la fin de l'onboarding à ceux qui ne lisent pas tout de
/// suite. Un horaire précis est plus engageant qu'un « On te rappelle ? »
/// oui/non : l'utilisateur décide QUAND il lira, le rappel ne fait que tenir
/// sa promesse.
enum FirstSessionReminderSlot {
  tonight,
  tomorrowMorning,
  tomorrowEvening;

  /// Valeur de la propriété `answer` de l'event PostHog
  /// `onboarding_reminder_prompt` (`none` = « Sans rappel »).
  String get analyticsValue => switch (this) {
        tonight => 'tonight',
        tomorrowMorning => 'tomorrow_morning',
        tomorrowEvening => 'tomorrow_evening',
      };

  /// Instant (heure locale de l'appareil) auquel le rappel doit sonner.
  DateTime resolve(DateTime now) {
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    return switch (this) {
      tonight => DateTime(now.year, now.month, now.day, 21),
      tomorrowMorning => DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 8),
      tomorrowEvening =>
        DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 21),
    };
  }

  /// Créneaux réellement proposables à `now`. « Ce soir 21h » disparaît
  /// passé 20h (il serait dans moins d'une heure, voire déjà passé).
  static List<FirstSessionReminderSlot> availableAt(DateTime now) => [
        if (now.hour < 20) tonight,
        tomorrowMorning,
        tomorrowEvening,
      ];
}

/// Rappel local unique « reprends ton livre », posé à la fin de l'onboarding
/// et annulé dès qu'une session démarre.
///
/// S'appuie sur le plugin déjà initialisé au démarrage par
/// `MonthlyNotificationService.initialize()` (fuseau `tz.local` compris) :
/// `FlutterLocalNotificationsPlugin()` renvoie l'instance partagée. Ne
/// présente JAMAIS la popup système : l'appelant l'a déjà fait via
/// `PushNotificationService.promptPermissionAndRegister()`.
class FirstSessionReminderService {
  FirstSessionReminderService._();

  static const int _notificationId = 4001;
  static const String _channelId = 'first_session_reminder';
  static String get _channelName => deviceL10n().reminderChannelFirstSession;
  static String get _channelDescription =>
      deviceL10n().reminderChannelFirstSessionDesc;

  /// Payload reconnu par `MonthlyNotificationService._onNotificationTapped`.
  static const String payload = 'first_session_reminder';

  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  /// Programme le rappel. Retourne `false` (sans rien poser) si la permission
  /// notifications est absente ou si la planification échoue.
  static Future<bool> schedule({
    required FirstSessionReminderSlot slot,
    required String title,
    required String body,
  }) async {
    try {
      if (!await hasNotificationPermission()) return false;

      final at = tz.TZDateTime.from(slot.resolve(DateTime.now()), tz.local);
      if (!at.isAfter(tz.TZDateTime.now(tz.local))) return false;

      await _plugin.cancel(_notificationId);
      await _plugin.zonedSchedule(
        _notificationId,
        title,
        body,
        at,
        NotificationDetails(
          android: AndroidNotificationDetails(
            _channelId,
            _channelName,
            channelDescription: _channelDescription,
            importance: Importance.high,
            priority: Priority.high,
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
      return true;
    } catch (e) {
      debugPrint('FirstSessionReminderService.schedule error: $e');
      return false;
    }
  }

  /// Annule le rappel (appelé au démarrage d'une session : inutile de relancer
  /// quelqu'un qui est déjà en train de lire).
  static Future<void> cancel() async {
    try {
      await _plugin.cancel(_notificationId);
    } catch (e) {
      debugPrint('FirstSessionReminderService.cancel error: $e');
    }
  }

  /// Tap sur la notification : même route que l'e-mail de relance
  /// (`lexday://read`) → écran de démarrage de session sur le livre en cours.
  /// App déjà montée : navigation immédiate ; cold start : route mise en
  /// attente, consommée par MainNavigation.
  static void handleTap() {
    final handler = DeepLinkService.onRoute;
    if (handler != null) {
      handler('read');
    } else {
      DeepLinkService.pendingRoute = 'read';
    }
  }
}
