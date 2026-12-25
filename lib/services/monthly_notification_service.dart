import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:flutter_timezone/flutter_timezone.dart';

import '../features/wrapped/monthly/monthly_wrapped_screen.dart';
import 'deep_link_service.dart';
import '../utils/device_l10n.dart';
import 'first_session_reminder_service.dart';
import 'notification_permission.dart';
import 'book_recap_reminder_service.dart';
import 'series_reminder_service.dart';
import 'wrapped_banner_service.dart';

class MonthlyNotificationService {
  static final MonthlyNotificationService _instance =
      MonthlyNotificationService._internal();
  factory MonthlyNotificationService() => _instance;
  MonthlyNotificationService._internal();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  /// Global navigator key — must be assigned to MaterialApp.navigatorKey.
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static const int _notificationId = 1001;
  static const String _channelId = 'monthly_wrapped';
  static String get _channelName => deviceL10n().notifChannelMonthly;
  static String get _channelDescription => deviceL10n().notifChannelMonthlyDesc;

  static const String _challengeChannelId = 'challenge_start';
  static String get _challengeChannelName => deviceL10n().notifChannelChallenge;
  static String get _challengeChannelDescription =>
      deviceL10n().notifChannelChallengeDesc;

  // Stale session reminder — fired 4h after app goes to background with active session
  static const int _staleSessionNotifId = 2001;
  static const String _staleSessionChannelId = 'session_reminder';
  static String get _staleSessionChannelName => deviceL10n().notifChannelStale;
  static String get _staleSessionChannelDescription =>
      deviceL10n().notifChannelStaleDesc;
  static const String _staleSessionPayload = 'stale_session';

  // Reading reminders — IDs 3000–3006 (one per day of week, Mon=0 → Sun=6)
  static const int _readingReminderBaseId = 3000;
  static const String _readingReminderChannelId = 'reading_reminder';
  static String get _readingReminderChannelName => deviceL10n().notifChannelReading;
  static String get _readingReminderChannelDescription =>
      deviceL10n().notifChannelReadingDesc;

  bool _initialized = false;

