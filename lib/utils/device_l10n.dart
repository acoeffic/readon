// lib/utils/device_l10n.dart
//
// Accès aux traductions SANS BuildContext (services, modèles, notifications
// locales, isolates). La langue est celle de l'appareil — la même que celle de
// l'app, qui suit la locale système. Repli : anglais.

import 'dart:io';
import 'dart:ui' show Locale;

import '../l10n/app_localizations.dart';

AppLocalizations deviceL10n() {
  final code = Platform.localeName.split(RegExp('[_-]')).first.toLowerCase();
  for (final l in AppLocalizations.supportedLocales) {
    if (l.languageCode == code) return lookupAppLocalizations(l);
  }
  return lookupAppLocalizations(const Locale('en'));
}
