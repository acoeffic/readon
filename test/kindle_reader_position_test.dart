import 'package:flutter_test/flutter_test.dart';
import 'package:lexday/services/kindle_http_sync.dart';
import 'package:lexday/services/kindle_webview_service.dart';

String _html({int? pos, required int srl, required int end}) =>
    '<script>var x = "{'
    '${pos == null ? '' : r'\x22mostRecentPositionRead\x22:' '$pos,'}'
    r'\x22srl\x22:' '$srl,' r'\x22endReadingPosition\x22:' '$end}";</script>';

void main() {
  test('pourcentage et longueur du livre', () {
    final p = KindleHttpSync.parseReaderPosition(
        _html(pos: 578291, srl: 881, end: 580824));
    expect(p?.percent, 100);
    expect(p?.span, 579943);
  });

  test('livre jamais ouvert : null', () {
    final html = _html(srl: 143, end: 540883);
    expect(KindleHttpSync.parseReaderPosition(html), isNull);
    expect(KindleHttpSync.parseReaderPercent(html), isNull);
  });

  test('pages estimées proches de celles du lecteur Kindle', () {
    final book = KindleBookProgress(title: 'T')
        .copyWith(percentComplete: 78, positionSpan: 737970);
    expect(book.estimatedPageCount, closeTo(507, 30));
    expect(book.copyWith(percentComplete: 80).positionSpan, 737970);
  });

  test('longueur inconnue ou nulle : pas d\'estimation', () {
    final book = KindleBookProgress(title: 'T');
    expect(book.estimatedPageCount, isNull);
    expect(book.copyWith(positionSpan: 0).estimatedPageCount, isNull);
  });
}
