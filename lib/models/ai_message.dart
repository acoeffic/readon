class AiMessage {
  final int id;
  final int conversationId;
  final String role;
  final String content;
  final DateTime createdAt;

  /// Données structurées d'une réponse de Muse (livres vérifiés) :
  /// `{v, intro, outro, books: [MuseBookRec…]}`. Null pour les anciens messages.
  final Map<String, dynamic>? metadata;

  AiMessage({
    required this.id,
    required this.conversationId,
    required this.role,
    required this.content,
    required this.createdAt,
    this.metadata,
  });

  factory AiMessage.fromJson(Map<String, dynamic> json) {
    return AiMessage(
      id: json['id'] as int,
      conversationId: json['conversation_id'] as int,
      role: json['role'] as String,
      content: json['content'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      metadata: json['metadata'] is Map
          ? Map<String, dynamic>.from(json['metadata'] as Map)
          : null,
    );
  }

  /// Livres recommandés (cartes) ; vide pour un message sans données structurées.
  List<MuseBookRec> get recommendations {
    final raw = metadata?['books'];
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((m) => MuseBookRec.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  /// Texte à afficher dans la bulle : l'accroche seule quand des cartes
  /// suivent, sinon le contenu complet.
  String get bubbleText {
    if (recommendations.isEmpty) return content;
    final intro = (metadata?['intro'] as String?)?.trim() ?? '';
    final outro = (metadata?['outro'] as String?)?.trim() ?? '';
    return [intro, outro].where((t) => t.isNotEmpty).join('\n\n');
  }

  bool get isUser => role == 'user';
  bool get isAssistant => role == 'assistant';
}

/// Un livre recommandé par Muse (vérifié côté serveur).
class MuseBookRec {
  final int? recId;
  final String title;
  final String author;
  final String reason;
  final String? googleId;
  final String? coverUrl;
  final int? pageCount;

  const MuseBookRec({
    this.recId,
    required this.title,
    required this.author,
    required this.reason,
    this.googleId,
    this.coverUrl,
    this.pageCount,
  });

  factory MuseBookRec.fromJson(Map<String, dynamic> json) => MuseBookRec(
        recId: (json['rec_id'] as num?)?.toInt(),
        title: (json['title'] as String? ?? '').trim(),
        author: (json['author'] as String? ?? '').trim(),
        reason: (json['reason'] as String? ?? '').trim(),
        googleId: json['google_id'] as String?,
        coverUrl: json['cover_url'] as String?,
        pageCount: (json['page_count'] as num?)?.toInt(),
      );
}
