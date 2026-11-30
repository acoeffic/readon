// lib/services/kobo_http_sync.dart
//
// Sync Kobo en PUR HTTP (aucun accès Supabase, aucune WebView) : utilisable
// au premier plan comme dans l'isolate workmanager. Spec : KOBO_SYNC_SPEC.md.
//
// API privée des liseuses Kobo (reverse-engineerée par kobodl / calibre-web) :
//   1. Activation : GET auth.kobobooks.com/ActivateOnWeb → code à saisir sur
//      kobo.com/activate + endpoint de polling → UserKey.
//   2. POST storeapi.kobo.com/v1/auth/device → AccessToken + RefreshToken.
//   3. GET /v1/initialization → Resources.library_sync.
//   4. GET library_sync (header x-kobo-synctoken, repagination tant que
//      `x-kobo-sync: continue`) → entitlements + ReadingStates.
//
// ⚠️ Les noms de champs viennent de la lecture de kobodl/calibre-web, pas d'un
// compte réel : valider avec `node tool/kobo_dump.js` avant de brancher l'UI.
// Les parseurs sont des fonctions pures (testables sans réseau).
import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'kobo_auth_store.dart';

const String kKoboAuthHost = 'https://auth.kobobooks.com';
const String kKoboStoreApi = 'https://storeapi.kobo.com';
const String kKoboPlatformId = '00000000-0000-0000-0000-000000004000';
const String kKoboAppVersion = '4.38.23171';
const Duration kKoboTimeout = Duration(seconds: 8);

/// Progression d'un livre telle que vue par Kobo, fusion de l'entitlement
/// (métadonnées) et du ReadingState (progression).
class KoboBookProgress {
  final String entitlementId;
  final String title;
  final String? author;
  final String? isbn;
  final String? coverUrl;

  /// 0–100, `null` si aucun ReadingState reçu.
  final double? percent;

  /// Cumul Kobo (minutes), `null` si absent. Peut valoir 0 depuis l'app mobile.
  final int? spentMinutes;

  /// `ReadyToRead` | `Reading` | `Finished`.
  final String? status;

  /// Horodatage du dernier marque-page (`CurrentBookmark.LastModified`).
  final DateTime? lastModified;
  final DateTime? lastTimeFinished;
  final DateTime? lastTimeStartedReading;

  const KoboBookProgress({
    required this.entitlementId,
    this.title = '',
    this.author,
    this.isbn,
    this.coverUrl,
    this.percent,
    this.spentMinutes,
    this.status,
    this.lastModified,
    this.lastTimeFinished,
    this.lastTimeStartedReading,
  });

  bool get isFinished => status == 'Finished' || (percent ?? 0) >= 100;

  KoboBookProgress merge(KoboBookProgress other) => KoboBookProgress(
        entitlementId: entitlementId,
        title: other.title.isNotEmpty ? other.title : title,
        author: other.author ?? author,
        isbn: other.isbn ?? isbn,
        coverUrl: other.coverUrl ?? coverUrl,
        percent: other.percent ?? percent,
        spentMinutes: other.spentMinutes ?? spentMinutes,
        status: other.status ?? status,
        lastModified: other.lastModified ?? lastModified,
        lastTimeFinished: other.lastTimeFinished ?? lastTimeFinished,
        lastTimeStartedReading:
            other.lastTimeStartedReading ?? lastTimeStartedReading,
      );
}

/// Résultat de l'étape 1 de l'activation.
class KoboActivation {
  /// Code à saisir sur kobo.com/activate.
  final String code;

  /// URL à interroger jusqu'à `Status == "Complete"`.
  final String pollUrl;
  const KoboActivation({required this.code, required this.pollUrl});
}

class KoboSyncResult {
  final List<KoboBookProgress> books;
  final bool authExpired;
  final String? error;
  const KoboSyncResult({
    this.books = const [],
    this.authExpired = false,
    this.error,
  });
  bool get ok => error == null && !authExpired;
}

// ─────────────────────────── Parseurs purs ───────────────────────────

/// Extrait code + endpoint de polling du HTML d'`ActivateOnWeb`.
KoboActivation? parseActivationHtml(String html) {
  final code = RegExp(r'%26code%3D(\d+)').firstMatch(html)?.group(1) ??
      RegExp(r'[?&]code=(\d+)').firstMatch(html)?.group(1);
  final poll =
      RegExp(r'data-poll-endpoint="([^"]+)"').firstMatch(html)?.group(1);
  if (code == null || poll == null) return null;
  final pollUrl = poll.startsWith('http') ? poll : '$kKoboAuthHost$poll';
  return KoboActivation(
      code: code, pollUrl: pollUrl.replaceAll('&amp;', '&'));
}

/// Réponse du polling → UserKey si l'activation est terminée.
String? parsePollUserKey(Map<String, dynamic> json) {
  if (json['Status'] != 'Complete') return null;
  final redirect = json['RedirectUrl']?.toString();
  if (redirect == null) return null;
  return Uri.tryParse(redirect)?.queryParameters['userKey'];
}

DateTime? _date(dynamic v) =>
    v == null ? null : DateTime.tryParse(v.toString())?.toLocal();

