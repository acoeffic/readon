import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:lexday/models/reading_sheet.dart';
import 'package:lexday/services/book_recap_reminder_service.dart';

void main() {
  test('rappels à 7 et 30 jours, à 19 h, y compris au changement d\'année', () {
    expect(
      BookRecapReminderService.reminderDates(DateTime(2026, 12, 24, 23, 50)),
      [DateTime(2026, 12, 31, 19), DateTime(2027, 1, 23, 19)],
    );
  });

  test('seul un payload de fiche est reconnu, pas celui du Wrapped', () {
    expect(BookRecapReminderService.bookIdFromPayload('book_recap:42'), 42);
    expect(BookRecapReminderService.bookIdFromPayload('12:2026'), isNull);
    expect(BookRecapReminderService.bookIdFromPayload('book_recap:x'), isNull);
  });

  test('la fiche garde les réponses du lecteur', () {
    final sheet = ReadingSheet.fromJson({
      'summary': 'S',
      'takeaways': ['T'],
      'reader_answers': [
        {'question': 'Q', 'answer': 'R'},
      ],
    });
    expect(sheet.readerAnswers.single.toJson(), {'question': 'Q', 'answer': 'R'});
    expect(ReadingSheet.fromJson({}).readerAnswers, isEmpty);
  });

  test('les textes de la fiche existent dans les six langues', () {
    Set<String> keys(String lang) =>
        (jsonDecode(File('lib/l10n/app_$lang.arb').readAsStringSync()) as Map)
            .keys
            .cast<String>()
            .where((k) => k.startsWith('recap'))
            .toSet();
    final fr = keys('fr');
    expect(fr, isNotEmpty);
    for (final lang in ['en', 'es', 'de', 'it', 'pt']) {
      expect(keys(lang), fr, reason: lang);
    }
  });
}
