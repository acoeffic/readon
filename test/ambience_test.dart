import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lexday/l10n/app_localizations.dart';
import 'package:lexday/models/ambience.dart';
import 'package:lexday/models/feature_flags.dart';
import 'package:lexday/providers/subscription_provider.dart';
import 'package:lexday/services/ambience_service.dart';
import 'package:lexday/services/reading_session_service.dart';
import 'package:lexday/widgets/ambience_sheet.dart';
import 'package:provider/provider.dart';

class _FakePlayer implements AmbiencePlayer {
  final events = StreamController<AmbienceInterruption>.broadcast(sync: true);
  String? asset;
  bool playing = false;
  double volume = 0;

  bool get audible => playing && volume == 1;

  @override
  Stream<AmbienceInterruption> get interruptions => events.stream;
  @override
  Future<void> load(String asset) async => this.asset = asset;
  @override
  Future<void> play() async => playing = true;
  @override
  Future<void> pause() async => playing = false;
  @override
  Future<void> setVolume(double volume) async => this.volume = volume;
}

class _FakeSubscription extends ChangeNotifier implements SubscriptionProvider {
  _FakeSubscription(this.isPremium);
  @override
  final bool isPremium;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _FakePlayer player;
  late AmbienceService service;
  var sessionPaused = false;
  const settle = Duration(seconds: 3);

  setUp(() {
    sessionPaused = false;
    player = _FakePlayer();
    service = AmbienceService(player: player, isPaused: () async => sessionPaused);
  });

  testWidgets('se tait pendant la pause et reprend avec la session', (t) async {
    unawaited(service.play(Ambience.rain));
    await t.pump(settle);
    expect(player.audible, isTrue);
    expect(player.asset, Ambience.rain.asset);

    sessionPaused = true;
    ReadingSessionService.pauseStateVersion.value++;
    await t.pump(settle);
    expect(player.playing, isFalse);
    expect(service.current, Ambience.rain);

    sessionPaused = false;
    ReadingSessionService.pauseStateVersion.value++;
    await t.pump(settle);
    expect(player.audible, isTrue);

    unawaited(service.stop());
    await t.pump(settle);
  });

  testWidgets('s\'arrête avec la session', (t) async {
    unawaited(service.play(Ambience.rain));
    await t.pump(settle);
    ReadingSessionService.activeSessionsVersion.value++;
    await t.pump(settle);
    expect(player.playing, isFalse);
    expect(service.current, isNull);
  });

  testWidgets('la minuterie baisse le son peu à peu', (t) async {
    service.setSleepTimer(const Duration(minutes: 15));
    unawaited(service.play(Ambience.rain));
    await t.pump(const Duration(minutes: 14));
    expect(player.audible, isTrue);
    await t.pump(const Duration(seconds: 67));
    expect(player.playing, isTrue);
    expect(player.volume, inExclusiveRange(0.2, 0.8));
    await t.pump(const Duration(seconds: 15));
    expect(player.playing, isFalse);
    expect(service.sleepAfter, isNull);
  });

  testWidgets('une session oubliée ne joue pas sans fin', (t) async {
    unawaited(service.play(Ambience.rain));
    await t.pump(AmbienceService.maxDuration);
    await t.pump(const Duration(seconds: 20));
    expect(player.playing, isFalse);
  });

  testWidgets('un extrait rend la main à l\'ambiance d\'avant', (t) async {
    unawaited(service.play(Ambience.rain));
    await t.pump(settle);
    unawaited(service.playPreview(Ambience.cafe));
    await t.pump(settle);
    expect(player.asset, Ambience.cafe.asset);
    await t.pump(AmbienceService.previewDuration);
    await t.pump(settle);
    expect(service.preview, isNull);
    expect(player.asset, Ambience.rain.asset);
    expect(player.audible, isTrue);
    unawaited(service.stop());
    await t.pump(settle);
  });

  testWidgets('micro, appel et casque débranché', (t) async {
    unawaited(service.play(Ambience.rain));
    await t.pump(settle);

    unawaited(service.setMicInUse(true));
    await t.pump(settle);
    expect(player.playing, isFalse);
    unawaited(service.setMicInUse(false));
    await t.pump(settle);
    expect(player.audible, isTrue);

    player.events.add(AmbienceInterruption.began);
    await t.pump(settle);
    expect(player.playing, isFalse);
    player.events.add(AmbienceInterruption.ended);
    await t.pump(settle);
    expect(player.audible, isTrue);

    player.events.add(AmbienceInterruption.lost);
    await t.pump(settle);
    expect(player.playing, isFalse);
    expect(service.current, isNull);
  });

  testWidgets('des choix enchaînés gardent le dernier', (t) async {
    unawaited(service.play(Ambience.rain));
    await t.pump(const Duration(milliseconds: 200));
    unawaited(service.play(Ambience.cafe));
    await t.pump(const Duration(milliseconds: 200));
    unawaited(service.play(Ambience.stream));
    await t.pump(settle);
    expect(player.asset, Ambience.stream.asset);
    expect(player.audible, isTrue);
    unawaited(service.stop());
    await t.pump(settle);
  });

  Future<void> openSheet(WidgetTester t, {required bool premium}) async {
    t.view.physicalSize = const Size(375, 667);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(ChangeNotifierProvider<SubscriptionProvider>.value(
      value: _FakeSubscription(premium),
      child: MaterialApp(
        locale: const Locale('fr'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: AmbienceSheet(service: service)),
      ),
    ));
    await t.pump();
  }

  testWidgets('gratuit : pluie entière, extrait pour les autres', (t) async {
    await openSheet(t, premium: false);
    expect(find.byIcon(Icons.lock_outline_rounded), findsNWidgets(4));
    await t.tap(find.text('Pluie'));
    await t.pump(settle);
    expect(service.current, Ambience.rain);
    await t.tap(find.text('Café'));
    await t.pump(settle);
    expect(service.preview, Ambience.cafe);
    expect(service.current, Ambience.rain);
    expect(find.text('Débloquer'), findsOneWidget);
    unawaited(service.stop());
    await t.pump(settle);
  });

  testWidgets('Premium : tout est ouvert', (t) async {
    await openSheet(t, premium: true);
    expect(find.byIcon(Icons.lock_outline_rounded), findsNothing);
    await t.tap(find.text('Café'));
    await t.pump(settle);
    expect(service.current, Ambience.cafe);
    unawaited(service.stop());
    await t.pump(settle);
  });

  test('chaque ambiance a son fichier, et seule la pluie est gratuite', () {
    for (final a in Ambience.values) {
      expect(File(a.asset).existsSync(), isTrue, reason: a.asset);
    }
    expect(Ambience.values.where((a) => a.isFree), [Ambience.rain]);
    expect(FeatureFlags.isAvailable(Feature.ambience, isPremium: false), isFalse);
  });

  test('les textes existent dans les six langues', () {
    Set<String> keys(String lang) =>
        (jsonDecode(File('lib/l10n/app_$lang.arb').readAsStringSync()) as Map)
            .keys
            .cast<String>()
            .where((k) => k.contains('mbience'))
            .toSet();
    for (final lang in ['en', 'es', 'de', 'it', 'pt']) {
      expect(keys(lang), keys('fr'), reason: lang);
    }
  });
}
