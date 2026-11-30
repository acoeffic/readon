import 'package:flutter_test/flutter_test.dart';
import 'package:lexday/services/kobo_http_sync.dart';

// Structure d'après kobodl / calibre-web. À remplacer par une vraie réponse
// anonymisée (tool/kobo_sync_sample.json) une fois `node tool/kobo_dump.js` lancé.
final _entries = [
  {
    'NewEntitlement': {
      'BookEntitlement': {'Id': 'ent-1'},
      'BookMetadata': {
        'Title': 'Le Petit Prince',
        'ContributorRoles': [
          {'Name': 'Antoine de Saint-Exupéry'}
        ],
        'Isbn': '9782070612758',
        'CoverImageId': 'abc',
      },
    }
  },
  {
    'ChangedReadingState': {
      'ReadingState': {
        'EntitlementId': 'ent-1',
        'CurrentBookmark': {
          'ProgressPercent': 42,
          'LastModified': '2026-11-28T20:15:00Z'
        },
        'Statistics': {'SpentReadingMinutes': 95},
        'StatusInfo': {'Status': 'Reading'},
      }
    }
  },
  {'NewTag': {}},
];

void main() {
  test('fusionne entitlement + reading state', () {
    final acc = <String, KoboBookProgress>{};
    mergeSyncEntries(_entries, acc);
    expect(acc.length, 1);
    final b = acc['ent-1']!;
    expect(b.title, 'Le Petit Prince');
    expect(b.author, 'Antoine de Saint-Exupéry');
    expect(b.isbn, '9782070612758');
    expect(b.percent, 42);
    expect(b.spentMinutes, 95);
    expect(b.status, 'Reading');
    expect(b.lastModified, isNotNull);
    expect(b.isFinished, isFalse);
    expect(b.coverUrl, contains('/abc/'));
  });

  test('parseActivationHtml', () {
    const html = '<img src="qr?x=y%26code%3D123456"/>'
        '<div data-poll-endpoint="/ActivateOnWeb/Check?id=1&amp;b=2"></div>';
    final a = parseActivationHtml(html)!;
    expect(a.code, '123456');
    expect(a.pollUrl, 'https://auth.kobobooks.com/ActivateOnWeb/Check?id=1&b=2');
    expect(parseActivationHtml('<html/>'), isNull);
  });

  test('parsePollUserKey', () {
    expect(
        parsePollUserKey({
          'Status': 'Complete',
          'RedirectUrl': 'https://x/?userId=u&userKey=K1'
        }),
        'K1');
    expect(parsePollUserKey({'Status': 'Pending'}), isNull);
  });
}
