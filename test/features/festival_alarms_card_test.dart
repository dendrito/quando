import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:quando/app/app.dart';
import 'package:quando/app/providers.dart';
import 'package:quando/features/events/domain/event.dart';
import 'package:quando/features/rules/domain/presets.dart';
import 'package:quando/l10n/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../shabbat_on.dart';

void main() {
  tearDown(() => useLocale(const [Locale('en')]));

  Future<void> openShabbat(WidgetTester tester, DateTime now) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({...shabbatOn});
    final prefs = await SharedPreferences.getInstance();
    useLocale(const [Locale('en')]);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [clockProvider.overrideWithValue(() => now), prefsProvider.overrideWithValue(prefs)],
        child: const QuandoApp(),
      ),
    );
    await tester.pumpAndSettle();
    final router = GoRouter.of(tester.element(find.byType(Scaffold).first));
    addTearDown(() => router.go('/'));
    router.go('/shabbat');
    await tester.pumpAndSettle();
  }

  testWidgets('Purim and fast cards show two weeks before, with their own switches', (tester) async {
    await openShabbat(tester, DateTime.utc(2027, 3, 10, 12));
    await tester.scrollUntilVisible(
      find.text(l10n.fastDays).first,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text(l10n.fastDays), findsWidgets);
    expect(find.text(l10n.fastBegins), findsWidgets);
    expect(find.text(l10n.fastEnds), findsWidgets);
    await tester.scrollUntilVisible(
      find.text(l10n.purim).first,
      -300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text(l10n.purim), findsWidgets);
  });

  testWidgets('and stay away when no festival is near', (tester) async {
    await openShabbat(tester, DateTime.utc(2027, 5, 15, 12));
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -3000));
    await tester.pumpAndSettle();
    expect(find.text(l10n.fastDays, skipOffstage: false), findsNothing);
    expect(find.text(l10n.purim, skipOffstage: false), findsNothing);
  });

  test('fast start rings half an hour before dawn and at dawn, fast end at nightfall', () {
    useLocale(const [Locale('en')]);
    expect(Presets.fastStart.appliesTo, {EventKind.fastStart});
    expect(Presets.fastStart.offsets(), [const Duration(minutes: -30), Duration.zero]);
    expect(Presets.fastEnd.offsets(), [Duration.zero]);
    expect(Presets.purim.offsets(), [Duration.zero]);
  });
}
