import 'package:flutter_test/flutter_test.dart';
import 'package:quando/app/providers.dart';
import 'package:quando/features/events/domain/event.dart';

void main() {
  test('a period with a Saturday is Shabbat, one without is a festival', () {
    // Fri 6 Nov 2026 evening to Sat night: Shabbat.
    final shabbat = HolyPeriod(
      start: DateTime.utc(2026, 11, 6, 15),
      end: DateTime.utc(2026, 11, 7, 18),
      names: const ['Shabbat'],
    );
    // Tue to Wed: festival only.
    final festival = HolyPeriod(
      start: DateTime.utc(2026, 11, 10, 15),
      end: DateTime.utc(2026, 11, 11, 18),
      names: const ['Festival'],
    );
    expect(periodHasShabbat(shabbat, 'UTC'), isTrue);
    expect(periodHasShabbat(festival, 'UTC'), isFalse);
  });
}
