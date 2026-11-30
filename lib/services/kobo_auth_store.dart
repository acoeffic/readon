// lib/services/kobo_auth_store.dart
//
// Identité « liseuse virtuelle » + jetons Kobo, persistés localement pour que
// le sync puisse tourner en arrière-plan (isolate workmanager, sans UI).
//
// Choix : SharedPreferences (comme KindleCookieStore) plutôt que
// flutter_secure_storage, qui n'est pas une dépendance du projet. Les jetons ne
// donnent accès qu'à la bibliothèque Kobo de l'utilisateur ; à migrer vers le
// keychain si on ajoute le package.
import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

class KoboAuthStore {
  static const _kDeviceId = 'kobo_device_id';
  static const _kSerial = 'kobo_serial_number';
  static const _kUserKey = 'kobo_user_key';
  static const _kAccess = 'kobo_access_token';
  static const _kRefresh = 'kobo_refresh_token';
  static const _kSyncToken = 'kobo_sync_token';
  static const _kLibrarySyncUrl = 'kobo_library_sync_url';
  static const _kLastSyncAt = 'kobo_last_sync_at';

  static String _randomHex(int length) {
    final r = Random.secure();
    const hex = '0123456789abcdef';
    return List.generate(length, (_) => hex[r.nextInt(16)]).join();
  }

  /// DeviceId (64 hex) et SerialNumber (32 hex) : générés une fois, stables.
  static Future<({String deviceId, String serial})> deviceIdentity() async {
    final prefs = await SharedPreferences.getInstance();
    var id = prefs.getString(_kDeviceId);
    var serial = prefs.getString(_kSerial);
    if (id == null || serial == null) {
      id = _randomHex(64);
      serial = _randomHex(32);
      await prefs.setString(_kDeviceId, id);
      await prefs.setString(_kSerial, serial);
    }
    return (deviceId: id, serial: serial);
  }

  static Future<bool> isConnected() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getString(_kRefresh) ?? '').isNotEmpty;
  }

  static Future<String?> userKey() async =>
      (await SharedPreferences.getInstance()).getString(_kUserKey);
  static Future<String?> accessToken() async =>
      (await SharedPreferences.getInstance()).getString(_kAccess);
  static Future<String?> refreshToken() async =>
      (await SharedPreferences.getInstance()).getString(_kRefresh);
  static Future<String?> syncToken() async =>
      (await SharedPreferences.getInstance()).getString(_kSyncToken);
  static Future<String?> librarySyncUrl() async =>
      (await SharedPreferences.getInstance()).getString(_kLibrarySyncUrl);
  static Future<DateTime?> lastSyncAt() async {
    final s = (await SharedPreferences.getInstance()).getString(_kLastSyncAt);
    return s == null ? null : DateTime.tryParse(s);
  }

  static Future<void> saveUserKey(String userKey) async =>
      (await SharedPreferences.getInstance()).setString(_kUserKey, userKey);

  static Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kAccess, accessToken);
    await prefs.setString(_kRefresh, refreshToken);
  }

  static Future<void> saveSyncToken(String? token) async {
    final prefs = await SharedPreferences.getInstance();
    if (token == null || token.isEmpty) {
      await prefs.remove(_kSyncToken);
    } else {
      await prefs.setString(_kSyncToken, token);
    }
  }

  static Future<void> saveLibrarySyncUrl(String url) async =>
      (await SharedPreferences.getInstance()).setString(_kLibrarySyncUrl, url);

  static Future<void> markSynced() async => (await SharedPreferences.getInstance())
      .setString(_kLastSyncAt, DateTime.now().toIso8601String());

  /// Déconnexion : on garde l'identité de la liseuse virtuelle (réutilisable),
  /// on purge tout le reste.
  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    for (final k in [
      _kUserKey,
      _kAccess,
      _kRefresh,
      _kSyncToken,
      _kLibrarySyncUrl,
      _kLastSyncAt,
    ]) {
      await prefs.remove(k);
    }
  }
}
