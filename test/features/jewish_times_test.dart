import 'package:flutter_test/flutter_test.dart';
import 'package:quando/features/events/domain/event.dart';
import 'package:quando/features/shabbat/domain/jewish_times.dart';
import 'package:quando/features/shabbat/domain/place.dart';

void main() {
  purimAndFastTests();
  group('Ordinary Shabbat', () {
    final times = JewishTimes(place: Places.jerusalem);
    final events = times.events(DateTime.utc(2026, 11, 5), DateTime.utc(2026, 11, 9));

    test('Jerusalem lights 40 minutes before sunset on Friday', () {
      final start = events.singleWhere((e) => e.kind == EventKind.holyDayStart);
      // Sunset in Jerusalem on 6 Nov 2026 is about 16:45 local (14:45 UTC).
      expect(start.at, DateTime.utc(2026, 11, 6, 14, 5, 34));
      expect(start.title, 'Candle lighting · Shabbat');
    });

    test('havdalah is Saturday night, after sunset', () {
      final end = events.singleWhere((e) => e.kind == EventKind.holyDayEnd);
      expect(end.at.weekday, DateTime.saturday);
      expect(end.at.isAfter(DateTime.utc(2026, 11, 7, 14, 45)), isTrue);
      expect(end.title, 'Havdalah · end of Shabbat');
    });

    test('one period of about 25 hours', () {
      final periods = times.periods(DateTime.utc(2026, 11, 5), DateTime.utc(2026, 11, 9));
      expect(periods, hasLength(1));
      expect(periods.single.length.inHours, inInclusiveRange(24, 26));
    });

    test('Rabbeinu Tam ends later than the Geonim', () {
      final rt = JewishTimes(place: Places.jerusalem, havdalah: HavdalahOpinion.rabbeinuTam)
          .events(DateTime.utc(2026, 11, 5), DateTime.utc(2026, 11, 9))
          .singleWhere((e) => e.kind == EventKind.holyDayEnd);
      final geonim = events.singleWhere((e) => e.kind == EventKind.holyDayEnd);
      expect(rt.at.isAfter(geonim.at), isTrue);
    });
  });

  group('Rosh Hashanah 5787 runs into Shabbat (11–13 Sept 2026)', () {
    final from = DateTime.utc(2026, 9, 10);
    final to = DateTime.utc(2026, 9, 15);

    test('one unbroken period, Friday to Sunday night, in New York', () {
      final periods = JewishTimes(place: Places.newYork).periods(from, to);
      expect(periods, hasLength(1));
      final p = periods.single;
      expect(p.names, ['Shabbat · Rosh Hashanah', 'Rosh Hashanah']);
      expect(p.length.inHours, inInclusiveRange(48, 50));
    });

    test('second night candles are after nightfall on Saturday, no havdalah in between', () {
      final events = JewishTimes(place: Places.newYork).events(from, to);
      // The Fast of Gedaliah follows on Monday 14 Sept; it is not part of Shabbat or the festival.
      final kinds = events
          .map((e) => e.kind)
          .where((k) => k != EventKind.fastStart && k != EventKind.fastEnd)
          .toList();
      expect(kinds, [EventKind.holyDayStart, EventKind.secondNightCandles, EventKind.holyDayEnd]);
      expect(events[1].title, 'Candle lighting · Rosh Hashanah');
    });

    test('Rosh Hashanah is two days in Israel too', () {
      final p = JewishTimes(place: Places.jerusalem).periods(from, to).single;
      expect(p.names, hasLength(2));
    });
  });

  group('Sukkot 5787 starts on Shabbat (25 Sept 2026)', () {
    final from = DateTime.utc(2026, 9, 24);
    final to = DateTime.utc(2026, 9, 29);

    test('one day in Israel', () {
      final p = JewishTimes(place: Places.telAviv).periods(from, to).single;
      expect(p.names, ['Shabbat · Sukkot']);
      expect(p.length.inHours, inInclusiveRange(24, 26));
    });

    test('two days outside Israel', () {
      final p = JewishTimes(place: Places.london).periods(from, to).single;
      expect(p.names, ['Shabbat · Sukkot', 'Sukkot']);
      expect(p.length.inHours, inInclusiveRange(48, 50));
    });
  });

  test('Yom Kippur 5787 starts Sunday evening, 20 Sept 2026', () {
    final events = JewishTimes(place: Places.jerusalem)
        .events(DateTime.utc(2026, 9, 19, 12), DateTime.utc(2026, 9, 22));
    final start = events.firstWhere((e) => e.kind == EventKind.holyDayStart);
    expect(start.title, 'Candle lighting · Yom Kippur');
    expect(start.at.day, 20);
  });

  test('works far west of UTC: Los Angeles Friday sunset falls on Saturday UTC', () {
    final start = JewishTimes(place: Places.losAngeles)
        .events(DateTime.utc(2026, 11, 5), DateTime.utc(2026, 11, 9))
        .firstWhere((e) => e.kind == EventKind.holyDayStart);
    // About 16:37 local on Friday 6 Nov = 00:37 UTC on Saturday.
    expect(start.at, DateTime.utc(2026, 11, 7, 0, 37, 28));
  });

  test('far north in summer havdalah still exists (72 minutes after sunset)', () {
    const oslo = Place(name: 'Oslo', latitude: 59.9139, longitude: 10.7522, timeZone: 'Europe/Oslo');
    final events = JewishTimes(place: oslo).events(DateTime.utc(2026, 6, 18), DateTime.utc(2026, 6, 22));
    expect(events.where((e) => e.kind == EventKind.holyDayEnd), hasLength(1));
  });

  test('candle lighting custom follows the place', () {
    expect(Places.candleMinutesAt(31.78, 35.22), 40); // Jerusalem
    expect(Places.candleMinutesAt(32.8, 34.99), 30); // Haifa
    expect(Places.candleMinutesAt(40.71, -74.0), 18); // New York
    expect(Places.candleMinutesAt(51.51, -0.13), 18); // London
  });

  group('S&P London', () {
    const london = Place(name: 'London', latitude: 51.5074, longitude: -0.1278, timeZone: 'Europe/London');
    test('candles 16 minutes before sunset, havdalah later than the Geonim', () {
      final from = DateTime.utc(2026, 12, 3);
      final to = DateTime.utc(2026, 12, 7);
      final sp = JewishTimes(place: london, havdalah: HavdalahOpinion.sephardiLondon).events(from, to);
      final geo = JewishTimes(place: london).events(from, to);
      final spStart = sp.singleWhere((e) => e.kind == EventKind.holyDayStart);
      final geoStart = geo.singleWhere((e) => e.kind == EventKind.holyDayStart);
      expect(spStart.at.difference(geoStart.at).inMinutes, 2);
      final spEnd = sp.singleWhere((e) => e.kind == EventKind.holyDayEnd);
      final geoEnd = geo.singleWhere((e) => e.kind == EventKind.holyDayEnd);
      expect(spEnd.at.difference(geoEnd.at).inMinutes.abs(), lessThan(8));
    });
  });
}