double? _num(dynamic v) {
  if (v is num) return v.toDouble();
  return v == null ? null : double.tryParse(v.toString());
}

String? _firstAuthor(Map<String, dynamic> meta) {
  final roles = meta['ContributorRoles'];
  if (roles is List && roles.isNotEmpty) {
    final n = roles.first is Map ? (roles.first as Map)['Name'] : null;
    if (n != null && n.toString().isNotEmpty) return n.toString();
  }
  final c = meta['Contributors'];
  if (c is List && c.isNotEmpty) return c.first.toString();
  if (c is String && c.isNotEmpty) return c;
  return null;
}

KoboBookProgress? _fromReadingState(Map rs) {
  final id = rs['EntitlementId']?.toString();
  if (id == null || id.isEmpty) return null;
  final bookmark = rs['CurrentBookmark'] is Map ? rs['CurrentBookmark'] as Map : {};
  final stats = rs['Statistics'] is Map ? rs['Statistics'] as Map : {};
  final info = rs['StatusInfo'] is Map ? rs['StatusInfo'] as Map : {};
  return KoboBookProgress(
    entitlementId: id,
    percent: _num(bookmark['ProgressPercent']),
    spentMinutes: _num(stats['SpentReadingMinutes'])?.round(),
    status: info['Status']?.toString(),
    lastModified: _date(bookmark['LastModified']),
    lastTimeFinished: _date(info['LastTimeFinished']),
    lastTimeStartedReading: _date(info['LastTimeStartedReading']),
  );
}

KoboBookProgress? _fromEntitlement(Map ent) {
  final entitlement = ent['BookEntitlement'] is Map ? ent['BookEntitlement'] as Map : {};
  final meta = ent['BookMetadata'] is Map
      ? Map<String, dynamic>.from(ent['BookMetadata'] as Map)
      : <String, dynamic>{};
  final id = (entitlement['Id'] ?? meta['EntitlementId'])?.toString();
  if (id == null || id.isEmpty) return null;
  final coverId = meta['CoverImageId']?.toString();
  final isbn = (meta['Isbn'] ?? meta['ISBN'])?.toString();
  var base = KoboBookProgress(
    entitlementId: id,
    title: meta['Title']?.toString() ?? '',
    author: _firstAuthor(meta),
    isbn: (isbn == null || isbn.isEmpty) ? null : isbn,
    coverUrl: (coverId == null || coverId.isEmpty)
        ? null
        : 'https://cdn.kobo.com/book-images/$coverId/1200/1600/false/image.jpg',
  );
  // Un NewEntitlement peut embarquer son ReadingState.
  if (ent['ReadingState'] is Map) {
    final rs = _fromReadingState(ent['ReadingState'] as Map);
    if (rs != null) base = base.merge(rs);
  }
  return base;
}

/// Fusionne les entrées d'une page de sync dans [acc] (clé : entitlementId).
/// Ignore les entrées inconnues (ex. `NewTag`, `DeletedEntitlement`).
void mergeSyncEntries(List<dynamic> entries, Map<String, KoboBookProgress> acc) {
  void put(KoboBookProgress? p) {
    if (p == null) return;
    final cur = acc[p.entitlementId];
    acc[p.entitlementId] = cur == null ? p : cur.merge(p);
  }

  for (final e in entries) {
    if (e is! Map) continue;
    for (final key in ['NewEntitlement', 'ChangedEntitlement']) {
      if (e[key] is Map) put(_fromEntitlement(e[key] as Map));
    }
    for (final key in ['ChangedReadingState', 'NewReadingState']) {
      final v = e[key];
      if (v is Map && v['ReadingState'] is Map) {
        put(_fromReadingState(v['ReadingState'] as Map));
      }
    }
  }
}

// ───────────────────────────── Réseau ─────────────────────────────

class KoboHttpSync {
  final http.Client _client;
  KoboHttpSync({http.Client? client}) : _client = client ?? http.Client();

  static Map<String, String> get _jsonHeaders => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  /// Étape 1 : demande un code d'activation.
  Future<KoboActivation?> startActivation() async {
    final res = await _client
        .get(Uri.parse('$kKoboAuthHost/ActivateOnWeb'))
        .timeout(kKoboTimeout);
    if (res.statusCode != 200) return null;
    return parseActivationHtml(res.body);
  }

  /// Étape 2 : interroge l'endpoint jusqu'à activation (ou timeout 5 min).
  /// Retourne la UserKey, ou `null`.
  Future<String?> pollActivation(
    KoboActivation activation, {
    Duration interval = const Duration(seconds: 3),
    Duration timeout = const Duration(minutes: 5),
  }) async {
    final deadline = DateTime.now().add(timeout);
    while (DateTime.now().isBefore(deadline)) {
      try {
        final res = await _client
            .get(Uri.parse(activation.pollUrl))
            .timeout(kKoboTimeout);
        if (res.statusCode == 200) {
          final key = parsePollUserKey(
              jsonDecode(res.body) as Map<String, dynamic>);
          if (key != null) return key;
        }
      } catch (e) {
        debugPrint('KoboHttpSync: poll KO: $e');
      }
      await Future<void>.delayed(interval);
    }
    return null;
  }

