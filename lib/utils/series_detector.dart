/// Résultat de la détection : nom de série (peut être `null` quand le titre ne
/// contient que « Tome 3 ») et numéro de tome.
class SeriesGuess {
  final String? name;
  final double volume;
  const SeriesGuess({this.name, required this.volume});
}

/// Devine série + tome depuis le titre d'un livre. Volontairement prudent :
/// il ne reconnaît que les formes explicites (mot-clé + numéro). Le lecteur
/// confirme toujours avant l'enregistrement.
///
/// Formes reconnues (insensible à la casse) :
///  - « Harry Potter, Tome 1 : À l'école des sorciers »
///  - « Dune - Book 2 », « Dune #2 », « Dune, vol. 2 »
///  - « Le Nom du vent (Chronique du Tueur de Roi, Tome 1) »
///  - « Livre 3 : Titre » → numéro seul, nom `null`
class SeriesDetector {
  SeriesDetector._();

  static const _kw =
      r'(?:tome|tomo|band|vol(?:ume|umen)?\.?|livre|livro|libro|book|bd|t|n°|no\.?|#)';
  static const _num = r'(\d{1,3}(?:[.,]\d)?|[ivx]{1,5})';

  // « (Nom de série, Tome 3) » — le nom est dans les parenthèses.
  static final RegExp _paren = RegExp(
    '\\(([^()]*?)[,;:\\s\\-–]*(?:^|\\s|\\b)$_kw\\s*\\.?\\s*$_num\\s*\\)',
    caseSensitive: false,
    unicode: true,
  );

  // « Nom, Tome 3 » — mot-clé précédé d'un début de titre ou d'un séparateur.
  static final RegExp _bare = RegExp(
    '(?:^|[\\s,;:(\\-–—])$_kw\\s*\\.?\\s*$_num(?![\\p{L}\\p{N}])',
    caseSensitive: false,
    unicode: true,
  );

  static SeriesGuess? detect(String title) {
    final t = title.trim();
    if (t.isEmpty) return null;

    final p = _paren.firstMatch(t);
    if (p != null) {
      final v = _parseNumber(p.group(2)!);
      if (v != null) {
        final name = _cleanName(p.group(1)!);
        if (name.isNotEmpty) return SeriesGuess(name: name, volume: v);
      }
    }

    final m = _bare.firstMatch(t);
    if (m == null) return null;
    final raw = m.group(1)!;
    final v = _parseNumber(raw);
    if (v == null) return null;
    // Chiffre romain : « Book I Love You » n'est pas le tome 1. On ne
    // l'accepte qu'en fin de titre ou avant un séparateur (« Tome II : … »).
    if (RegExp(r'^[ivx]+$', caseSensitive: false).hasMatch(raw)) {
      final rest = t.substring(m.end).trimLeft();
      if (rest.isNotEmpty && !RegExp(r'^[:,;\-–—.)]').hasMatch(rest)) {
        return null;
      }
    }
    final prefix = _cleanName(t.substring(0, m.start));
    return SeriesGuess(name: prefix.isEmpty ? null : prefix, volume: v);
  }

  static double? _parseNumber(String raw) {
    final s = raw.trim().toLowerCase().replaceAll(',', '.');
    final d = double.tryParse(s);
    if (d != null) return d;
    const values = {'i': 1, 'v': 5, 'x': 10};
    if (!RegExp(r'^[ivx]+$').hasMatch(s)) return null;
    var total = 0;
    for (var i = 0; i < s.length; i++) {
      final cur = values[s[i]]!;
      final next = i + 1 < s.length ? values[s[i + 1]]! : 0;
      total += cur < next ? -cur : cur;
    }
    return total > 0 && total <= 39 ? total.toDouble() : null;
  }

  static String _cleanName(String s) {
    return s
        .replaceAll(RegExp(r'^[\s,;:\-–—(]+|[\s,;:\-–—(]+$'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  /// Forme normalisée pour comparer des noms de série (casse, accents,
  /// ponctuation, article initial).
  static String normalize(String s) {
    const from = 'àáâãäåçèéêëìíîïñòóôõöùúûüýÿœæ';
    const to = 'aaaaaaceeeeiiiinooooouuuuyyoa';
    final b = StringBuffer();
    for (final ch in s.toLowerCase().split('')) {
      final i = from.indexOf(ch);
      b.write(i >= 0 ? to[i] : ch);
    }
    var out = b
        .toString()
        .replaceAll(RegExp(r"[^a-z0-9]+"), ' ')
        .trim();
    out = out.replaceFirst(RegExp(r'^(le|la|les|l|the|a|an|un|une|el|il|der|die|das) '), '');
    return out;
  }
}
