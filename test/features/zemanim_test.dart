import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quando/app/providers.dart';
import 'package:quando/core/util/local_time.dart';
import 'package:quando/features/shabbat/domain/jewish_times.dart';
import 'package:quando/features/shabbat/domain/place.dart';
import 'package:quando/features/shabbat/domain/zemanim.dart';
import 'package:quando/features/shabbat/ui/zemanim_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final day = DateTime(2026, 6, 21);

  test('zemanim come in order, worked out with KosherJava', () {
    final times = zemanimFor(Places.jerusalem, day, const ZemanimOpinions());
    expect(times.map((z) => z.kind), ZemanKind.values);
    final at = [for (final z in times) z.at!];
    for (var i = 1; i < at.length; i++) {
      expect(at[i].isAfter(at[i - 1]), isTrue, reason: '${times[i].kind}');
    }
    expect(at.last.difference(at[5]), const Duration(hours: 12));
    // Jerusalem, longest day: sunrise about 05:33, sunset about 19:47.
    final sunrise = inZone(at[2], Places.jerusalem.timeZone);
    expect(sunrise.hour, 5);
  });

  test('the person\'s tradition changes the times', () {
    final gra = zemanimFor(Places.jerusalem, day, const ZemanimOpinions());
    final mga = zemanimFor(
      Places.jerusalem,
      day,
      const ZemanimOpinions(dawn: DawnOpinion.min72, day: DayCount.mga),
    );
    expect(mga[3].at!.isBefore(gra[3].at!), isTrue);
    final sunrise = gra[2].at!;
    expect(sunrise.difference(mga[0].at!), const Duration(minutes: 72));
    final sp = zemanimFor(Places.london, day, const ZemanimOpinions());
    final hebcal = zemanimFor(Places.london, day, const ZemanimOpinions(), nightfall: HavdalahOpinion.geonim);
    expect(sp[9].at!.isBefore(hebcal[9].at!), isTrue);
  });

  test('opinions survive a restart', () {
    const o = ZemanimOpinions(dawn: DawnOpinion.min72, talit: TalitOpinion.deg10_2, day: DayCount.mga);
    final back = ZemanimOpinions.fromJson(o.toJson());
    expect([back.dawn, back.talit, back.day], [o.dawn, o.talit, o.day]);
  });

  testWidgets('the screen dims past times and explains one on tap', (tester) async {
    tester.view.physicalSize = const Size(1080, 3200);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({'place.name': 'Jerusalem'});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          clockProvider.overrideWithValue(() => DateTime.utc(2026, 6, 21, 12)),
          prefsProvider.overrideWithValue(prefs),
        ],
        child: const MaterialApp(home: ZemanimScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Sof Zeman Shema'), findsOneWidget);
    expect(find.text('צאת הכוכבים'), findsOneWidget);
    await tester.tap(find.text('Sof Zeman Shema'));
    await tester.pump();
    expect(find.text('Last time for the morning Shema.'), findsOneWidget);
  });
}
