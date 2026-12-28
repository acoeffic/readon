import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/group_challenge.dart';

class ChallengeService {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// Create a new challenge (admin only via RLS)
  Future<GroupChallenge> createChallenge({
    required String groupId,
    required String type,
    required String title,
    String? description,
    int? targetBookId,
    required int targetValue,
    int? targetDays,
    required DateTime endsAt,
    DateTime? startsAt,
  }) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');

    final response = await _supabase
        .from('group_challenges')
        .insert({
          'group_id': groupId,
          'creator_id': userId,
          'type': type,
          'title': title,
          'description': description,
          'target_book_id': targetBookId,
          'target_value': targetValue,
          'target_days': targetDays,
          'starts_at': (startsAt ?? DateTime.now()).toUtc().toIso8601String(),
          'ends_at': endsAt.toUtc().toIso8601String(),
        })
        .select()
        .single();

    // Le créateur rejoint automatiquement son défi (best-effort).
    try {
      await _supabase.from('challenge_participants').insert({
        'challenge_id': response['id'],
        'user_id': userId,
      });
    } catch (_) {}

    return GroupChallenge.fromJson(response);
  }

  /// Get all challenges for a group with user participation info
  Future<List<GroupChallenge>> getChallenges(String groupId) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');

    final response = await _supabase
        .from('group_challenges')
        .select('''
          *,
          books:target_book_id(title, cover_url),
          challenge_participants(count)
        ''')
        .eq('group_id', groupId)
        .order('created_at', ascending: false);

    // Fetch separately because !inner filters out non-participants
    final participationResponse = await _supabase
        .from('challenge_participants')
        .select('challenge_id, progress, completed')
        .eq('user_id', userId);

    final participationMap = <String, Map<String, dynamic>>{};
    for (final p in participationResponse) {
      participationMap[p['challenge_id'] as String] = p;
    }

    return (response as List).map((json) {
      final book = json['books'] as Map<String, dynamic>?;
      final cp = json['challenge_participants'];
      final participantCount = cp is List && cp.isNotEmpty
          ? ((cp.first as Map<String, dynamic>)['count'] as int? ?? 0)
          : 0;
      final myParticipation = participationMap[json['id'] as String];

      return GroupChallenge.fromJson({
        ...json,
        'target_book_title': book?['title'],
        'target_book_cover': book?['cover_url'],
        'participant_count': participantCount,
        'user_progress': myParticipation?['progress'],
        'user_completed': myParticipation?['completed'] ?? false,
        'user_joined': myParticipation != null,
      });
    }).toList();
  }

  /// Get active challenges for a group
  Future<List<GroupChallenge>> getActiveChallenges(String groupId) async {
    final all = await getChallenges(groupId);
    return all.where((c) => c.isActive).toList();
  }

  /// Join a challenge
  Future<void> joinChallenge(String challengeId) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');

    await _supabase
        .from('challenge_participants')
        .insert({
          'challenge_id': challengeId,
          'user_id': userId,
        });
  }

  /// Leave a challenge
  Future<void> leaveChallenge(String challengeId) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');

    await _supabase
        .from('challenge_participants')
        .delete()
        .eq('challenge_id', challengeId)
        .eq('user_id', userId);
  }

  /// Get participants for a challenge
  Future<List<ChallengeParticipant>> getParticipants(String challengeId) async {
    final response = await _supabase
        .from('challenge_participants')
        .select('''
          *,
          profiles:user_id(display_name, avatar_url)
        ''')
        .eq('challenge_id', challengeId)
        .order('progress', ascending: false);

    return (response as List).map((json) {
      final profile = json['profiles'] as Map<String, dynamic>?;
      return ChallengeParticipant.fromJson({
        ...json,
        'user_name': profile?['display_name'],
        'user_avatar': profile?['avatar_url'],
      });
    }).toList();
  }

  /// Update progress for current user in a challenge
  Future<void> updateProgress({
    required String challengeId,
    required int progress,
    bool completed = false,
  }) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return;

    final updates = <String, dynamic>{
      'progress': progress,
      'completed': completed,
    };
    if (completed) {
      updates['completed_at'] = DateTime.now().toUtc().toIso8601String();
    }

    await _supabase
        .from('challenge_participants')
        .update(updates)
        .eq('challenge_id', challengeId)
        .eq('user_id', userId);
  }

  /// Delete a challenge (admin only via RLS)
  Future<void> deleteChallenge(String challengeId) async {
    await _supabase
        .from('group_challenges')
        .delete()
        .eq('id', challengeId);
  }

  /// Get active challenges the user participates in (for progress tracking)
  Future<List<Map<String, dynamic>>> getUserActiveChallenges() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return [];

    final response = await _supabase
        .from('challenge_participants')
        .select('''
          challenge_id,
          progress,
          group_challenges!inner(
            id, type, target_value, target_days, target_book_id, starts_at, ends_at
          )
        ''')
        .eq('user_id', userId)
        .eq('completed', false);

    // Filter to only active challenges
    final now = DateTime.now();
    return (response as List).where((p) {
      final challenge = p['group_challenges'] as Map<String, dynamic>;
      final endsAt = DateTime.parse(challenge['ends_at'] as String);
      return endsAt.isAfter(now);
    }).map((p) {
      final challenge = p['group_challenges'] as Map<String, dynamic>;
      return {
        'challenge_id': p['challenge_id'],
        'current_progress': p['progress'],
        'type': challenge['type'],
        'target_value': challenge['target_value'],
        'target_days': challenge['target_days'],
        'target_book_id': challenge['target_book_id'],
        'starts_at': challenge['starts_at'],
        'ends_at': challenge['ends_at'],
      };
    }).toList();
  }

  /// Id du défi de club que l'utilisateur vient de réussir (dernier quart
  /// d'heure : endSession met la progression à jour juste avant l'écran de
  /// fin). null si aucun.
  Future<String?> getJustCompletedChallengeId() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return null;
    final since =
        DateTime.now().toUtc().subtract(const Duration(minutes: 15));
    final row = await _supabase
        .from('challenge_participants')
        .select('challenge_id')
        .eq('user_id', userId)
        .eq('completed', true)
        .gte('completed_at', since.toIso8601String())
        .order('completed_at', ascending: false)
        .limit(1)
        .maybeSingle();
    return row?['challenge_id'] as String?;
  }

  /// Nombre de jours (locaux) distincts, dans la fenêtre du défi, où le temps
  /// de lecture cumulé atteint [minutesPerDay]. `null` si indéterminable.
  Future<int?> _countQualifyingDays({
    required int minutesPerDay,
    String? startsAt,
    String? endsAt,
  }) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return null;
    try {
      var query = _supabase
          .from('reading_sessions')
          .select('start_time, end_time')
          .eq('user_id', userId)
          .not('end_time', 'is', null);
      if (startsAt != null) query = query.gte('start_time', startsAt);
      if (endsAt != null) query = query.lte('start_time', endsAt);
      final rows = await query.limit(5000);

      final perDay = <String, int>{};
      for (final r in rows as List<dynamic>) {
        final m = r as Map<String, dynamic>;
        final st = DateTime.tryParse(m['start_time'] as String? ?? '');
        final et = DateTime.tryParse(m['end_time'] as String? ?? '');
        if (st == null || et == null) continue;
        final local = st.toLocal();
        final key = '${local.year}-${local.month}-${local.day}';
        perDay[key] = (perDay[key] ?? 0) + et.difference(st).inMinutes;
      }
      return perDay.values.where((m) => m >= minutesPerDay).length;
    } catch (e) {
      debugPrint('ChallengeService._countQualifyingDays: $e');
      return null;
    }
  }

  /// Update challenge progress after a reading session
  Future<void> updateProgressAfterSession({
    required String bookId,
    required int pagesRead,
    required int durationMinutes,
  }) async {
    final activeChallenges = await getUserActiveChallenges();

    for (final challenge in activeChallenges) {
      final type = challenge['type'] as String;
      final challengeId = challenge['challenge_id'] as String;
      final currentProgress = challenge['current_progress'] as int;
      final targetValue = challenge['target_value'] as int;

      switch (type) {
        case 'read_book':
          final targetBookId = challenge['target_book_id'];
          if (targetBookId != null && targetBookId.toString() == bookId) {
            final newProgress = currentProgress + pagesRead;
            await updateProgress(
              challengeId: challengeId,
              progress: newProgress,
              completed: newProgress >= targetValue,
            );
          }
          break;

        case 'read_pages':
          final newProgress = currentProgress + pagesRead;
          await updateProgress(
            challengeId: challengeId,
            progress: newProgress,
            completed: newProgress >= targetValue,
          );
          break;

        case 'read_daily':
          // Progression = nombre de JOURS distincts où le total lu atteint
          // l'objectif quotidien, recalculé depuis les sessions : deux
          // sessions le même jour (ou le rejeu d'une file offline) ne
          // comptent plus deux fois.
          final targetDays = challenge['target_days'] as int? ?? 7;
          final days = await _countQualifyingDays(
            minutesPerDay: targetValue,
            startsAt: challenge['starts_at'] as String?,
            endsAt: challenge['ends_at'] as String?,
          );
          if (days != null && days != currentProgress) {
            await updateProgress(
              challengeId: challengeId,
              progress: days,
              completed: days >= targetDays,
            );
          }
          break;
      }
    }
  }
}
