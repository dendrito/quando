import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quando/app/app.dart';
import 'package:quando/app/providers.dart';
import 'package:quando/core/util/local_time.dart';
import 'package:quando/features/alarms/domain/user_alarm.dart';
import 'package:quando/l10n/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Home on a phone in Everything: alarms come first, the sun panel is one
/// line until opened, This week and World clocks are folds.
void main() {
  setUp(() {
    ensureTimeZones();
    useLocale([const Locale('en')]);
  });

  testWidgets('alarms sit above the tools; the sky opens on a tap and is remembered', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final c = ProviderContainer(overrides: [prefsProvider.overrideWithValue(prefs)]);
    addTearDown(c.dispose);
    c.read(userAlarmsProvider.notifier).save(UserAlarm(id: 'a1', hour: 7, minute: 0, label: 'Wake up'));
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: c,
        child: const MediaQuery(
          data: MediaQueryData(size: Size(390, 844), disableAnimations: true),
          child: QuandoApp(),
        ),
      ),
    );
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    // The first alarm is on the first screen, above the stopwatch tile.
    final alarm = tester.getTopLeft(find.text('07:00').last).dy;
    expect(alarm, lessThan(844));
    expect(alarm, lessThan(tester.getTopLeft(find.text(l10n.timerStopwatch)).dy));
    // No captions under the timer tiles.
    expect(find.text(l10n.timerStopwatchSub), findsNothing);

    final skyIcon = find.descendant(of: find.byKey(const ValueKey('sky-fold')), matching: find.byType(Icon));
    expect(tester.widget<Icon>(skyIcon).icon, Icons.expand_more);
    await tester.tap(find.byKey(const ValueKey('sky-fold')));
    await tester.pump();
    expect(tester.widget<Icon>(skyIcon).icon, Icons.expand_less);
    expect(prefs.getBool('home.sky.open'), isTrue);
  });
}
