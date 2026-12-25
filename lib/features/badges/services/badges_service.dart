// lib/features/badges/services/badges_service.dart

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:lexday/services/access_guard.dart';
import 'package:lexday/utils/device_l10n.dart';

class UserBadge {
  final String id;
  final String name;
  final String description;
  final String icon;
  final String category;
  final int requirement;
  final String color;
  final DateTime? unlockedAt;
  final int progress;
  final bool isUnlocked;
  final bool isPremium;
  final bool isSecret;
  final bool isAnimated;
  final String progressUnit;
  final String? lottieAsset;
  final int sortOrder;
  final String? tier;

  UserBadge({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.category,
    required this.requirement,
    required this.color,
    this.unlockedAt,
    required this.progress,
    required this.isUnlocked,
    this.isPremium = false,
    this.isSecret = false,
    this.isAnimated = false,
    this.progressUnit = 'livres',
    this.lottieAsset,
    this.sortOrder = 0,
    this.tier,
  });

  factory UserBadge.fromJson(dynamic json) {
    final map = json is Map<String, dynamic>
        ? json
        : Map<String, dynamic>.from(json as Map);

    return UserBadge(
      id: map['badge_id']?.toString() ?? '',
      name: map['name']?.toString() ?? '',
      description: map['description']?.toString() ?? '',
      icon: map['icon']?.toString() ?? '',
      category: map['category']?.toString() ?? '',
      requirement: (map['requirement'] as num?)?.toInt() ?? 0,
      color: map['color']?.toString() ?? '#000000',
      unlockedAt: map['unlocked_at'] != null
          ? DateTime.tryParse(map['unlocked_at'].toString())
          : null,
      progress: (map['progress'] as num?)?.toInt() ?? 0,
      isUnlocked: map['is_unlocked'] == true,
      isPremium: map['is_premium'] == true,
      isSecret: map['is_secret'] == true,
      isAnimated: map['is_animated'] == true,
      progressUnit: map['progress_unit']?.toString() ?? 'livres',
      lottieAsset: map['lottie_asset']?.toString(),
      sortOrder: (map['sort_order'] as num?)?.toInt() ?? 0,
      tier: map['tier']?.toString(),
    );
  }

  /// Progression en pourcentage (0.0 à 1.0)
  double get progressPercentage {
    if (isUnlocked) return 1.0;
    if (requirement == 0) return 0.0;
    return (progress / requirement).clamp(0.0, 1.0);
  }

  /// Texte de progression avec l'unité appropriée
  String get progressText {
    if (progressUnit == 'minutes') {
      final progressHours = (progress / 60).floor();
      final requirementHours = (requirement / 60).floor();
      return '${progressHours}h / ${requirementHours}h';
    }
    if (progressUnit.isEmpty) {
      return isUnlocked ? 'Débloqué' : 'Verrouillé';
    }
    return '$progress / $requirement $progressUnit';
  }

  /// Unités dont la forme plurielle ne se forme pas en retirant un simple
  /// "s" final (donc laissées invariantes au singulier).
  static const _invariantProgressUnits = {'mois', 'avis'};

  /// Rend explicite la distance au prochain palier ("plus que 2 jours",
  /// "à 3 livres du badge suivant") — item #2 du plan dopamine : le
  /// "presque" doit être visible, pas seulement calculé côté serveur.
  /// Vide si débloqué, sans exigence numérique (`requirement == 0`), ou
  /// sans unité (badges purement booléens, `progress_unit` vide).
  String get nearMissText {
    if (isUnlocked || requirement <= 0) return '';
    final remaining = requirement - progress;
    if (remaining <= 0) return '';

    if (progressUnit == 'minutes') {
      final hours = remaining ~/ 60;
      final minutes = remaining % 60;
      if (hours > 0 && minutes > 0) {
        return deviceL10n().badgeNearHoursMinutes(hours, minutes.toString().padLeft(2, '0'));
      }
      if (hours > 0) return deviceL10n().badgeNearHours(hours);
      return deviceL10n().badgeNearMinutes(minutes);
    }

    if (progressUnit.isEmpty) return '';

    if (remaining == 1) {
      final unit = _invariantProgressUnits.contains(progressUnit)
          ? progressUnit
          : (progressUnit.endsWith('s')
              ? progressUnit.substring(0, progressUnit.length - 1)
              : progressUnit);
      return deviceL10n().badgeRemainingOne(unit);
    }
    return deviceL10n().badgeRemainingMany(remaining, progressUnit);
  }
}

