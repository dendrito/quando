import 'package:flutter_test/flutter_test.dart';
import 'package:quando/app/providers.dart';
import 'package:quando/core/scheduler/scheduler.dart';

ScheduledAlarm _a(String day, Duration offset) => ScheduledAlarm(
  id: 1,
  at: DateTime.utc(2026, 12, 5, 12),
  title: 't',
  body: '',
  ringDuration: const Duration(seconds: 30),
  ruleId: 'preset.chanukah',
  eventId: 'jewish.chanukah.$day',
  offset: offset,
);

void main() {
  test('Saturday night Chanukah lights drop the countdown but keep the ring', () {
    expect(chanukahVoice(_a('2026-12-5', const Duration(hours: -1))), isNull);
    expect(chanukahVoice(_a('2026-12-5', Duration.zero)), isNotNull);
  });

  test('weekday Chanukah alarms are left alone', () {
    final a = _a('2026-12-7', const Duration(hours: -1));
    expect(chanukahVoice(a), same(a));
  });

  test('the lights themselves keep their own sound when voices are not bundled', () {
    final a = _a('2026-12-8', Duration.zero);
    expect(chanukahVoice(a), same(a));
  });
}
