import '../../../app/edition.dart';
import '../../events/domain/event.dart';
import 'alarm_rule.dart';
import 'reminder_delivery.dart';

import 'package:quando/l10n/l10n.dart';

const _candles = {EventKind.holyDayStart};

/// Ready-made rules the user can switch on with one tap.
class Presets {
  static AlarmRule get countdown => AlarmRule(
    id: 'preset.countdown',
    name: l10n.presetCountdown,
    appliesTo: _candles,
    before: [
      Duration(hours: 2),
      Duration(hours: 1),
      Duration(minutes: 30),
      Duration(minutes: 15),
      Duration(minutes: 5),
    ],
    // Meu Quando?: Iris counts down, Daniel says "Shabat shalom" at lighting.
    atEvent: mine,
    deliveries: mine
        ? {
            -120: ReminderDelivery(soundId: 'mine.velas.120'),
            -60: ReminderDelivery(soundId: 'mine.velas.60'),
            -30: ReminderDelivery(soundId: 'mine.velas.30'),
            -15: ReminderDelivery(soundId: 'mine.velas.15'),
            -5: ReminderDelivery(soundId: 'mine.velas.5'),
            0: ReminderDelivery(soundId: 'mine.shabat'),
          }
        : const {},
  );

  static AlarmRule get hourly => AlarmRule(
    id: 'preset.hourly',
    name: l10n.presetHourly,
    appliesTo: _candles,
    series: [OffsetSeries(direction: Direction.before, every: Duration(hours: 1), span: Duration(hours: 6))],
    // Meu Quando?: the voice countdown already covers the last two hours.
    enabled: !mine,
  );

  static AlarmRule get dailyWeek => AlarmRule(
    id: 'preset.dailyWeek',
    name: l10n.presetDailyWeek,
    appliesTo: _candles,
    series: [OffsetSeries(direction: Direction.before, every: Duration(days: 1), span: Duration(days: 7))],
    enabled: false,
  );

  static AlarmRule get secondNight => AlarmRule(
    id: 'preset.secondNight',
    name: l10n.presetSecondNight,
    appliesTo: {EventKind.secondNightCandles},
    atEvent: true,
    // Meu Quando?: the same countdown as the first night, and the festival greeting.
    before: mine
        ? [
            Duration(hours: 2),
            Duration(hours: 1),
            Duration(minutes: 30),
            Duration(minutes: 15),
            Duration(minutes: 5),
          ]
        : const [],
    deliveries: mine
        ? {
            -120: ReminderDelivery(soundId: 'mine.velas.120'),
            -60: ReminderDelivery(soundId: 'mine.velas.60'),
            -30: ReminderDelivery(soundId: 'mine.velas.30'),
            -15: ReminderDelivery(soundId: 'mine.velas.15'),
            -5: ReminderDelivery(soundId: 'mine.velas.5'),
            0: ReminderDelivery(soundId: 'mine.chag'),
          }
        : const {},
  );

  static AlarmRule get chanukah => AlarmRule(
    id: 'preset.chanukah',
    name: l10n.chanukahLights,
    appliesTo: {EventKind.chanukahLights},
    atEvent: true,
    // Meu Quando?: every night of Chanukah gets the countdown. The greeting clips all say
    // "Shabbat shalom", so only Friday's lights get one (see chanukahVoice).
    before: mine
        ? [
            Duration(hours: 2),
            Duration(hours: 1),
            Duration(minutes: 30),
            Duration(minutes: 15),
            Duration(minutes: 5),
          ]
        : const [],
    deliveries: mine
        ? {
            -120: ReminderDelivery(soundId: 'mine.velas.120'),
            -60: ReminderDelivery(soundId: 'mine.velas.60'),
            -30: ReminderDelivery(soundId: 'mine.velas.30'),
            -15: ReminderDelivery(soundId: 'mine.velas.15'),
            -5: ReminderDelivery(soundId: 'mine.velas.5'),
          }
        : const {},
  );

  static AlarmRule get purim =>
      AlarmRule(id: 'preset.purim', name: l10n.purim, appliesTo: {EventKind.purim}, atEvent: true);

  static AlarmRule get fastStart => AlarmRule(
    id: 'preset.fastStart',
    name: l10n.fastBegins,
    appliesTo: {EventKind.fastStart},
    atEvent: true,
    // Half an hour to the last bite before dawn.
    before: [Duration(minutes: 30)],
    // Meu Quando?: Daniel's "jejum de caxerut" when the fast starts.
    deliveries: mine ? {0: ReminderDelivery(soundId: 'mine.jejum')} : const {},
  );

  static AlarmRule get fastEnd =>
      AlarmRule(id: 'preset.fastEnd', name: l10n.fastEnds, appliesTo: {EventKind.fastEnd}, atEvent: true);

  static AlarmRule get havdalah => AlarmRule(
    id: 'preset.havdalah',
    name: l10n.havdalah,
    appliesTo: {EventKind.holyDayEnd},
    atEvent: true,
    // Meu Quando?: Iris at 15 and 5 minutes before, Daniel "Shabua tob" at the end.
    before: mine ? [Duration(minutes: 15), Duration(minutes: 5)] : const [],
    after: mine ? const [] : [Duration(minutes: 15)],
    deliveries: mine
        ? {
            -15: ReminderDelivery(soundId: 'mine.velas.15'),
            -5: ReminderDelivery(soundId: 'mine.velas.5'),
            0: ReminderDelivery(soundId: 'mine.shabua'),
          }
        : const {},
  );

  static AlarmRule get fridayReminder => AlarmRule(
    id: 'preset.fridayReminder',
    name: l10n.presetFridayReminder,
    appliesTo: _candles,
    before: [Duration(hours: 3)],
    label: l10n.presetFridayReminderLabel,
  );

  static AlarmRule get sunrise => AlarmRule(
    id: 'preset.sunrise',
    name: l10n.sunrise,
    appliesTo: {EventKind.sunrise},
    atEvent: true,
    enabled: false,
  );

  static AlarmRule get sunset => AlarmRule(
    id: 'preset.sunset',
    name: l10n.presetSunset,
    appliesTo: {EventKind.sunset},
    atEvent: true,
    before: [Duration(minutes: 15)],
    enabled: false,
  );

  static List<AlarmRule> get all => [
    countdown,
    hourly,
    dailyWeek,
    fridayReminder,
    secondNight,
    havdalah,
    chanukah,
    purim,
    fastStart,
    fastEnd,
    sunrise,
    sunset,
  ];
}
