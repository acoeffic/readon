import 'book.dart';

/// Un tome dans une série : le livre, son numéro et le statut de lecture de
/// l'utilisateur (`null` = pas dans sa bibliothèque).
class SeriesEntry {
  final int rowId;
  final Book book;

  /// Numéro de tome. Décimal pour les hors-séries (« 2.5 »).
  final double volume;
  final String? status;

  const SeriesEntry({
    required this.rowId,
    required this.book,
    required this.volume,
    this.status,
  });

  bool get isFinished => status == 'finished';
  bool get isAbandoned => status == 'abandoned';
  bool get isReading => status == 'reading';

  /// Tome encore à lire (ni terminé ni abandonné).
  bool get isPending => !isFinished && !isAbandoned;

  SeriesEntry copyWith({double? volume, String? status}) => SeriesEntry(
        rowId: rowId,
        book: book,
        volume: volume ?? this.volume,
        status: status ?? this.status,
      );
}

/// Série personnelle d'un lecteur : un nom, un auteur, des tomes ordonnés.
class BookSeries {
  final int id;
  final String userId;
  final String name;
  final String? author;

  /// Nombre total de tomes si le lecteur le connaît.
  final int? totalVolumes;
  final List<SeriesEntry> entries;

  BookSeries({
    required this.id,
    required this.userId,
    required this.name,
    this.author,
    this.totalVolumes,
    List<SeriesEntry> entries = const [],
  }) : entries = _sorted(entries);

  static List<SeriesEntry> _sorted(List<SeriesEntry> e) {
    final list = [...e];
    list.sort((a, b) => a.volume.compareTo(b.volume));
    return list;
  }

  factory BookSeries.fromJson(Map<String, dynamic> json,
      {List<SeriesEntry> entries = const []}) {
    return BookSeries(
      id: json['id'] as int,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      author: json['author'] as String?,
      totalVolumes: json['total_volumes'] as int?,
      entries: entries,
    );
  }

  int get ownedCount => entries.length;
  int get finishedCount => entries.where((e) => e.isFinished).length;

  /// Dénominateur affiché dans « 3/7 » : le total saisi, sinon le plus grand
  /// numéro de tome connu (au moins le nombre de tomes possédés).
  int get displayTotal {
    var maxVol = 0;
    for (final e in entries) {
      final v = e.volume.ceil();
      if (v > maxVol) maxVol = v;
    }
    final t = totalVolumes ?? 0;
    final best = t > maxVol ? t : maxVol;
    return best > ownedCount ? best : ownedCount;
  }

  double get progress {
    final t = displayTotal;
    return t == 0 ? 0 : finishedCount / t;
  }

  bool get isComplete => ownedCount > 0 && finishedCount >= displayTotal;

  /// Numéros entiers de 1 à [displayTotal] absents de la bibliothèque.
  List<int> get missingVolumes {
    final have = <int>{for (final e in entries) e.volume.round()};
    return [
      for (var v = 1; v <= displayTotal; v++)
        if (!have.contains(v)) v,
    ];
  }

  SeriesEntry? entryForBook(int bookId) {
    for (final e in entries) {
      if (e.book.id == bookId) return e;
    }
    return null;
  }

  /// Prochain tome à lire après [volume] : le premier tome encore à lire
  /// strictement au-dessus (ou `null`).
  SeriesEntry? nextAfter(double volume) {
    for (final e in entries) {
      if (e.volume > volume && e.isPending) return e;
    }
    return null;
  }

  /// Prochain tome de la série tel que l'affiche la bibliothèque : le tome en
  /// cours s'il y en a un, sinon le premier tome à lire qui suit le dernier
  /// tome terminé (à défaut, le premier tome à lire).
  SeriesEntry? get nextToRead {
    for (final e in entries) {
      if (e.isReading) return e;
    }
    double lastFinished = -1;
    for (final e in entries) {
      if (e.isFinished && e.volume > lastFinished) lastFinished = e.volume;
    }
    return nextAfter(lastFinished);
  }

  /// Plus petit numéro de tome entier manquant après [volume] (pour dire
  /// « le tome 4 n'est pas dans ta bibliothèque »), ou `null`.
  int? firstMissingAfter(double volume) {
    for (final v in missingVolumes) {
      if (v > volume) return v;
    }
    return null;
  }

  /// Numéro proposé pour un nouveau tome : max + 1.
  double get suggestedNextVolume {
    if (entries.isEmpty) return 1;
    return entries.last.volume.floorToDouble() + 1;
  }
}

/// « 3 » pour 3.0, « 2.5 » pour 2.5.
String formatSeriesVolume(double v) =>
    v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);
