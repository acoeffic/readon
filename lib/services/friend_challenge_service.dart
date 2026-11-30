// lib/services/friend_challenge_service.dart
//
// Défi à deux : « N minutes de lecture par jour pendant D jours » entre amis.
// Backend : table friend_challenges + RPC invite_friend_challenge /
// respond_friend_challenge / end_friend_challenge / get_my_friend_challenges
// (migration 20261128000000_friend_challenges). Les jours validés sont
// calculés côté serveur depuis reading_sessions : rien à synchroniser ici.
//
// Distinct de ChallengeService, qui gère les défis de CLUB (group_challenges).

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'analytics_service.dart';

class FriendChallenge {
  final String id;

  /// 'pending' | 'active' | 'finished'
  final String phase;
  final bool isInviter;

  final int minutesPerDay;
  final int days;
  final DateTime? startsAt;
  final DateTime? endsAt;

  final String partnerId;
  final String partnerName;
  final String? partnerAvatar;

  /// Jours validés (null tant que le défi n'est pas accepté).
  final int? myDays;
  final int? partnerDays;

  /// Minutes que JE lis aujourd'hui (jamais celles du partenaire).
  final int? myTodayMinutes;

  const FriendChallenge({
    required this.id,
    required this.phase,
    required this.isInviter,
    required this.minutesPerDay,
    required this.days,
    this.startsAt,
    this.endsAt,
    required this.partnerId,
    required this.partnerName,
    this.partnerAvatar,
    this.myDays,
    this.partnerDays,
    this.myTodayMinutes,
  });

  bool get isPendingForMe => phase == 'pending' && !isInviter;
  bool get isPendingForPartner => phase == 'pending' && isInviter;
  bool get isActive => phase == 'active';
  bool get isFinished => phase == 'finished';

  /// Je suis allé au bout du défi.
  bool get iSucceeded => (myDays ?? 0) >= days;

  /// Jour courant du défi (1..days), d'après la date de début.
  int get currentDay {
    final start = startsAt;
    if (start == null) return 1;
    final elapsed = DateTime.now().difference(start).inDays + 1;
    return elapsed.clamp(1, days);
  }

  /// Minutes restantes aujourd'hui pour valider la journée (0 si atteint).
  int get todayMinutesLeft {
    final left = minutesPerDay - (myTodayMinutes ?? 0);
    return left < 0 ? 0 : left;
  }

  factory FriendChallenge.fromJson(Map<String, dynamic> json) {
    final partner = Map<String, dynamic>.from(json['partner'] as Map);
    int? asInt(dynamic v) => (v as num?)?.toInt();
    DateTime? asDate(dynamic v) =>
        v == null ? null : DateTime.tryParse(v.toString())?.toLocal();
    final name = (partner['display_name'] as String?)?.trim();
    return FriendChallenge(
      id: json['id'] as String,
      phase: json['phase'] as String? ?? 'pending',
      isInviter: json['is_inviter'] as bool? ?? false,
      minutesPerDay: asInt(json['minutes_per_day']) ?? 15,
      days: asInt(json['days']) ?? 7,
      startsAt: asDate(json['starts_at']),
      endsAt: asDate(json['ends_at']),
      partnerId: partner['id'] as String,
      partnerName: (name != null && name.isNotEmpty) ? name : '?',
      partnerAvatar: partner['avatar_url'] as String?,
      myDays: asInt(json['my_days']),
      partnerDays: asInt(json['partner_days']),
      myTodayMinutes: asInt(json['my_today_minutes']),
    );
  }
}

class FriendChallengeService {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// Rythme proposé en un tap.
  static const int defaultMinutesPerDay = 15;
  static const int defaultDays = 7;

  /// Mes défis visibles (invitations, en cours, terminés depuis < 3 jours).
  /// Best-effort : toute erreur (ex. migration pas encore appliquée) → [].
  Future<List<FriendChallenge>> fetchMine() async {
    try {
      if (_supabase.auth.currentUser == null) return [];
      final res = await _supabase.rpc('get_my_friend_challenges');
      if (res == null) return [];
      return (res as List)
          .map((e) =>
              FriendChallenge.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } catch (e) {
      debugPrint('Erreur FriendChallengeService.fetchMine: $e');
      return [];
    }
  }

  /// Défie [friendId] (15 min × 7 jours par défaut). true si le défi existe
  /// (envoyé maintenant ou déjà ouvert avec cet ami).
  Future<bool> invite({
    required String friendId,
    int minutes = defaultMinutesPerDay,
    int days = defaultDays,
  }) async {
    try {
      await _supabase.rpc('invite_friend_challenge', params: {
        'p_friend_id': friendId,
        'p_minutes': minutes,
        'p_days': days,
      });
      unawaited(AnalyticsService().track(
        AnalyticsEvent.friendDuoChallengeInvited,
        properties: {'minutes': minutes, 'days': days},
      ));
      return true;
    } catch (e) {
      debugPrint('Erreur FriendChallengeService.invite: $e');
      return false;
    }
  }

  Future<bool> respond(FriendChallenge challenge,
      {required bool accept}) async {
    try {
      await _supabase.rpc('respond_friend_challenge',
          params: {'p_id': challenge.id, 'p_accept': accept});
      unawaited(AnalyticsService().track(
        accept
            ? AnalyticsEvent.friendDuoChallengeAccepted
            : AnalyticsEvent.friendDuoChallengeDeclined,
      ));
      return true;
    } catch (e) {
      debugPrint('Erreur FriendChallengeService.respond: $e');
      return false;
    }
  }

  /// Annule une invitation ou abandonne un défi en cours.
  Future<bool> end(FriendChallenge challenge) async {
    try {
      await _supabase
          .rpc('end_friend_challenge', params: {'p_id': challenge.id});
      unawaited(AnalyticsService().track(
        AnalyticsEvent.friendDuoChallengeEnded,
        properties: {'was_active': challenge.isActive},
      ));
      return true;
    } catch (e) {
      debugPrint('Erreur FriendChallengeService.end: $e');
      return false;
    }
  }
}
