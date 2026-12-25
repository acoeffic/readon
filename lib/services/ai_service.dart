// lib/services/ai_service.dart

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'subscription_service.dart';
import '../models/feature_flags.dart';
import '../models/reading_sheet.dart';
import '../models/story_recall.dart';

/// Exception levée quand l'utilisateur gratuit a atteint sa limite mensuelle de résumés.
class AiSummaryLimitReachedException implements Exception {
  final String message;
  const AiSummaryLimitReachedException(this.message);
  @override
  String toString() => message;
}

/// Exception levée quand une fonctionnalité est réservée aux utilisateurs Premium.
class AiPremiumRequiredException implements Exception {
  final String message;
  const AiPremiumRequiredException(this.message);
  @override
  String toString() => message;
}

class AiService {
  final SupabaseClient _supabase = Supabase.instance.client;
  final SubscriptionService _subscriptionService = SubscriptionService();

  /// Résume une annotation via la Edge Function summarize-passage.
  /// Retourne le résumé généré et le nombre de résumés restants ce mois.
  /// remaining = -1 si premium (illimité).
  Future<({String summary, int remaining})> summarizeAnnotation(
    String annotationId,
  ) async {
    try {
      final response = await _supabase.functions.invoke(
        'summarize-passage',
        body: {'annotation_id': annotationId},
      );

      final data = _parseResponse(response.data);

      if (data.containsKey('error')) {
        _throwFromErrorData(data);
      }

      return (
        summary: data['summary'] as String? ?? '',
        remaining: data['remaining'] as int? ?? -1,
      );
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

  /// Nombre de résumés IA restants ce mois-ci.
  /// Retourne -1 si premium (illimité).
  Future<int> getRemainingAiSummaries() async {
    try {
      final premium = await _subscriptionService.isPremium();
      if (premium) return -1;

      final count = await _supabase.rpc(
        'get_ai_usage_count',
        params: {'p_feature': 'summary'},
      );
      return FeatureFlags.maxFreeAiSummaries - ((count as int?) ?? 0);
    } catch (e) {
      debugPrint('Erreur getRemainingAiSummaries: $e');
      return FeatureFlags.maxFreeAiSummaries;
    }
  }

  Map<String, dynamic> _parseResponse(dynamic data) {
    if (data is Map<String, dynamic>) return data;
    if (data is String) {
      final decoded = jsonDecode(data);
      if (decoded is Map<String, dynamic>) return decoded;
    }
    throw Exception('Réponse inattendue du serveur');
  }

  Never _throwFromErrorData(Map<String, dynamic> data) {
    final errorCode = data['error'] as String?;
    final message =
        data['message'] as String? ?? data['error'] as String? ?? 'Erreur inconnue';
    if (errorCode == 'limit_reached') {
      throw AiSummaryLimitReachedException(message);
    }
    if (errorCode == 'premium_required') {
      throw AiPremiumRequiredException(message);
    }
    throw Exception(message);
  }

  /// Transcrit une annotation vocale via la Edge Function transcribe-audio.
  /// Retourne la transcription et le nombre de transcriptions restantes ce mois.
  /// remaining = -1 si premium (illimité).
  Future<({String transcription, int remaining})> transcribeAudio(
    String annotationId,
  ) async {
    try {
      final response = await _supabase.functions.invoke(
        'transcribe-audio',
        body: {'annotation_id': annotationId},
      );

      final data = _parseResponse(response.data);

      if (data.containsKey('error')) {
        _throwFromErrorData(data);
      }

      return (
        transcription: data['transcription'] as String? ?? '',
        remaining: data['remaining'] as int? ?? -1,
      );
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

  /// Relit une zone de photo via un modèle vision (Edge Function `enhance-ocr`)
  /// quand l'OCR embarqué a mal lu le passage.
  ///
  /// [imageBase64] : PNG de la zone surlignée, encodé en base64.
  /// [hintText] : lecture OCR brute, transmise au modèle comme indice.
  /// Retourne le texte relu et le nombre d'appels restants ce mois
  /// (-1 si premium).
  Future<({String text, int remaining})> enhanceOcr({
    required String imageBase64,
    String? hintText,
  }) async {
    try {
      final response = await _supabase.functions.invoke(
        'enhance-ocr',
        body: {
          'image_base64': imageBase64,
          if (hintText != null && hintText.trim().isNotEmpty)
            'hint_text': hintText.trim(),
        },
      );

      final data = _parseResponse(response.data);

      if (data.containsKey('error')) {
        _throwFromErrorData(data);
      }

      return (
        text: data['text'] as String? ?? '',
        remaining: data['remaining'] as int? ?? -1,
      );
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

  /// Génère une fiche de lecture IA pour un livre à partir de toutes ses annotations.
  /// Feature 100% premium.
  /// Si [force] est true, regénère même si une fiche existe déjà.
  Future<ReadingSheet> generateReadingSheet(
    int bookId, {
    bool force = false,
  }) async {
    try {
      final response = await _supabase.functions.invoke(
        'generate-reading-sheet',
        body: {'book_id': bookId.toString(), 'force': force},
      );

      final data = _parseResponse(response.data);

      if (data.containsKey('error')) {
        _throwFromErrorData(data);
      }

      return ReadingSheet.fromJson(
        data['reading_sheet'] as Map<String, dynamic>,
      );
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

  /// Fiche de fin de livre à partir des réponses du lecteur (Edge Function
  /// `book-recap`). Premium, première fiche offerte : le serveur tranche et
  /// lève [AiPremiumRequiredException] au-delà.
  Future<ReadingSheet> generateBookRecap(
    int bookId,
    List<ReaderAnswer> answers,
  ) async {
    final data = await _invokeBookRecap({
      'book_id': bookId,
      'answers': [for (final a in answers) a.toJson()],
    });
    return ReadingSheet.fromJson(
      data['reading_sheet'] as Map<String, dynamic>,
      generatedAt: DateTime.now(),
    );
  }

  /// Transcrit une réponse dictée. L'audio n'est pas conservé.
  Future<String> transcribeRecapAnswer(List<int> audio) async {
    final data = await _invokeBookRecap({
      'action': 'transcribe',
      'audio_base64': base64Encode(audio),
    });
    return data['text'] as String? ?? '';
  }

  /// `true` si le compte a déjà utilisé sa fiche de fin de livre offerte.
  Future<bool> hasUsedFreeBookRecap() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return false;
    final rows = await _supabase
        .from('ai_usage')
        .select('id')
        .eq('user_id', userId)
        .eq('feature', 'book_recap')
        .limit(1);
    return rows.isNotEmpty;
  }

  Future<Map<String, dynamic>> _invokeBookRecap(Map<String, dynamic> body) =>
      _invoke('book-recap', body, const Duration(seconds: 60));

  /// « Où j'en étais ? » (Edge Function `story-recall`). Le serveur filtre la
  /// suite de l'histoire et tient les comptes : il lève
  /// [AiPremiumRequiredException] une fois les rappels offerts utilisés.
  /// [totalPages] ne sert que si le livre n'a pas de nombre de pages en base.
  /// Le premier rappel d'un livre demande une recherche web (jusqu'à une minute).
  Future<StoryRecall> recallStory(
    int bookId, {
    required int page,
    required String lang,
    int? totalPages,
  }) async {
    final data = await _invoke(
      'story-recall',
      {
        'book_id': bookId,
        'page': page,
        'lang': lang,
        if (totalPages != null) 'total_pages': totalPages,
      },
      const Duration(seconds: 130),
    );
    return StoryRecall.fromJson(data);
  }

  /// Nombre de rappels déjà obtenus par le compte, tous livres confondus.
  Future<int> countStoryRecalls() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return 0;
    final rows = await _supabase
        .from('story_recalls')
        .select('page')
        .eq('user_id', userId)
        .limit(FeatureFlags.maxFreeStoryRecalls);
    return rows.length;
  }

  Future<Map<String, dynamic>> _invoke(
    String function,
    Map<String, dynamic> body,
    Duration timeout,
  ) async {
    try {
      final response = await _supabase.functions
          .invoke(function, body: body)
          .timeout(timeout);
      final data = _parseResponse(response.data);
      if (data.containsKey('error')) _throwFromErrorData(data);
      return data;
    } on FunctionException catch (e) {
      final details = e.details;
      if (details is Map<String, dynamic>) _throwFromErrorData(details);
      throw Exception('$function: ${e.status}');
    }
  }

  /// Récupère la fiche de lecture en cache (stockée dans user_books).
  /// Retourne null si aucune fiche n'a été générée.
  Future<ReadingSheet?> getCachedReadingSheet(int bookId) async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return null;

      final data = await _supabase
          .from('user_books')
          .select('reading_sheet, reading_sheet_generated_at')
          .eq('user_id', userId)
          .eq('book_id', bookId)
          .maybeSingle();

      if (data == null || data['reading_sheet'] == null) return null;

      DateTime? generatedAt;
      if (data['reading_sheet_generated_at'] != null) {
        generatedAt = DateTime.parse(data['reading_sheet_generated_at'] as String).toLocal();
      }

      return ReadingSheet.fromJson(
        data['reading_sheet'] as Map<String, dynamic>,
        generatedAt: generatedAt,
      );
    } catch (e) {
      debugPrint('Erreur getCachedReadingSheet: $e');
      return null;
    }
  }
}
