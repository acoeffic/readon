// lib/services/referral_prompt.dart
//
// Invitations de parrainage contextuelles, affichées aux « moments de fierté »
// (livre terminé, paliers de flow) plutôt que cachées dans les Réglages.
//
// Pourquoi (analyse du 09/11/2026) : le parrainage est branché de bout en bout
// depuis août mais n'avait qu'une ligne en base (1 invitation « pending »),
// pour 230 profils : personne ne le voyait. On demande quand l'utilisateur est
// content, avec des garde-fous pour ne jamais harceler :
//  - un même déclencheur (ce livre, ce palier, ce défi) ne se présente
//    qu'une fois par compte ;
//  - rien en mode solo (lecture sans aspect social) ;
//  - au moins [_cooldownDays] jours entre deux invitations, tous déclencheurs
//    confondus ;
//  - au plus [_maxPrompts] invitations au total par compte.
//
// Révision du 28/12/2026 : 72 cartes vues par ~66 personnes en 6 semaines pour
// 1 seul partage. La carte « livre terminé » était tout en bas de la page, et
// son unique affichage pouvait être consommé en rouvrant un vieux livre lu.
// Désormais : seulement quand le livre VIENT d'être terminé, en haut de page,
// à chaque livre (délai et plafond inchangés), palier de 5 jours, défi réussi.
//
// Complémentaire de FriendChallengeOffer (défi à deux, 2e journée de lecture),
// qui reste prioritaire sur l'écran de fin de session.

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ReferralPrompt {
  ReferralPrompt._();

  /// Déclencheurs (valeur envoyée dans la property `source` d'analytics).
  static const String bookFinished = 'book_finished';
  static const String challengeCompleted = 'challenge_completed';
  static String streak(int days) => 'streak_$days';

  /// Clés « déjà vu » : une par livre et par défi, pour que le moment suivant
  /// puisse à son tour déclencher une invitation.
  static String bookKey(Object bookId) => '$bookFinished:$bookId';
  static String challengeKey(String id) => '$challengeCompleted:$id';

  /// Paliers de flow qui déclenchent une invitation.
  static const Set<int> streakMilestones = {5, 7, 14, 30};

  static const int _cooldownDays = 10;
  static const int _maxPrompts = 5;

  static const _seenKey = 'referral_prompt_seen_triggers';
  static const _lastKey = 'referral_prompt_last_ms';
  static const _userKey = 'referral_prompt_user';

  /// Règle pure (testable) : déclencheur jamais vu, plafond et délai respectés.
  @visibleForTesting
  static bool isAllowed({
    required String trigger,
    required List<String> seen,
    required DateTime? lastShown,
    required DateTime now,
  }) {
    if (seen.contains(trigger)) return false;
    if (seen.length >= _maxPrompts) return false;
    if (lastShown == null) return true;
    return now.difference(lastShown).inDays >= _cooldownDays;
  }

  /// true si l'invitation [trigger] peut être affichée maintenant.
  /// Best-effort : toute erreur → false (on ne montre rien).
  static Future<bool> shouldPrompt(String trigger) async {
    try {
      final uid = Supabase.instance.client.auth.currentUser?.id;
      if (uid == null) return false;
      final prefs = await SharedPreferences.getInstance();
      await _resetIfOtherUser(prefs, uid);

      final lastMs = prefs.getInt(_lastKey);
      final allowed = isAllowed(
        trigger: trigger,
        seen: prefs.getStringList(_seenKey) ?? const <String>[],
        lastShown: lastMs == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(lastMs),
        now: DateTime.now(),
      );
      if (!allowed) return false;

      final profile = await Supabase.instance.client
          .from('profiles')
          .select('solo_mode')
          .eq('id', uid)
          .maybeSingle();
      return profile?['solo_mode'] != true;
    } catch (e) {
      debugPrint('Erreur ReferralPrompt.shouldPrompt: $e');
      return false;
    }
  }

  /// Marque l'invitation comme affichée : elle ne reviendra pas pour ce
  /// déclencheur, et le délai avant la suivante démarre.
  static Future<void> markShown(String trigger) async {
    try {
      final uid = Supabase.instance.client.auth.currentUser?.id;
      if (uid == null) return;
      final prefs = await SharedPreferences.getInstance();
      await _resetIfOtherUser(prefs, uid);
      final seen = [...(prefs.getStringList(_seenKey) ?? const <String>[])];
      if (!seen.contains(trigger)) seen.add(trigger);
      await prefs.setStringList(_seenKey, seen);
      await prefs.setInt(_lastKey, DateTime.now().millisecondsSinceEpoch);
    } catch (e) {
      debugPrint('Erreur ReferralPrompt.markShown: $e');
    }
  }

  /// Les compteurs sont locaux à l'appareil : on les remet à zéro si un autre
  /// compte se connecte, pour ne pas hériter de l'historique du précédent.
  static Future<void> _resetIfOtherUser(
      SharedPreferences prefs, String uid) async {
    if (prefs.getString(_userKey) == uid) return;
    await prefs.remove(_seenKey);
    await prefs.remove(_lastKey);
    await prefs.setString(_userKey, uid);
  }
}
