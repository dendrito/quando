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

  test('Shabbat in Chanukah is spotted by its Saturday', () {
    // Chanukah 2026 starts the evening of Fri 4 Dec: Sat 5 Dec is day 1.
    final chanukah = HolyPeriod(
      start: DateTime.utc(2026, 12, 4, 14),
      end: DateTime.utc(2026, 12, 5, 17),
      names: const ['Shabbat'],
    );
    final plain = HolyPeriod(
      start: DateTime.utc(2026, 11, 6, 15),
      end: DateTime.utc(2026, 11, 7, 18),
      names: const ['Shabbat'],
    );
    expect(periodIsShabbatChanukah(chanukah, 'UTC'), isTrue);
    expect(periodIsShabbatChanukah(plain, 'UTC'), isFalse);
  });
}