  /// Initialize the plugin. Call once from main.dart.
  Future<void> initialize() async {
    if (_initialized) return;

    // 1. Initialize timezone database
    tzdata.initializeTimeZones();
    final timeZoneName = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timeZoneName));

    // 2. Platform-specific settings
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    // ⚠️ Les trois `request*Permission` DOIVENT rester à `false`.
    //
    // À `true`, `_plugin.initialize()` présente la popup système de
    // notifications séance tenante — or `initialize()` est appelée depuis le
    // splash, donc avant même l'écran de connexion. C'était la première chose
    // que voyait un nouvel utilisateur, et le refus était quasi systématique.
    // La popup est désormais présentée une seule fois, après la première
    // session de lecture terminée, par
    // `PushNotificationService.promptPermissionAndRegister()`.
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    // 3. Initialize with tap callback
    await _plugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    _initialized = true;

    // 4. Handle cold start (app launched from notification tap)
    final launchDetails = await _plugin.getNotificationAppLaunchDetails();
    if (launchDetails?.didNotificationLaunchApp == true &&
        launchDetails!.notificationResponse != null) {
      Future.delayed(const Duration(milliseconds: 500), () {
        _onNotificationTapped(launchDetails.notificationResponse!);
      });
    }

    // 5. Schedule the next notification
    await scheduleNextMonthlyNotification();
  }

  /// Demande explicitement la permission notifications (Android 13+ / iOS).
  ///
  /// ⚠️ **Ne pas appeler depuis les méthodes de planification.** Il n'existe
  /// qu'une seule popup système pour toute l'app, présentée une seule fois :
  /// le point d'entrée unique est
  /// `PushNotificationService.promptPermissionAndRegister()`, déclenché après
  /// la première session de lecture terminée. Les planifications se contentent
  /// de lire le statut via `hasNotificationPermission()` et de ne rien poser
  /// tant qu'il est négatif.
  ///
  /// Conservée pour un éventuel réglage explicite depuis les préférences.
  Future<bool> requestPermission() async {
    if (Platform.isAndroid) {
      final androidPlugin = _plugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      if (androidPlugin != null) {
        return await androidPlugin.requestNotificationsPermission() ?? false;
      }
    } else if (Platform.isIOS) {
      final iosPlugin = _plugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>();
      if (iosPlugin != null) {
        final granted = await iosPlugin.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
        if (granted != true) {
          debugPrint('iOS notification permission denied');
          return false;
        }
      }
    }
    return true;
  }

  /// Schedule a notification for 9:00 AM on the 1st of next month.
  Future<void> scheduleNextMonthlyNotification() async {
    await _plugin.cancel(_notificationId);

    // Lecture seule : pas de popup ici. Sans permission, planifier ne sert à
    // rien de toute façon — on repassera au prochain lancement, une fois la
    // permission accordée au bon moment.
    if (!await hasNotificationPermission()) {
      debugPrint(
        'MonthlyNotification: permission absente, planification différée',
      );
      return;
    }

    final now = tz.TZDateTime.now(tz.local);
    final nextFirst = _nextFirstOfMonth(now);

    // Previous month relative to the notification date
    final prevMonth = nextFirst.month == 1 ? 12 : nextFirst.month - 1;
    final prevYear =
        nextFirst.month == 1 ? nextFirst.year - 1 : nextFirst.year;
    final payload = '$prevMonth:$prevYear';

    String monthName;
    try {
      // Peut lever si les données de date de la langue ne sont pas encore
      // initialisées (démarrage) → repli sur l'anglais.
      monthName = DateFormat.MMMM(
              Platform.localeName.split(RegExp('[_-]')).first)
          .format(DateTime(2000, prevMonth))
          .toLowerCase();
    } catch (_) {
      monthName = DateFormat.MMMM('en')
          .format(DateTime(2000, prevMonth))
          .toLowerCase();
    }

    final notificationDetails = NotificationDetails(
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
    );

    await _plugin.zonedSchedule(
      _notificationId,
      deviceL10n().monthlyReadyTitle(monthName),
      deviceL10n().monthlyReadyBody,
      nextFirst,
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: payload,
    );

    debugPrint(
      'MonthlyNotification scheduled for $nextFirst (payload: $payload)',
    );
  }

  /// Schedule a start notification for a challenge (at 9:00 AM on [startsAt]).
  /// Does nothing if [startsAt] is today or in the past.
  Future<void> scheduleChallengeStart({
    required String challengeId,
    required String notifTitle,
    required String notifBody,
    required DateTime startsAt,
  }) async {
    final startDate = DateTime(startsAt.year, startsAt.month, startsAt.day);
    final todayDate = DateTime.now();
    final today = DateTime(todayDate.year, todayDate.month, todayDate.day);
    if (!startDate.isAfter(today)) return;

    // Sans permission, iOS refuse la planification (erreur 2003 « Source is
    // not authorized ») : on ne pose rien, en silence.
    if (!await hasNotificationPermission()) return;

    final scheduledTime = tz.TZDateTime(
      tz.local,
      startsAt.year,
      startsAt.month,
      startsAt.day,
      9,
    );

    final notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        _challengeChannelId,
        _challengeChannelName,
        channelDescription: _challengeChannelDescription,
        importance: Importance.high,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );

    try {
      await _plugin.zonedSchedule(
        _challengeNotifId(challengeId),
        notifTitle,
        notifBody,
        scheduledTime,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
      debugPrint('Challenge start notification scheduled: "$notifTitle" at $scheduledTime');
    } catch (e) {
      // Le défi est déjà créé : un rappel raté ne doit pas le faire passer
      // pour un échec.
      debugPrint('scheduleChallengeStart error: $e');
    }
  }

  /// Cancel a previously scheduled challenge start notification.
  Future<void> cancelChallengeStart(String challengeId) async {
    await _plugin.cancel(_challengeNotifId(challengeId));
  }

  int _challengeNotifId(String challengeId) =>
      challengeId.hashCode.abs() % 8000 + 2000;

  // ── Stale session reminder ──

  /// Schedule a notification 4 hours from now to remind the user they left a
  /// reading session running in the background.
  Future<void> scheduleStaleSessionNotification({
    required String notifTitle,
    required String notifBody,
  }) async {
    await _plugin.cancel(_staleSessionNotifId);

    // Appelée à chaque mise en arrière-plan avec une session en cours, hors de
    // tout try : sans permission, iOS levait l'erreur 2003 « Source is not
    // authorized » (80 fois chez 8 personnes la semaine du 18/12/2026).
    if (!await hasNotificationPermission()) return;

    final scheduledTime = tz.TZDateTime.now(tz.local).add(const Duration(hours: 4));

    final notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        _staleSessionChannelId,
        _staleSessionChannelName,
        channelDescription: _staleSessionChannelDescription,
        importance: Importance.high,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: false,
        presentSound: true,
      ),
    );

    try {
      await _plugin.zonedSchedule(
        _staleSessionNotifId,
        notifTitle,
        notifBody,
        scheduledTime,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: _staleSessionPayload,
      );
      debugPrint('StaleSessionNotification scheduled for $scheduledTime');
    } catch (e) {
      debugPrint('scheduleStaleSessionNotification error: $e');
    }
  }

  /// Cancel the stale session reminder (call when app comes to the foreground).
  Future<void> cancelStaleSessionNotification() async {
    await _plugin.cancel(_staleSessionNotifId);
  }

  // ── Reading reminders ──

  /// Schedule weekly recurring local notifications for reading reminders.
  ///
  /// [time] — the user's chosen reminder time (e.g. 20:00).
  /// [isoDays] — list of ISO day numbers (1=Mon … 7=Sun) on which to remind.
  Future<void> scheduleReadingReminders({
    required TimeOfDay time,
    required List<int> isoDays,
  }) async {
    if (!_initialized) await initialize();
    // Cancel all existing reading reminders first
    await cancelReadingReminders();

    if (isoDays.isEmpty) return;

    // Quand un token FCM est enregistré, les rappels viennent du serveur
    // (edge function send-streak-reminders : même heure, mêmes jours, et
    // n'envoie pas si l'utilisateur a déjà lu). Planifier en plus des
    // notifications locales créerait des doublons — le local n'est qu'un
    // fallback sans push.
    if (await _hasServerPush()) {
      debugPrint(
        'ReadingReminders: push serveur actif (token FCM), pas de notifications locales',
      );
      return;
    }

    // Idem : lecture seule, aucune popup déclenchée depuis une planification.
    if (!await hasNotificationPermission()) {
      debugPrint(
        'ReadingReminders: permission absente, planification différée',
      );
      return;
    }

    final notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        _readingReminderChannelId,
        _readingReminderChannelName,
        channelDescription: _readingReminderChannelDescription,
        importance: Importance.high,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );

    for (final isoDay in isoDays) {
      // isoDay: 1=Mon … 7=Sun → DateTime weekday uses same convention
      final scheduledDate = _nextDateForWeekday(isoDay, time);
      final notifId = _readingReminderBaseId + (isoDay - 1);

      try {
        await _plugin.zonedSchedule(
          notifId,
          deviceL10n().readingReminderTitle,
          deviceL10n().readingReminderBody,
          scheduledDate,
          notificationDetails,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        );

        debugPrint(
          'ReadingReminder scheduled: day=$isoDay at ${time.hour}:${time.minute} → $scheduledDate (id=$notifId)',
        );
      } catch (e) {
        debugPrint('ReadingReminder FAILED to schedule day=$isoDay: $e');
      }
    }

    // Diagnostic: log all pending notifications
    final pending = await _plugin.pendingNotificationRequests();
    debugPrint('Pending notifications: ${pending.length}');
    for (final p in pending) {
      debugPrint('  → id=${p.id} title="${p.title}"');
    }
  }

  /// Cancel all reading reminder notifications.
  Future<void> cancelReadingReminders() async {
    for (var i = 0; i < 7; i++) {
      await _plugin.cancel(_readingReminderBaseId + i);
    }
  }

  /// True si un token FCM est enregistré pour l'utilisateur courant —
  /// les rappels de lecture sont alors envoyés par le serveur.
  Future<bool> _hasServerPush() async {
    try {
      final userId = Supabase.instance.client.auth.currentUser?.id;
      if (userId == null) return false;

      final row = await Supabase.instance.client
          .from('profiles')
          .select('fcm_token')
          .eq('id', userId)
          .maybeSingle();

      return (row?['fcm_token'] as String?)?.isNotEmpty == true;
    } catch (e) {
      debugPrint('Erreur _hasServerPush: $e');
      return false; // en cas de doute, garder le fallback local
    }
  }

  /// Returns the next [tz.TZDateTime] for the given ISO weekday and time.
  tz.TZDateTime _nextDateForWeekday(int isoWeekday, TimeOfDay time) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    // Advance to the target weekday
    while (scheduled.weekday != isoWeekday) {
      scheduled = scheduled.add(const Duration(days: 1));
    }

    // If the target time today has already passed, move to next week
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 7));
    }

    return scheduled;
  }

  /// Next 1st-of-month at 09:00 local time.
  tz.TZDateTime _nextFirstOfMonth(tz.TZDateTime now) {
    var year = now.year;
    var month = now.month;

    final thisMonthFirst = tz.TZDateTime(tz.local, year, month, 1, 9);
    if (now.isAfter(thisMonthFirst)) {
      month++;
      if (month > 12) {
        month = 1;
        year++;
      }
    }

    return tz.TZDateTime(tz.local, year, month, 1, 9);
  }

  /// Called when user taps the notification.
  static void _onNotificationTapped(NotificationResponse response) {
    final payload = response.payload;
    if (payload == null) return;

    // Stale session tap: simply bring the app to foreground — the recovery
    // modal will show automatically when MainNavigation resumes.
    if (payload == _staleSessionPayload) return;

    // Rappel de fin d'onboarding : ouvre le démarrage de session (route `read`).
    if (payload == FirstSessionReminderService.payload) {
      FirstSessionReminderService.handleTap();
      return;
    }

    // Rappel « tome suivant » : même route que le rappel de première lecture.
    if (payload == SeriesReminderService.payload) {
      SeriesReminderService.handleTap();
      return;
    }

    // Session Kindle expirée (notification posée par la tâche de fond) :
    // ouvre l'écran de reconnexion.
    if (payload == 'kindle_reconnect') {
      DeepLinkService.openRoute('kindle_reconnect');
      return;
    }

    // Rappel d'une fiche de fin de livre. À traiter avant le Wrapped, dont le
    // payload « mois:année » contient lui aussi un « : ».
    if (BookRecapReminderService.bookIdFromPayload(payload) != null) {
      DeepLinkService.openRoute(payload);
      return;
    }

    if (!payload.contains(':')) return;

    final parts = payload.split(':');
    final month = int.tryParse(parts[0]);
    final year = int.tryParse(parts[1]);
    if (month == null || year == null) return;

    // Re-schedule for next month so the user keeps getting notifications
    MonthlyNotificationService().scheduleNextMonthlyNotification();

    // Filet de sécurité : afficher la bannière dans le feed pendant 24 h.
    WrappedBannerService().setPending(month: month, year: year);

    _pushWrappedScreen(month: month, year: year);
  }

  /// Pousse l'écran Wrapped en réessayant si le navigatorKey n'est pas
  /// encore prêt (typique du cold start après un tap notification).
  static void _pushWrappedScreen({
    required int month,
    required int year,
    int retriesLeft = 5,
  }) {
    final navState = navigatorKey.currentState;
    if (navState == null) {
      if (retriesLeft <= 0) return;
      Future.delayed(const Duration(milliseconds: 400), () {
        _pushWrappedScreen(
          month: month,
          year: year,
          retriesLeft: retriesLeft - 1,
        );
      });
      return;
    }
    navState.push(
      MaterialPageRoute(
        builder: (_) => MonthlyWrappedScreen(month: month, year: year),
      ),
    );
  }
}
