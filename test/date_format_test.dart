import 'package:flutter_test/flutter_test.dart';
import 'package:tap_news/utils/date_format.dart';

void main() {
  test('null date formats to empty string', () {
    expect(formatArticleDate(null), '');
  });

  test('recent times are relative', () {
    final now = DateTime.now();
    expect(formatArticleDate(now.subtract(const Duration(seconds: 20))),
        'Just now');
    expect(formatArticleDate(now.subtract(const Duration(minutes: 25))),
        '25m ago');
    expect(formatArticleDate(now.subtract(const Duration(hours: 3))),
        '3h ago');
  });

  test('older dates show month and day', () {
    final sameYear = DateTime(DateTime.now().year, 1, 5);
    expect(formatArticleDate(sameYear), 'Jan 5');

    final otherYear = DateTime(2024, 11, 27);
    expect(formatArticleDate(otherYear), 'Nov 27, 2024');
  });
}
