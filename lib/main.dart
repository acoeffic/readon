import 'dart:ui' show PlatformDispatcher;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart'; // ← ajouter
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'app.dart';
import 'services/google_books_service.dart';
import 'services/feed_cache_service.dart';
import 'services/app_review_service.dart';
import 'services/analytics_service.dart';

// ← ajouter — doit être top-level (pas dans une classe)
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Erreurs non attrapées → PostHog (event silent_error). Le comportement par
  // défaut (log console / écran rouge en debug) est conservé.
  final previousFlutterOnError = FlutterError.onError;
  FlutterError.onError = (details) {
    AnalyticsService().reportError(
      'uncaught_flutter',
      details.exception,
      stack: details.stack,
    );
    if (previousFlutterOnError != null) {
      previousFlutterOnError(details);
    } else {
      FlutterError.presentError(details);
    }
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    AnalyticsService().reportError('uncaught_async', error, stack: stack);
    return false; // false = laisser le comportement par défaut
  };

  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler); // ← ajouter
  await Hive.initFlutter();
  await FeedCacheService.init();
  await GoogleBooksService.loadPersistentCache();
  await AppReviewService.recordFirstLaunchIfNeeded();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const LexDayApp());
}