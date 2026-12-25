// lib/models/reading_session.dart

class ReadingSession {
  final String id;
  final String userId;
  final String bookId;
  
  final int startPage;
  final int? endPage;
  
  final DateTime startTime;
  final DateTime? endTime;
  
  final String? startImagePath;
  final String? endImagePath;

  final bool isHidden;

  /// Who the user is reading for/to (e.g. "daughter", "son", "friend", "grandmother")
  final String? readingFor;

  /// Session saisie manuellement a posteriori ("Ajouter une lecture passée"),
  /// par opposition à une session trackée en temps réel (chrono/Watch).
  final bool isManual;

  /// Origine de la session. `null` = trackée dans l'app ou saisie
  /// manuellement ; `'kindle'` = créée automatiquement par le sync Kindle
  /// depuis le delta de progression (durée ESTIMÉE au rythme personnel).
  final String? source;

  static const String sourceKindle = 'kindle';
  bool get isFromKindle => source == sourceKindle;

  /// Flags posés côté serveur (trigger `flag_too_long_session` + RPC de
  /// détection de vitesse, migrations 20260514 / 20260216) : la session est
  /// exclue des stats de badges/flow, silencieusement jusqu'ici. `isTooLong`
  /// force aussi `isTooFast=true` côté serveur (même filtre SQL réutilisé
  /// partout) — on garde donc `isTooLong` prioritaire pour choisir le bon
  /// message côté UI plutôt que de toujours afficher « rythme trop rapide ».
  final bool isTooLong;
  final bool isTooFast;

  /// Vrai si la session est exclue des stats de badges/flow pour une raison
  /// quelconque — à utiliser côté UI pour savoir s'il faut prévenir
  /// l'utilisateur.
  bool get isExcludedFromStats => isTooLong || isTooFast;

  // Computed fields
  int get pagesRead => endPage != null ? endPage! - startPage : 0;

  /// Session manuelle antidatée (saisie un autre jour que sa date de fin) —
  /// compte pour les stats/feed/défis mais est exclue du calcul de la flamme,
  /// pour ne pas permettre de réparer un streak a posteriori.
  bool get isBackdated {
    // Une session Kindle est datée par Amazon, pas par l'utilisateur : jamais
    // « antidatée » au sens de la règle de flamme.
    if (!isManual || endTime == null || isFromKindle) return false;
    final e = endTime!; // déjà en heure locale (fromJson)
    return e.year != createdAt.year ||
        e.month != createdAt.month ||
        e.day != createdAt.day;
  }
  
  int get durationMinutes {
    if (endTime == null) return 0;
    return endTime!.difference(startTime).inMinutes;
  }
  
  bool get isActive => endPage == null;
  
  final DateTime createdAt;
  final DateTime updatedAt;

  ReadingSession({
    required this.id,
    required this.userId,
    required this.bookId,
    required this.startPage,
    this.endPage,
    required this.startTime,
    this.endTime,
    this.startImagePath,
    this.endImagePath,
    this.isHidden = false,
    this.readingFor,
    this.isManual = false,
    this.source,
    this.isTooLong = false,
    this.isTooFast = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ReadingSession.fromJson(Map<String, dynamic> json) {
    return ReadingSession(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      bookId: json['book_id'] as String,
      startPage: json['start_page'] as int,
      endPage: json['end_page'] as int?,
      startTime: DateTime.parse(json['start_time'] as String).toLocal(),
      endTime: json['end_time'] != null
          ? DateTime.parse(json['end_time'] as String).toLocal()
          : null,
      startImagePath: json['start_image_path'] as String?,
      endImagePath: json['end_image_path'] as String?,
      isHidden: json['is_hidden'] as bool? ?? false,
      readingFor: json['reading_for'] as String?,
      isManual: json['is_manual'] as bool? ?? false,
      source: json['source'] as String?,
      isTooLong: json['is_too_long'] as bool? ?? false,
      isTooFast: json['is_too_fast'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String).toLocal(),
      updatedAt: DateTime.parse(json['updated_at'] as String).toLocal(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'book_id': bookId,
      'start_page': startPage,
      'end_page': endPage,
      'start_time': startTime.toUtc().toIso8601String(),
      'end_time': endTime?.toUtc().toIso8601String(),
      'start_image_path': startImagePath,
      'end_image_path': endImagePath,
      'is_hidden': isHidden,
      if (readingFor != null) 'reading_for': readingFor,
      'is_manual': isManual,
      if (source != null) 'source': source,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  ReadingSession copyWith({
    String? id,
    String? userId,
    String? bookId,
    int? startPage,
    int? endPage,
    DateTime? startTime,
    DateTime? endTime,
    String? startImagePath,
    String? endImagePath,
    bool? isHidden,
    String? readingFor,
    bool? isManual,
    String? source,
    bool? isTooLong,
    bool? isTooFast,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ReadingSession(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      bookId: bookId ?? this.bookId,
      startPage: startPage ?? this.startPage,
      endPage: endPage ?? this.endPage,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      startImagePath: startImagePath ?? this.startImagePath,
      endImagePath: endImagePath ?? this.endImagePath,
      isHidden: isHidden ?? this.isHidden,
      readingFor: readingFor ?? this.readingFor,
      isManual: isManual ?? this.isManual,
      source: source ?? this.source,
      isTooLong: isTooLong ?? this.isTooLong,
      isTooFast: isTooFast ?? this.isTooFast,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

// Model for book reading statistics
class BookReadingStats {
  final int totalPagesRead;
  final int totalMinutesRead;
  final int? currentPage;
  final int sessionsCount;
  final double avgPagesPerSession;
  final double avgMinutesPerPage;

  /// Fin de la dernière session terminée. `null` : aucune session connue.
  final DateTime? lastReadAt;

  BookReadingStats({
    required this.totalPagesRead,
    required this.totalMinutesRead,
    this.currentPage,
    required this.sessionsCount,
    required this.avgPagesPerSession,
    required this.avgMinutesPerPage,
    this.lastReadAt,
  });

  double get avgPagesPerMinute {
    if (totalMinutesRead == 0) return 0;
    return totalPagesRead / totalMinutesRead;
  }

  String get readingPaceDescription {
    if (avgMinutesPerPage < 1) return 'Rapide';
    if (avgMinutesPerPage < 2) return 'Moyen';
    return 'Posé';
  }
}