  Map<String, dynamic> _authBody(Map<String, dynamic> extra) => {
        'AffiliateName': 'Kobo',
        'AppVersion': kKoboAppVersion,
        // À confirmer avec tool/kobo_dump.js : kobodl envoie la forme base64
        // du PlatformId.
        'ClientKey': base64.encode(utf8.encode(kKoboPlatformId)),
        'PlatformId': kKoboPlatformId,
        ...extra,
      };

  /// Étape 3 : UserKey → jetons. Stocke dans [KoboAuthStore].
  Future<bool> authenticateDevice(String userKey) async {
    final id = await KoboAuthStore.deviceIdentity();
    final res = await _client
        .post(
          Uri.parse('$kKoboStoreApi/v1/auth/device'),
          headers: _jsonHeaders,
          body: jsonEncode(_authBody({
            'DeviceId': id.deviceId,
            'SerialNumber': id.serial,
            'UserKey': userKey,
          })),
        )
        .timeout(kKoboTimeout);
    if (res.statusCode != 200) {
      debugPrint('KoboHttpSync: auth/device ${res.statusCode}');
      return false;
    }
    final j = jsonDecode(res.body) as Map<String, dynamic>;
    final access = j['AccessToken']?.toString();
    final refresh = j['RefreshToken']?.toString();
    if (access == null || refresh == null) return false;
    await KoboAuthStore.saveUserKey(userKey);
    await KoboAuthStore.saveTokens(accessToken: access, refreshToken: refresh);
    return true;
  }

  Future<bool> _refresh() async {
    final refresh = await KoboAuthStore.refreshToken();
    if (refresh == null) return false;
    final res = await _client
        .post(
          Uri.parse('$kKoboStoreApi/v1/auth/refresh'),
          headers: _jsonHeaders,
          body: jsonEncode(_authBody({'RefreshToken': refresh})),
        )
        .timeout(kKoboTimeout);
    if (res.statusCode != 200) return false;
    final j = jsonDecode(res.body) as Map<String, dynamic>;
    final a = j['AccessToken']?.toString();
    final r = j['RefreshToken']?.toString();
    if (a == null) return false;
    await KoboAuthStore.saveTokens(accessToken: a, refreshToken: r ?? refresh);
    return true;
  }

  /// GET authentifié ; sur 401, un refresh puis un seul retry.
  /// `null` = authentification perdue.
  Future<http.Response?> _authedGet(Uri uri, {Map<String, String>? extra}) async {
    for (var attempt = 0; attempt < 2; attempt++) {
      final token = await KoboAuthStore.accessToken();
      if (token == null) return null;
      final res = await _client.get(uri, headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
        ...?extra,
      }).timeout(kKoboTimeout);
      if (res.statusCode != 401) return res;
      if (attempt == 0 && await _refresh()) continue;
      return null;
    }
    return null;
  }

  Future<String?> _resolveLibrarySyncUrl() async {
    final cached = await KoboAuthStore.librarySyncUrl();
    if (cached != null) return cached;
    final res = await _authedGet(Uri.parse('$kKoboStoreApi/v1/initialization'));
    if (res == null || res.statusCode != 200) return null;
    final resources = (jsonDecode(res.body) as Map)['Resources'];
    final url = resources is Map ? resources['library_sync']?.toString() : null;
    if (url != null) await KoboAuthStore.saveLibrarySyncUrl(url);
    return url;
  }

  /// Sync complet (repagine tant que le serveur dit `continue`). Le synctoken
  /// est persisté après chaque page : un sync interrompu reprend où il en était.
  Future<KoboSyncResult> run() async {
    try {
      final url = await _resolveLibrarySyncUrl();
      if (url == null) return const KoboSyncResult(authExpired: true);
      final acc = <String, KoboBookProgress>{};
      for (var page = 0; page < 50; page++) {
        final token = await KoboAuthStore.syncToken();
        final res = await _authedGet(Uri.parse(url),
            extra: {if (token != null) 'x-kobo-synctoken': token});
        if (res == null) return const KoboSyncResult(authExpired: true);
        if (res.statusCode != 200) {
          return KoboSyncResult(error: 'sync HTTP ${res.statusCode}');
        }
        final body = jsonDecode(res.body);
        if (body is List) mergeSyncEntries(body, acc);
        await KoboAuthStore.saveSyncToken(res.headers['x-kobo-synctoken']);
        if (res.headers['x-kobo-sync'] != 'continue') break;
      }
      await KoboAuthStore.markSynced();
      // Du plus ancien au plus récent (comme .reversed côté Kindle).
      final list = acc.values.toList()
        ..sort((a, b) => (a.lastModified ?? DateTime(1970))
            .compareTo(b.lastModified ?? DateTime(1970)));
      return KoboSyncResult(books: list);
    } on TimeoutException {
      return const KoboSyncResult(error: 'timeout');
    } catch (e) {
      return KoboSyncResult(error: e.toString());
    }
  }

  void close() => _client.close();
}
