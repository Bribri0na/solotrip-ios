import 'package:flutter_test/flutter_test.dart';
import 'package:solomate_app/logic/format.dart';

void main() {
  test('same month shows the month once', () {
    expect(formatDateRange(DateTime(2026, 11, 12), DateTime(2026, 11, 20)), 'Nov 12 – 20');
  });

  test('different months show both months', () {
    expect(formatDateRange(DateTime(2026, 11, 28), DateTime(2026, 12, 3)), 'Nov 28 – Dec 3');
  });
}