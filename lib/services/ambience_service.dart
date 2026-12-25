import 'dart:async';
import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';

import '../models/ambience.dart';
import 'analytics_service.dart';
import 'reading_session_service.dart';
import 'session_pause_service.dart';

/// Ce que le système fait de notre son.
enum AmbienceInterruption {
  /// Appel ou autre app, pour un moment.
  began,

  /// On peut reprendre.
  ended,

  /// Retiré pour de bon : casque débranché, autre app audio lancée.
  lost,
}

/// Ce dont [AmbienceService] a besoin pour jouer une boucle.
abstract class AmbiencePlayer {
  Stream<AmbienceInterruption> get interruptions;
  Future<void> load(String asset);
  Future<void> play();
  Future<void> pause();
  Future<void> setVolume(double volume);
}

/// Ambiance sonore de la session de lecture en cours.
///
/// Vit hors de la page du chrono : le son continue écran verrouillé ou quand on
/// quitte la page, se met en pause avec la session et s'arrête avec elle.
class AmbienceService extends ChangeNotifier {
  AmbienceService({AmbiencePlayer? player, Future<bool> Function()? isPaused})
      : _injectedPlayer = player,
        _isSessionPaused = isPaused ??
            (() async => await SessionPauseService().getPausedAt() != null) {
    ReadingSessionService.pauseStateVersion.addListener(_onPauseChanged);
    ReadingSessionService.activeSessionsVersion.addListener(_onSessionsChanged);
  }

  static final AmbienceService instance = AmbienceService();

  static const previewDuration = Duration(seconds: 20);

  /// Une session oubliée ne doit pas jouer toute la nuit.
  static const maxDuration = Duration(hours: 3);
  static const _fadeIn = Duration(milliseconds: 1500);
  static const _fadeOut = Duration(milliseconds: 800);

  static const _micFadeOut = Duration(milliseconds: 200);

  /// Fin de minuterie : assez lent pour ne pas sortir du livre.
  static const _sleepFadeOut = Duration(seconds: 15);
  static const _fadeStep = Duration(milliseconds: 50);

  final AmbiencePlayer? _injectedPlayer;
  final Future<bool> Function() _isSessionPaused;
  AmbiencePlayer? _player;

  Ambience? _current;
  Ambience? _preview;
  Duration? _sleepAfter;
  Timer? _stopTimer;
  Timer? _previewTimer;
  bool _sessionPaused = false;
  bool _micInUse = false;
  bool _interrupted = false;

  /// Le lecteur tourne (même à volume nul) et [_loaded] est son fichier.
  bool _playing = false;
  Ambience? _loaded;
  double _volume = 0;
  ({String title, String text}) _notification = (title: 'LexDay', text: '');

  /// Chaque demande périme les fondus et chargements encore en cours.
  int _request = 0;

  /// Ambiance choisie, même si elle se tait pendant une pause.
  Ambience? get current => _current;

  /// Extrait en cours d'une ambiance réservée au Premium.
  Ambience? get preview => _preview;

  /// Minuterie choisie ; `null` = jusqu'à la fin de la session.
  Duration? get sleepAfter => _sleepAfter;

  /// [notificationTitle] et [notificationText] : notification Android, exigée
  /// pour jouer écran verrouillé.
  Future<void> play(
    Ambience ambience, {
    String notificationTitle = 'LexDay',
    String notificationText = '',
  }) async {
    _notification = (title: notificationTitle, text: notificationText);
    _interrupted = false;
    _previewTimer?.cancel();
    _preview = null;
    _current = ambience;
    _armStopTimer();
    notifyListeners();
    unawaited(AnalyticsService().track(
      AnalyticsEvent.ambienceStarted,
      properties: {'ambience': ambience.id},
    ));
    _sessionPaused = await _isSessionPaused();
    if (_current == ambience) await _apply();
  }

  /// Fait entendre un extrait, puis revient à l'ambiance d'avant.
  Future<void> playPreview(Ambience ambience) async {
    _interrupted = false;
    _preview = ambience;
    _previewTimer?.cancel();
    _previewTimer = Timer(previewDuration, stopPreview);
    notifyListeners();
    unawaited(AnalyticsService().track(
      AnalyticsEvent.ambiencePreviewed,
      properties: {'ambience': ambience.id},
    ));
    await _apply();
  }

  Future<void> stopPreview() async {
    if (_preview == null) return;
    _previewTimer?.cancel();
    _preview = null;
    notifyListeners();
    await _apply();
  }

  Future<void> stop({Duration fade = _fadeOut}) async {
    if (_current == null && _preview == null) return;
    _previewTimer?.cancel();
    _stopTimer?.cancel();
    _preview = null;
    _current = null;
    _sleepAfter = null;
    notifyListeners();
    await _apply(fadeOut: fade);
  }

  void setSleepTimer(Duration? after) {
    _sleepAfter = after;
    if (_current != null) _armStopTimer();
    notifyListeners();
  }

  /// Le micro et l'ambiance ne vont pas ensemble : on se tait pendant une note
  /// vocale (enregistrement et réécoute).
  Future<void> setMicInUse(bool inUse) async {
    if (_micInUse == inUse) return;
    _micInUse = inUse;
    await _apply(fadeOut: _micFadeOut);
  }

  void _armStopTimer() {
    _stopTimer?.cancel();
    _stopTimer = Timer(
      _sleepAfter ?? maxDuration,
      () => stop(fade: _sleepFadeOut),
    );
  }

