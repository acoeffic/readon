import 'dart:convert';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/ai_conversation.dart';
import '../models/ai_message.dart';
import '../models/feature_flags.dart';
import '../utils/jwt_retry.dart';
import 'subscription_service.dart';

/// Exception levée quand l'utilisateur gratuit a atteint sa limite mensuelle.
class ChatLimitReachedException implements Exception {
  final String message;
  const ChatLimitReachedException(this.message);
  @override
  String toString() => message;
}

class ChatService {
  final SupabaseClient _supabase = Supabase.instance.client;
  final SubscriptionService _subscriptionService = SubscriptionService();

  static final ChatService _instance = ChatService._internal();
  factory ChatService() => _instance;
  ChatService._internal();

  /// Vérifie que l'utilisateur gratuit n'a pas dépassé sa limite mensuelle de messages
  Future<void> _enforceMessageLimit() async {
    final premium = await _subscriptionService.isPremium();
    if (premium) return;

    final count = await getMonthlyMessageCount();
    if (count >= FeatureFlags.maxFreeAiMessages) {
      throw const ChatLimitReachedException(
        'Tu as atteint ta limite de messages gratuits ce mois-ci.',
      );
    }
  }

  /// Récupérer toutes les conversations de l'utilisateur
  Future<List<AiConversation>> getConversations() async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) throw Exception('Non connecté');

      final response = await withJwtRetry(() => _supabase
          .from('ai_conversations')
          .select()
          .eq('user_id', userId)
          .order('updated_at', ascending: false));

      return (response as List)
          .map((json) => AiConversation.fromJson(json))
          .toList();
    } catch (e) {
      debugPrint('Erreur getConversations: $e');
      return [];
    }
  }

  /// Récupérer les messages d'une conversation
  Future<List<AiMessage>> getMessages(int conversationId) async {
    try {
      final response = await withJwtRetry(() => _supabase
          .from('ai_messages')
          .select()
          .eq('conversation_id', conversationId)
          .order('created_at', ascending: true));

      return (response as List)
          .map((json) => AiMessage.fromJson(json))
          .toList();
    } catch (e) {
      debugPrint('Erreur getMessages: $e');
      return [];
    }
  }

  /// Envoyer un message et recevoir la réponse de l'IA.
  /// Si [conversationId] est null, crée une nouvelle conversation.
  Future<Map<String, dynamic>> sendMessage({
    int? conversationId,
    required String message,
  }) async {
    final isNew = conversationId == null;

    // Enforce monthly message limit client-side (also enforced server-side)
    await _enforceMessageLimit();

    try {
      final response = await _supabase.functions.invoke(
        'ai-chat',
        body: {
          'conversation_id': conversationId,
          'message': message,
          'is_new_conversation': isNew,
          'locale': ui.PlatformDispatcher.instance.locale.languageCode,
        },
      );

      final data = response.data;
      if (data is Map<String, dynamic>) {
        if (data.containsKey('error')) {
          _throwFromErrorData(data);
        }
        return data;
      }

      if (data is String) {
        final decoded = jsonDecode(data);
        if (decoded is Map<String, dynamic>) {
          if (decoded.containsKey('error')) {
            _throwFromErrorData(decoded);
          }
          return decoded;
        }
      }

      throw Exception('Réponse inattendue du serveur');
    } on FunctionException catch (e) {
      final details = e.details;
      if (details is Map<String, dynamic>) {
        _throwFromErrorData(details);
      }
      if (details is String) {
        try {
          final decoded = jsonDecode(details);
          if (decoded is Map<String, dynamic>) {
            _throwFromErrorData(decoded);
          }
        } catch (_) {}
      }
      throw Exception('Erreur du serveur');
    }
  }

  /// Parse une réponse d'erreur et lève l'exception appropriée.
  Never _throwFromErrorData(Map<String, dynamic> data) {
    final errorCode = data['error'] as String?;
    final message = data['message'] as String? ?? data['error'] as String? ?? 'Erreur inconnue';
    if (errorCode == 'limit_reached') {
      throw ChatLimitReachedException(message);
    }
    throw Exception(message);
  }

  /// Feedback sur une recommandation de Muse : `already_read`, `dismissed`
  /// ou `added`. Exclut ensuite le livre des futures suggestions.
  /// Best-effort : une erreur ne doit jamais gêner la lecture.
  Future<void> setRecommendationFeedback(int recId, String status) async {
    try {
      await _supabase
          .from('muse_recommendations')
          .update({
            'status': status,
            'updated_at': DateTime.now().toUtc().toIso8601String(),
          })
          .eq('id', recId);
    } catch (e) {
      debugPrint('Erreur setRecommendationFeedback: $e');
    }
  }

  /// Statuts déjà enregistrés pour des recommandations (rec_id → status),
  /// pour griser les cartes déjà traitées quand on rouvre une conversation.
  Future<Map<int, String>> getRecommendationStatuses(Iterable<int> recIds) async {
    final ids = recIds.toList();
    if (ids.isEmpty) return {};
    try {
      final rows = await _supabase
          .from('muse_recommendations')
          .select('id, status')
          .inFilter('id', ids);
      return {
        for (final r in rows as List)
          (r['id'] as num).toInt(): r['status'] as String,
      };
    } catch (e) {
      debugPrint('Erreur getRecommendationStatuses: $e');
      return {};
    }
  }

  /// Supprimer une conversation
  Future<void> deleteConversation(int conversationId) async {
    await _supabase
        .from('ai_conversations')
        .delete()
        .eq('id', conversationId);
  }

  /// Nombre de messages envoyés par l'utilisateur ce mois-ci
  Future<int> getMonthlyMessageCount() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return 0;

    final result = await _supabase.rpc('get_ai_monthly_message_count');
    return (result as int?) ?? 0;
  }

  /// Nombre de messages restants ce mois-ci.
  /// Retourne -1 si l'utilisateur est premium (illimité).
  Future<int> getRemainingMessages() async {
    final premium = await _subscriptionService.isPremium();
    if (premium) return -1;

    final count = await getMonthlyMessageCount();
    return FeatureFlags.maxFreeAiMessages - count;
  }
}