void purimAndFastTests() {
  group('Purim and fast days', () {
    final london = Places.london;
    final times = JewishTimes(place: london, havdalah: HavdalahOpinion.sephardiLondon);

    List<AnchorEvent> of(EventKind k, DateTime from, DateTime to) =>
        times.events(from, to).where((e) => e.kind == k).toList();

    test('Purim 2027 (23 Mar): the eve rings at nightfall, once', () {
      final eve = of(EventKind.purim, DateTime.utc(2027, 3, 1), DateTime.utc(2027, 4, 1));
      expect(eve, hasLength(1));
      // Purim is Tue 23 Mar 2027, so its eve is Mon 22 Mar, after sunset (~18:15 UTC).
      expect(eve.single.at.day, 22);
      expect(eve.single.at.hour, inInclusiveRange(18, 19));
      expect(eve.single.title, 'Purim');
    });

    test('Fast of Esther 2024 moves to Thursday 21 Mar: dawn to nightfall', () {
      // 13 Adar fell on Shabbat, so the fast is on the Thursday before Purim (Sun 24 Mar).
      final from = DateTime.utc(2024, 3, 20), to = DateTime.utc(2024, 3, 23);
      final start = of(EventKind.fastStart, from, to).single;
      final end = of(EventKind.fastEnd, from, to).single;
      expect(start.at.day, 21);
      expect(start.at.hour, inInclusiveRange(3, 5));
      expect(end.at.day, 21);
      expect(end.at.hour, inInclusiveRange(17, 20));
      expect(start.title, 'Fast begins · Fast of Esther');
      expect(end.title, 'Fast ends · Fast of Esther');
    });

    test('Tisha B\'Av 2027 (Thu 12 Aug) begins at sunset on its eve', () {
      final from = DateTime.utc(2027, 8, 10), to = DateTime.utc(2027, 8, 14);
      final start = of(EventKind.fastStart, from, to).single;
      final end = of(EventKind.fastEnd, from, to).single;
      expect(start.at.day, 11);
      expect(start.at.hour, inInclusiveRange(19, 20));
      expect(end.at.day, 12);
      expect(start.title, "Fast begins · Tisha B'Av");
    });

    test('Tisha B\'Av moved to Sunday: the fast begins when Shabbat ends', () {
      // 2025: 9 Av is Shabbat 2 Aug, so the fast is Sunday 3 Aug.
      final from = DateTime.utc(2025, 8, 1), to = DateTime.utc(2025, 8, 5);
      final start = of(EventKind.fastStart, from, to).single;
      final havdalah = times.events(from, to).singleWhere((e) => e.kind == EventKind.holyDayEnd);
      expect(start.at, havdalah.at);
    });

    test('a fast on a Friday has no "Fast ends": Shabbat is already in', () {
      final all = times.events(DateTime.utc(2026, 9, 1), DateTime.utc(2036, 9, 1));
      final fridayStarts = all
          .where((e) => e.kind == EventKind.fastStart && e.at.weekday == DateTime.friday)
          .toList();
      expect(fridayStarts, isNotEmpty, reason: 'ten years hold a Friday fast');
      for (final s in fridayStarts) {
        final ends = all.where(
          (e) => e.kind == EventKind.fastEnd && e.at.isAfter(s.at) && e.at.difference(s.at).inHours < 20,
        );
        expect(ends, isEmpty, reason: 'fast starting ${s.at}');
      }
    });

    test('Yom Kippur and ordinary days have none', () {
      expect(of(EventKind.fastStart, DateTime.utc(2026, 9, 20), DateTime.utc(2026, 9, 24)), isEmpty);
      expect(of(EventKind.purim, DateTime.utc(2026, 6, 1), DateTime.utc(2026, 6, 30)), isEmpty);
    });

    test('a year has Gedaliah, 10 Tevet, Esther, 17 Tammuz and Tisha B\'Av', () {
      final names = times
          .events(DateTime.utc(2026, 9, 1), DateTime.utc(2027, 9, 1))
          .where((e) => e.kind == EventKind.fastEnd)
          .map((e) => e.title.split(' · ').last)
          .toList();
      expect(names, ['Fast of Gedaliah', '10 Tevet', 'Fast of Esther', '17 Tammuz', "Tisha B'Av"]);
    });
  });

  group('Shushan Purim', () {
    List<AnchorEvent> purim(Place place) => JewishTimes(place: place)
        .events(DateTime.utc(2027, 3, 20), DateTime.utc(2027, 3, 26))
        .where((e) => e.kind == EventKind.purim)
        .toList();

    test('Jerusalem has the Purim alarm and one more the next night', () {
      expect(purim(Places.jerusalem), hasLength(2));
    });

    test('a city outside Israel has only Purim', () {
      const london = Place(name: 'London', latitude: 51.5074, longitude: -0.1278, timeZone: 'Europe/London');
      expect(purim(london), hasLength(1));
    });
  });
}