  Future<void> _onPauseChanged() async {
    if (_current == null) return;
    _sessionPaused = await _isSessionPaused();
    await _apply();
  }

  /// Une session vient de commencer, de finir ou d'être abandonnée.
  void _onSessionsChanged() => unawaited(stop());

  /// Aligne le son sur l'état voulu.
  Future<void> _apply({Duration fadeOut = _fadeOut}) async {
    final request = ++_request;
    final Ambience? target = _micInUse || _interrupted
        ? null
        : _preview ?? (_sessionPaused ? null : _current);
    try {
      if (target == null) {
        final player = _player;
        if (player == null) return;
        if (!await _fadeTo(0, fadeOut, request)) return;
        _playing = false;
        await player.pause();
        if (request == _request) await _AndroidKeepAlive.stop();
        return;
      }
      final player = _player ??= _createPlayer();
      if (_loaded != target) {
        if (_playing && !await _fadeTo(0, _fadeOut, request)) return;
        _loaded = null;
        await player.load(target.asset);
        if (request != _request) return;
        _loaded = target;
      }
      if (!_playing) await player.setVolume(_volume = 0);
      if (request != _request) return;
      _playing = true;
      await player.play();
      if (request != _request) return;
      // Un extrait s'écoute la feuille ouverte : pas besoin de notification.
      if (_preview == null) {
        await _AndroidKeepAlive.start(_notification.title, _notification.text);
      }
      await _fadeTo(1, _fadeIn, request);
    } catch (e) {
      debugPrint('Ambiance: $e');
      if (request != _request) return;
      _loaded = null;
      _playing = false;
      _current = null;
      _preview = null;
      _stopTimer?.cancel();
      _previewTimer?.cancel();
      notifyListeners();
      unawaited(_AndroidKeepAlive.stop());
    }
  }

  AmbiencePlayer _createPlayer() {
    final player = _injectedPlayer ?? _JustAudioAmbiencePlayer();
    player.interruptions.listen((event) {
      if (event == AmbienceInterruption.lost) {
        unawaited(stop());
      } else {
        _interrupted = event == AmbienceInterruption.began;
        unawaited(_apply());
      }
    });
    return player;
  }

  /// `false` si une autre demande a pris la main entre-temps.
  Future<bool> _fadeTo(double target, Duration duration, int request) async {
    final from = _volume;
    final steps = duration.inMilliseconds ~/ _fadeStep.inMilliseconds;
    for (var i = 1; i <= steps && from != target; i++) {
      await Future<void>.delayed(_fadeStep);
      if (request != _request) return false;
      _volume = from + (target - from) * i / steps;
      await _player!.setVolume(_volume);
    }
    return request == _request;
  }
}

class _JustAudioAmbiencePlayer implements AmbiencePlayer {
  // Les interruptions passent par AmbienceService, qui connaît la session.
  final AudioPlayer _player = AudioPlayer(handleInterruptions: false);

  @override
  Stream<AmbienceInterruption> get interruptions {
    final events = StreamController<AmbienceInterruption>();
    // Même durée de vie que l'app : le service est un singleton.
    AudioSession.instance.then((session) {
      session.becomingNoisyEventStream
          .listen((_) => events.add(AmbienceInterruption.lost));
      session.interruptionEventStream.listen((e) {
        final event = switch ((e.begin, e.type)) {
          // Android baisse le volume lui-même pour un son bref.
          (_, AudioInterruptionType.duck) => null,
          (true, AudioInterruptionType.pause) => AmbienceInterruption.began,
          (false, AudioInterruptionType.pause) => AmbienceInterruption.ended,
          // `unknown` au début : iOS l'emploie pour tout, y compris un appel ;
          // sur Android, c'est une perte définitive.
          (true, AudioInterruptionType.unknown) => Platform.isIOS
              ? AmbienceInterruption.began
              : AmbienceInterruption.lost,
          (false, AudioInterruptionType.unknown) => AmbienceInterruption.lost,
        };
        if (event != null) events.add(event);
      });
    });
    return events.stream;
  }

  @override
  Future<void> load(String asset) async {
    await _player.setAudioSource(AudioSource.asset(asset));
    await _player.setLoopMode(LoopMode.one);
  }

  @override
  Future<void> play() async {
    // À refaire à chaque fois : le micro et le Wrapped changent la catégorie.
    // `playback` joue écran verrouillé et en mode silencieux.
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.music());
    // Le Future de play() ne se termine qu'à la mise en pause.
    unawaited(_player.play().catchError((Object e) {
      debugPrint('Ambiance: lecture impossible ($e)');
    }));
  }

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> setVolume(double volume) => _player.setVolume(volume);
}

/// Service de premier plan Android : sans lui, le système coupe le son écran
/// verrouillé. Sur iOS, `UIBackgroundModes: audio` suffit.
class _AndroidKeepAlive {
  static const _channel = MethodChannel('fr.lexday.app/ambience');

  static Future<void> start(String title, String text) =>
      _invoke('start', {'title': title, 'text': text});

  static Future<void> stop() => _invoke('stop');

  static Future<void> _invoke(String method, [Object? arguments]) async {
    if (!Platform.isAndroid) return;
    try {
      await _channel.invokeMethod<void>(method, arguments);
    } catch (e) {
      // Refusé en arrière-plan : le son joue tant que l'app est à l'écran.
      debugPrint('Ambiance, service Android ($method): $e');
    }
  }
}
