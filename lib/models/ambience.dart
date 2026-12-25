import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

/// Ambiances sonores proposées pendant une session de lecture.
///
/// Boucles de 2 min préparées pour s'enchaîner sans raccord. Provenance et
/// licences : `assets/audio/ambience/CREDITS.md`.
enum Ambience {
  rain('rain', Icons.water_drop_outlined, isFree: true),
  fireplace('fireplace', Icons.local_fire_department_outlined),
  cafe('cafe', Icons.local_cafe_outlined),
  stream('stream', Icons.waves_rounded),
  summerNight('summer_night', Icons.nights_stay_outlined);

  const Ambience(this.id, this.icon, {this.isFree = false});

  /// Nom du fichier audio, et valeur stable dans les statistiques.
  final String id;
  final IconData icon;
  final bool isFree;

  String get asset => 'assets/audio/ambience/$id.m4a';

  String label(AppLocalizations l) => switch (this) {
        Ambience.rain => l.ambienceRain,
        Ambience.fireplace => l.ambienceFireplace,
        Ambience.cafe => l.ambienceCafe,
        Ambience.stream => l.ambienceStream,
        Ambience.summerNight => l.ambienceSummerNight,
      };
}
