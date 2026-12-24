/// Réponse de « Où j'en étais ? » (Edge Function `story-recall`).
enum StoryRecallStatus { ready, unknown, tooEarly }

class StoryCharacter {
  final String name;
  final String who;
  final List<String> facts;

  const StoryCharacter({
    required this.name,
    required this.who,
    this.facts = const [],
  });
}

class StoryRecall {
  final StoryRecallStatus status;

  /// Événements déjà lus, dans l'ordre du livre.
  final List<String> events;
  final List<StoryCharacter> characters;

  const StoryRecall({
    required this.status,
    this.events = const [],
    this.characters = const [],
  });

  factory StoryRecall.fromJson(Map<String, dynamic> json) => StoryRecall(
        status: switch (json['status']) {
          'ready' => StoryRecallStatus.ready,
          'unknown' => StoryRecallStatus.unknown,
          'too_early' => StoryRecallStatus.tooEarly,
          final other => throw FormatException('story-recall: statut $other'),
        },
        events: _strings(json['events']),
        characters: [
          for (final c in json['characters'] as List? ?? const [])
            StoryCharacter(
              name: c['name'] as String,
              who: c['who'] as String,
              facts: _strings(c['facts']),
            ),
        ],
      );

  /// Personnages dont le nom contient [query], sans tenir compte des accents
  /// ni des majuscules.
  List<StoryCharacter> search(String query) {
    final q = _fold(query);
    return [
      for (final c in characters)
        if (_fold(c.name).contains(q)) c,
    ];
  }

  static List<String> _strings(Object? raw) =>
      (raw as List? ?? const []).cast<String>();

  static const _accents = {
    'àáâãäå': 'a', 'ç': 'c', 'èéêë': 'e', 'ìíîï': 'i', //
    'ñ': 'n', 'òóôõö': 'o', 'ùúûü': 'u', 'ýÿ': 'y',
  };

  static String _fold(String s) {
    var out = s.trim().toLowerCase();
    _accents.forEach((from, to) {
      out = out.replaceAll(RegExp('[$from]'), to);
    });
    return out;
  }
}
