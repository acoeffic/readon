import 'package:flutter/foundation.dart';

import 'reaction_service.dart';

/// État des réactions d'une activité, partagé entre la carte du feed et la
/// vignette ouverte par-dessus : une réaction posée dans l'une se voit
/// aussitôt dans l'autre.
class ActivityReactionsController extends ChangeNotifier {
  ActivityReactionsController(this.activityId, {ReactionService? service})
    : _service = service ?? ReactionService();

  final int activityId;
  final ReactionService _service;

  Map<String, int> _counts = {};
  String? _userEmoji;
  bool _saving = false;

  Map<String, int> get counts => _counts;
  String? get userEmoji => _userEmoji;

  Future<void> load() async {
    final data = await _service.getReactions(activityId);
    // Une réaction posée pendant le chargement est plus récente que la réponse.
    if (_saving) return;
    _counts = Map<String, int>.from(data['counts'] as Map);
    _userEmoji = data['userEmoji'] as String?;
    notifyListeners();
  }

  /// Pose, change ou retire la réaction : affichage immédiat, retour à l'état
  /// précédent si l'enregistrement échoue. Renvoie false en cas d'échec.
  Future<bool> toggle(String emoji) async {
    if (_saving) return true;
    _saving = true;
    final previousCounts = _counts;
    final previousEmoji = _userEmoji;

    final next = Map<String, int>.from(_counts);
    if (previousEmoji != null) {
      final left = (next[previousEmoji] ?? 1) - 1;
      if (left > 0) {
        next[previousEmoji] = left;
      } else {
        next.remove(previousEmoji);
      }
    }
    if (previousEmoji == emoji) {
      _userEmoji = null;
    } else {
      next[emoji] = (next[emoji] ?? 0) + 1;
      _userEmoji = emoji;
    }
    _counts = next;
    notifyListeners();

    try {
      await _service.toggleReaction(
        activityId,
        emoji,
        currentUserEmoji: previousEmoji,
      );
      return true;
    } catch (_) {
      _counts = previousCounts;
      _userEmoji = previousEmoji;
      notifyListeners();
      return false;
    } finally {
      _saving = false;
    }
  }
}
