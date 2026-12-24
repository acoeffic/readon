class ReadingSheetTheme {
  final String title;
  final String description;

  const ReadingSheetTheme({required this.title, required this.description});

  factory ReadingSheetTheme.fromJson(Map<String, dynamic> json) {
    return ReadingSheetTheme(
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }
}

class ReadingSheetQuote {
  final String text;
  final int? page;
  final String comment;

  const ReadingSheetQuote({
    required this.text,
    this.page,
    required this.comment,
  });

  factory ReadingSheetQuote.fromJson(Map<String, dynamic> json) {
    return ReadingSheetQuote(
      text: json['text'] as String? ?? '',
      page: json['page'] as int?,
      comment: json['comment'] as String? ?? '',
    );
  }
}

/// Réponse du lecteur à une question de fin de livre.
class ReaderAnswer {
  final String question;
  final String answer;

  const ReaderAnswer({required this.question, required this.answer});

  factory ReaderAnswer.fromJson(Map<String, dynamic> json) => ReaderAnswer(
        question: json['question'] as String? ?? '',
        answer: json['answer'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {'question': question, 'answer': answer};
}

class ReadingSheet {
  final String summary;
  final List<String> takeaways;
  final List<String> readerQuestions;
  final List<ReadingSheetTheme> themes;
  final List<ReadingSheetQuote> quotes;
  final String progression;
  final String synthesis;
  final int annotationCount;
  final DateTime? generatedAt;

  /// Réponses de fin de livre dont la fiche est tirée. Vide pour une fiche
  /// générée à partir des seules annotations.
  final List<ReaderAnswer> readerAnswers;

  const ReadingSheet({
    this.summary = '',
    this.takeaways = const [],
    this.readerQuestions = const [],
    required this.themes,
    required this.quotes,
    required this.progression,
    required this.synthesis,
    required this.annotationCount,
    this.generatedAt,
    this.readerAnswers = const [],
  });

  factory ReadingSheet.fromJson(Map<String, dynamic> json, {DateTime? generatedAt}) {
    List<String> strings(dynamic v) => (v as List<dynamic>?)
            ?.whereType<String>()
            .where((e) => e.trim().isNotEmpty)
            .toList() ??
        [];
    return ReadingSheet(
      summary: json['summary'] as String? ?? '',
      takeaways: strings(json['takeaways']),
      readerQuestions: strings(json['reader_questions']),
      themes: (json['themes'] as List<dynamic>?)
              ?.map((e) => ReadingSheetTheme.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      quotes: (json['quotes'] as List<dynamic>?)
              ?.map((e) => ReadingSheetQuote.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      progression: json['progression'] as String? ?? '',
      synthesis: json['synthesis'] as String? ?? '',
      annotationCount: json['annotation_count'] as int? ?? 0,
      generatedAt: generatedAt,
      readerAnswers: (json['reader_answers'] as List<dynamic>?)
              ?.map((e) => ReaderAnswer.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );
  }
}
