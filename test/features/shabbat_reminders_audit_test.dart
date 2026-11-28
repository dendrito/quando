import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quando/app/providers.dart';
import 'package:quando/core/scheduler/scheduler.dart';
import 'package:quando/features/rules/domain/alarm_priority.dart';
import 'package:quando/features/settings/domain/alarm_options.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../shabbat_on.dart';

Future<ProviderContainer> _container() async {
  SharedPreferences.setMockInitialValues({...shabbatOn});
  final prefs = await SharedPreferences.getInstance();
  final c = ProviderContainer(
    overrides: [
      clockProvider.overrideWithValue(() => DateTime.utc(2026, 11, 3, 12)),
      prefsProvider.overrideWithValue(prefs),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  test('every Shabbat reminder is planned and rings loud, even if the default is Quiet', () async {
    final c = await _container();
    c.read(alarmOptionsProvider.notifier).update((o) => o.copyWith(priority: AlarmPriority.quiet));
    final plan = c.read(planProvider).where((a) => a.eventId.startsWith('jewish.')).toList();
    expect(plan, isNotEmpty);
    final payloadFor = c.read(payloadForProvider);
    for (final a in plan) {
      final p = payloadFor(a);
      expect(p.priority, AlarmPriority.loud, reason: a.title);
      expect(p.localAudio, isTrue, reason: a.title);
      expect(p.maxSnoozes, 0, reason: 'no Snooze on ${a.title}');
    }
  });

  test('a reminder can still be set Quiet on purpose', () async {
    final c = await _container();
    final a = c.read(planProvider).firstWhere((a) => a.eventId.startsWith('jewish.'));
    final quiet = a.delivery.copyWith(priority: AlarmPriority.quiet);
    final p = c.read(payloadForProvider)(
      ScheduledAlarm(
        id: a.id,
        at: a.at,
        title: a.title,
        body: a.body,
        ringDuration: a.ringDuration,
        ruleId: a.ruleId,
        eventId: a.eventId,
        offset: a.offset,
        delivery: quiet,
      ),
    );
    expect(p.priority, AlarmPriority.quiet);
  });
}