class BadgesService {
  final SupabaseClient _supabase = Supabase.instance.client;

  static final Map<String, String> _descriptions = {};

  /// Description d'un badge du catalogue. Cherche par nom si l'id manque
  /// (anciennes activités du feed). Null si le badge n'existe plus.
  Future<String?> getBadgeDescription(String? badgeId, String name) async {
    final byId = badgeId != null && badgeId.isNotEmpty;
    final key = byId ? badgeId : name;
    final cached = _descriptions[key];
    if (cached != null) return cached;

    final rows = await _supabase
        .from('badges')
        .select('description')
        .eq(byId ? 'id' : 'name', key)
        .limit(1);
    if (rows.isEmpty) return null;
    return _descriptions[key] = rows.first['description'] as String;
  }

  /// Récupérer les badges d'un utilisateur
  Future<List<UserBadge>> getUserBadges() async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return [];

      final response = await _supabase.rpc(
        'get_all_user_badges',
        params: {'p_user_id': userId},
      );

      if (response == null) return _getFallbackBadges(userId);

      final List<dynamic> list = response is List ? response : [response];
      if (list.isEmpty) return _getFallbackBadges(userId);

      return list
          .map((item) => UserBadge.fromJson(item))
          .toList();
    } catch (e, stack) {
      debugPrint('❌ ERREUR getUserBadges RPC: $e');
      debugPrint('❌ Stack: $stack');
      // Fallback: charger les badges directement depuis les tables
      try {
        final userId = _supabase.auth.currentUser?.id;
        if (userId == null) return [];
        return _getFallbackBadges(userId);
      } catch (e2) {
        debugPrint('❌ ERREUR getUserBadges fallback: $e2');
        return [];
      }
    }
  }

  /// Fallback quand le RPC échoue : charge les badges depuis les tables directement
  Future<List<UserBadge>> _getFallbackBadges(String userId) async {
    debugPrint('⚠️ getUserBadges: utilisation du fallback (requête directe)');

    final badgesResponse = await _supabase
        .from('badges')
        .select()
        .order('category')
        .order('sort_order')
        .order('requirement');

    final userBadgesResponse = await _supabase
        .from('user_badges')
        .select()
        .eq('user_id', userId);

    final List<dynamic> allBadges =
        badgesResponse is List ? badgesResponse : [];
    final List<dynamic> earnedBadges =
        userBadgesResponse is List ? userBadgesResponse : [];

    final earnedMap = <String, dynamic>{};
    for (final ub in earnedBadges) {
      final map = ub is Map<String, dynamic>
          ? ub
          : Map<String, dynamic>.from(ub as Map);
      earnedMap[map['badge_id']?.toString() ?? ''] = map;
    }

    return allBadges.map((item) {
      final map = item is Map<String, dynamic>
          ? item
          : Map<String, dynamic>.from(item as Map);
      final badgeId = map['id']?.toString() ?? '';
      final earned = earnedMap[badgeId];
      final earnedMap2 = earned is Map<String, dynamic>
          ? earned
          : earned != null
              ? Map<String, dynamic>.from(earned as Map)
              : null;

      return UserBadge(
        id: badgeId,
        name: map['name']?.toString() ?? '',
        description: map['description']?.toString() ?? '',
        icon: map['icon']?.toString() ?? '',
        category: map['category']?.toString() ?? '',
        requirement: (map['requirement'] as num?)?.toInt() ?? 0,
        color: map['color']?.toString() ?? '#000000',
        unlockedAt: earnedMap2?['unlocked_at'] != null
            ? DateTime.tryParse(earnedMap2!['unlocked_at'].toString())
            : null,
        progress: 0, // Pas de progression sans le RPC
        isUnlocked: earnedMap2 != null,
        isPremium: map['is_premium'] == true,
        isSecret: map['is_secret'] == true,
        isAnimated: map['is_animated'] == true,
        progressUnit: map['progress_unit']?.toString() ?? 'livres',
        lottieAsset: map['lottie_asset']?.toString(),
        sortOrder: (map['sort_order'] as num?)?.toInt() ?? 0,
        tier: map['tier']?.toString(),
      );
    }).toList();
  }

  /// Récupérer les badges d'un utilisateur par son ID.
  /// Vérifie que le demandeur est autorisé (soi-même, ami, ou profil public).
  Future<List<UserBadge>> getUserBadgesById(String userId) async {
    try {
      if (!await canAccessUserData(userId)) return [];

      final currentUserId = _supabase.auth.currentUser?.id;
      final isOwnUser = currentUserId == userId;

      final response = await _supabase.rpc(
        'get_all_user_badges',
        params: {'p_user_id': userId},
      );

      if (response == null) {
        return isOwnUser ? _getFallbackBadges(userId) : [];
      }

      final List<dynamic> list = response is List ? response : [response];
      if (list.isEmpty) {
        return isOwnUser ? _getFallbackBadges(userId) : [];
      }

      return list
          .map((item) => UserBadge.fromJson(item))
          .toList();
    } catch (e) {
      debugPrint('Erreur getUserBadgesById RPC: $e');
      final currentUserId = _supabase.auth.currentUser?.id;
      if (currentUserId == userId) {
        try {
          return _getFallbackBadges(userId);
        } catch (e2) {
          debugPrint('Erreur getUserBadgesById fallback: $e2');
        }
      }
      return [];
    }
  }

  /// Vérifier et attribuer les badges (après une session)
  Future<List<UserBadge>> checkAndAwardBadges() async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return [];

      final response = await _supabase.rpc(
        'check_and_award_badges',
        params: {'p_user_id': userId},
      );

      if (response == null) return [];

      final List<dynamic> list = response is List ? response : [response];
      if (list.isEmpty) return [];

      // Retourner les badges nouvellement débloqués
      return list.map((item) {
        final map = item is Map<String, dynamic>
            ? item
            : Map<String, dynamic>.from(item as Map);

        return UserBadge(
          id: map['badge_id']?.toString() ?? '',
          name: map['badge_name']?.toString() ?? '',
          description: '',
          icon: map['badge_icon']?.toString() ?? '📚',
          category: map['badge_category']?.toString() ?? 'books_completed',
          requirement: 0,
          color: map['badge_color']?.toString() ?? '#3498db',
          unlockedAt: DateTime.now(),
          progress: 0,
          isUnlocked: true,
          isPremium: map['badge_is_premium'] == true,
          isSecret: map['badge_is_secret'] == true,
          isAnimated: map['badge_is_animated'] == true,
          lottieAsset: map['badge_lottie_asset']?.toString(),
        );
      }).toList();
    } catch (e) {
      debugPrint('Erreur checkAndAwardBadges: $e');
      return [];
    }
  }

  /// Vérifier et attribuer les badges secrets via RPC serveur.
  /// Les timestamps sont vérifiés côté serveur (non manipulables).
  Future<List<UserBadge>> checkSecretBadges({
    required String sessionId,
    required bool bookFinished,
  }) async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return [];

      final result = await _supabase.rpc(
        'check_and_award_secret_badges',
        params: {
          'p_session_id': sessionId,
          'p_book_finished': bookFinished,
        },
      );

      final rows = List<Map<String, dynamic>>.from(result ?? []);
      return rows.map((row) => UserBadge(
        id: row['badge_id'] as String,
        name: row['badge_name'] as String,
        description: row['badge_desc'] as String,
        icon: row['badge_icon'] as String,
        category: 'secret',
        requirement: 1,
        color: row['badge_color'] as String,
        unlockedAt: DateTime.now(),
        progress: 1,
        isUnlocked: true,
        isSecret: true,
      )).toList();
    } catch (e) {
      debugPrint('Erreur checkSecretBadges: $e');
      return [];
    }
  }

  /// Compter les livres terminés
  Future<int> getCompletedBooksCount() async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return 0;

      final response = await _supabase.rpc(
        'count_completed_books',
        params: {'p_user_id': userId},
      );

      return (response as num?)?.toInt() ?? 0;
    } catch (e) {
      debugPrint('Erreur getCompletedBooksCount: $e');
      return 0;
    }
  }

  /// Stream en temps réel des badges
  Stream<List<UserBadge>> watchUserBadges() {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return Stream.value([]);

    return _supabase
        .from('user_badges')
        .stream(primaryKey: ['id'])
        .eq('user_id', userId)
        .asyncMap((_) async => await getUserBadges());
  }
}
