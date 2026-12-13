import 'dart:convert';

import '../settings/domain/alarm_options.dart';
import '../sounds/domain/loudness.dart';
import 'ring_style.dart';
import '../rules/domain/alarm_priority.dart';
import '../rules/domain/reminder_delivery.dart';

import 'package:quando/l10n/l10n.dart';

/// Everything the ringing screen needs, stored with the alarm itself so it
/// still works when the phone launches the app cold.
class RingPayload {
  const RingPayload({
    required this.title,
    required this.body,
    required this.ringSeconds,
    this.spoken = true,
    this.loop = true,
    this.maxSnoozes = 0,
    this.snoozeMinutes = 5,
    this.snoozeCount = 0,
    this.wakeCheck = false,
    this.mathTask = false,
    this.shabbatSafe = false,
    this.isCheck = false,
    this.transient = false,
    this.isLock = false,
    this.sound,
    this.link,
    this.song,
    this.songSeconds = 0,
    this.shakeTask = false,
    this.loudness = Loudness.standard,
    this.snoozeBy = const {},
    this.stopBy = const {},
    this.shortenBy = 0,
    this.autoSnoozeMinutes = 0,
    this.snoozeTask = StopTask.none,
    this.puzzle = StopTask.none,
    this.scanCode,
    this.gentle = false,
    this.delivery = ReminderDelivery.inherit,
    this.iWill = '',
    this.priority = AlarmPriority.loud,
  });

  /// Builds the payload for an alarm. Inside Shabbat or a festival
  /// ([shabbatSafe]) nothing asks to be touched: no snooze, no sums, no
  /// wake-up check, and it stops by itself.
  factory RingPayload.forAlarm({
    required String title,
    required String body,
    required AlarmOptions options,
    required bool shabbatSafe,
  }) => RingPayload(
    title: title,
    body: body,
    ringSeconds: options.ringSeconds,
    spoken: options.spoken && !shabbatSafe,
    maxSnoozes: shabbatSafe ? 0 : options.maxSnoozes,
    snoozeMinutes: options.snoozeMinutes,
    wakeCheck: options.wakeCheck && !shabbatSafe,
    mathTask: options.mathTask && !shabbatSafe,
    shabbatSafe: shabbatSafe,
    loudness: options.loudness,
  );

  /// Resolved from the alarm's own choice or the default in settings.
  final AlarmPriority priority;

  final String title;
  final String body;
  final int ringSeconds;
  final bool spoken;

  /// The sound repeats until stopped; false = plays once.
  final bool loop;
  final int maxSnoozes;
  final int snoozeMinutes;
  final int snoozeCount;
  final bool wakeCheck;
  final bool mathTask;
  final bool shabbatSafe;

  /// "When this rings, I will…": shown under the title instead of [body],
  /// and read aloud after it.
  final String iWill;

  /// This is the "are you up?" follow-up, not the original alarm.
  final bool isCheck;

  /// Snoozes, checks and test alarms: not part of the plan, so re-planning
  /// leaves them alone.
  final bool transient;

  /// Only opens Quando so lock mode can start. No ringing screen.
  final bool isLock;

  /// Audio path for the alarm plugin: `assets/...` or relative to the app's
  /// documents folder. null = the phone's alarm sound.
  final String? sound;

  /// A song or playlist in another app (Spotify, SoundCloud…), opened when
  /// you stop the alarm. The alarm itself rings with [sound].
  final String? link;

  /// A song link played in its own app as the alarm goes off. [sound] is
  /// the backup: it rings softly and stops once the song is playing.
  final String? song;

  /// Pause the song (played or opened) after this many seconds. 0 = never.
  final int songSeconds;

  /// Shake the phone 30 times before it stops.
  final bool shakeTask;

  final Loudness loudness;

  /// Ways to snooze or stop besides the buttons on screen.
  final Set<StopWay> snoozeBy;
  final Set<StopWay> stopBy;

  /// Each extra snooze is this many minutes shorter (never under 1).
  final int shortenBy;

  /// Snooze by itself after ringing this long untouched. 0 = never.
  final int autoSnoozeMinutes;

  /// What you must do before it snoozes.
  final StopTask snoozeTask;

  /// The soft lead-up before the real alarm: no full screen, no vibration.
  final bool gentle;

  final ReminderDelivery delivery;
  bool get localAudio => delivery.localAudio;

  RingPayload withDelivery(ReminderDelivery value) => _copy(delivery: value);

  /// Stopping needs more than one tap.
  bool get hasTask => mathTask || shakeTask || puzzle != StopTask.none;

  /// A memory game, a phrase to type or a code to scan before it stops.
  final StopTask puzzle;

  /// What [StopTask.scan] must read.
  final String? scanCode;

  /// The same payload with some fields changed. Every copy goes through
  /// here, so a new field is never dropped by accident.
  RingPayload _copy({
    String? title,
    String? body,
    int? ringSeconds,
    bool? spoken,
    bool? loop,
    int? maxSnoozes,
    int? snoozeCount,
    bool? wakeCheck,
    bool? mathTask,
    bool? shakeTask,
    bool? isCheck,
    bool? transient,
    String? sound,
    bool keepSound = true,
    String? link,
    bool keepLink = true,
    String? song,
    bool keepSong = true,
    int? songSeconds,
    Loudness? loudness,
    Set<StopWay>? snoozeBy,
    Set<StopWay>? stopBy,
    int? snoozeMinutes,
    int? shortenBy,
    int? autoSnoozeMinutes,
    StopTask? snoozeTask,
    StopTask? puzzle,
    String? scanCode,
    bool? gentle,
    ReminderDelivery? delivery,
    String? iWill,
    AlarmPriority? priority,
  }) => RingPayload(
    title: title ?? this.title,
    body: body ?? this.body,
    ringSeconds: ringSeconds ?? this.ringSeconds,
    spoken: spoken ?? this.spoken,
    loop: loop ?? this.loop,
    maxSnoozes: maxSnoozes ?? this.maxSnoozes,
    snoozeMinutes: snoozeMinutes ?? this.snoozeMinutes,
    snoozeCount: snoozeCount ?? this.snoozeCount,
    wakeCheck: wakeCheck ?? this.wakeCheck,
    mathTask: mathTask ?? this.mathTask,
    shakeTask: shakeTask ?? this.shakeTask,
    shabbatSafe: shabbatSafe,
    isCheck: isCheck ?? this.isCheck,
    transient: transient ?? this.transient,
    isLock: isLock,
    sound: keepSound ? this.sound : sound,
    link: keepLink ? this.link : link,
    song: keepSong ? this.song : song,
    songSeconds: songSeconds ?? this.songSeconds,
    loudness: loudness ?? this.loudness,
    snoozeBy: snoozeBy ?? this.snoozeBy,
    stopBy: stopBy ?? this.stopBy,
    shortenBy: shortenBy ?? this.shortenBy,
    autoSnoozeMinutes: autoSnoozeMinutes ?? this.autoSnoozeMinutes,
    snoozeTask: snoozeTask ?? this.snoozeTask,
    puzzle: puzzle ?? this.puzzle,
    scanCode: scanCode ?? this.scanCode,
    gentle: gentle ?? this.gentle,
    delivery: delivery ?? this.delivery,
    iWill: iWill ?? this.iWill,
    priority: priority ?? this.priority,
  );

  /// Rung from outside the plan (a calendar notification made loud), so
  /// re-planning leaves it alone.
  RingPayload asExternal() => _copy(transient: true);

  RingPayload withLink(String? url) => _copy(link: url, keepLink: false);

  /// A song link: played as the alarm ([plays]) or opened when you stop
  /// it, and paused after [seconds] (0 = never).
  RingPayload withSong(String url, {required bool plays, int seconds = 0}) => plays
      ? _copy(song: url, keepSong: false, link: null, keepLink: false, songSeconds: seconds)
      : _copy(link: url, keepLink: false, song: null, keepSong: false, songSeconds: seconds);

  /// [fades]' fade in and out, keeping this alarm's own volume.
  RingPayload withFadesOf(Loudness fades) => _copy(
    loudness: loudness.copyWith(fadeInSeconds: fades.fadeInSeconds, fadeOutSeconds: fades.fadeOutSeconds),
  );

  /// A voice clip left on "phone volume" rings at full alarm volume instead.
  RingPayload withClipVolume() =>
      loudness.volume == null ? _copy(loudness: loudness.copyWith(volume: 100)) : this;

  /// No fade in or out: a 3 to 4 s voice clip would be over before a fade-in ends.
  RingPayload withoutFades() => _copy(loudness: loudness.copyWith(fadeInSeconds: 0, fadeOutSeconds: 0));

  /// Applies [level]. Inside Shabbat or a festival nothing may keep ringing
  /// until touched, so critical is loud there.
  RingPayload withPriority(AlarmPriority level) {
    final l = shabbatSafe && level == AlarmPriority.critical ? AlarmPriority.loud : level;
    if (isLock || l != AlarmPriority.critical) return _copy(priority: l);
    return _copy(priority: l, loop: true, ringSeconds: AlarmPriority.criticalSeconds, autoSnoozeMinutes: 0);
  }

  RingPayload withIWill(String line) => _copy(iWill: line.trim());

  RingPayload withRingSeconds(int seconds) => _copy(ringSeconds: seconds);

  /// The sound already speaks (a Meu Quando? voice clip): no spoken reminder on top.
  RingPayload withoutSpeech() => _copy(spoken: false);

  /// A recording rings on its own: no spoken reminder, once unless [loop].
  RingPayload withRecording({required bool loop}) => _copy(spoken: false, loop: loop);

  RingPayload withSound(String? path) => _copy(sound: path, keepSound: false);

  /// One alarm's own way of ringing. Inside Shabbat or a festival nothing
  /// asks to be touched, so tasks, wake-up checks and links are left out.
  RingPayload withStyle(RingStyle s) {
    final safe = shabbatSafe || isLock;
    // Scanning needs a code saved first; without one it's a sum.
    final task = safe ? null : (s.task == StopTask.scan && s.scanCode == null ? StopTask.sum : s.task);
    final open = s.openAfter?.trim();
    final plan = s.snooze;
    return _copy(
      maxSnoozes: safe || plan == null ? null : plan.times,
      snoozeMinutes: safe ? null : plan?.minutes,
      shortenBy: safe ? null : plan?.shortenBy,
      autoSnoozeMinutes: safe ? 0 : plan?.autoSnoozeMinutes,
      snoozeTask: safe
          ? null
          : (s.snoozeTask == StopTask.scan && s.scanCode == null
                ? StopTask.sum
                : (s.snoozeTask ?? StopTask.none)),
      loudness: s.loudness,
      snoozeBy: safe ? const {} : s.snoozeBy,
      stopBy: safe ? const {} : s.stopBy,
      mathTask: task == null ? null : task == StopTask.sum,
      shakeTask: task == null ? null : task == StopTask.shake,
      puzzle: task == null ? StopTask.none : (task.isPuzzle ? task : StopTask.none),
      scanCode: s.scanCode,
      wakeCheck: safe ? null : s.wakeCheck,
      link: open,
      keepLink: safe || open == null || open.isEmpty,
    )._songFits();
  }

  /// External music retains the ringing identity, including any stop task.
  /// Shabbat-safe alarms keep their dependable local sound only.
  RingPayload _songFits() {
    if (song == null) return this;
    if (shabbatSafe || isLock) return _copy(song: null, keepSong: false);
    return this;
  }

  /// The soft lead-up some minutes before this alarm: a calm [sound],
  /// rising slowly over the whole lead-up, asking nothing of you. It ends
  /// just before the real alarm.
  RingPayload gentleLeadUp(int minutesBefore, String? sound) => _copy(
    body: l10n.gentleToGo(minutesBefore),
    iWill: '',
    ringSeconds: (minutesBefore * 60 - 15).clamp(30, 3600),
    spoken: false,
    maxSnoozes: 0,
    wakeCheck: false,
    mathTask: false,
    shakeTask: false,
    puzzle: StopTask.none,
    sound: sound,
    keepSound: false,
    link: null,
    keepLink: false,
    song: null,
    keepSong: false,
    loudness: Loudness(
      volume: ((loudness.volume ?? 70) * 0.6).round(),
      fadeInSeconds: (minutesBefore * 60 * 0.85).round(),
    ),
    snoozeBy: const {},
    stopBy: const {},
    autoSnoozeMinutes: 0,
    gentle: true,
  );

  /// A try-out ring from the editor: everything as the real alarm, but
  /// outside the plan.
  RingPayload asPreview() => _copy(body: l10n.previewBody(body), transient: true);

  RingPayload withoutSnooze() => _copy(maxSnoozes: 0, autoSnoozeMinutes: 0);

  bool get canSnooze => snoozeCount < maxSnoozes;

  /// What gets read aloud, e.g. "Candle lighting, Shabbat. 15 minutes before."
  String get spokenText => '${title.replaceAll(' · ', ', ')}. ${iWill.isEmpty ? body : iWill}.';

  RingPayload snoozed() => _copy(
    body: body.startsWith(l10n.snoozedBody('')) ? body : l10n.snoozedBody(body),
    snoozeCount: snoozeCount + 1,
    snoozeMinutes: (snoozeMinutes - shortenBy).clamp(1, 120),
    transient: true,
  );

  RingPayload check() => _copy(
    title: l10n.areYouUp,
    body: l10n.tapImUp,
    iWill: '',
    maxSnoozes: 0,
    wakeCheck: false,
    mathTask: false,
    shakeTask: false,
    puzzle: StopTask.none,
    isCheck: true,
    transient: true,
    song: null,
    keepSong: false,
    snoozeBy: const {},
    stopBy: const {},
  );

  String encode() => jsonEncode({
    'title': title,
    'body': body,
    'ringSeconds': ringSeconds,
    'spoken': spoken,
    'loop': loop,
    'maxSnoozes': maxSnoozes,
    'snoozeMinutes': snoozeMinutes,
    'snoozeCount': snoozeCount,
    'wakeCheck': wakeCheck,
    'mathTask': mathTask,
    'shabbatSafe': shabbatSafe,
    'isCheck': isCheck,
    'transient': transient,
    'isLock': isLock,
    'sound': sound,
    'link': link,
    'song': song,
    'songSeconds': songSeconds,
    'shakeTask': shakeTask,
    'loudness': loudness.toJson(),
    'snoozeBy': [for (final w in snoozeBy) w.name],
    'stopBy': [for (final w in stopBy) w.name],
    'shortenBy': shortenBy,
    'autoSnoozeMinutes': autoSnoozeMinutes,
    'snoozeTask': snoozeTask.name,
    'puzzle': puzzle.name,
    'scanCode': scanCode,
    'gentle': gentle,
    'delivery': delivery.toJson(),
    if (priority != AlarmPriority.loud) 'priority': priority.name,
    if (iWill.isNotEmpty) 'iWill': iWill,
    // Button names for the iPhone's own alarm screen (AlarmKit).
    'stopLabel': l10n.stop,
    'snoozeLabel': l10n.snooze,
  });

  static RingPayload decode(String? raw, {String? fallbackTitle, String fallbackBody = ''}) {
    try {
      final j = jsonDecode(raw ?? '{}') as Map<String, dynamic>;
      return RingPayload(
        title: j['title'] as String? ?? fallbackTitle ?? l10n.alarm,
        body: j['body'] as String? ?? fallbackBody,
        ringSeconds: (j['ringSeconds'] as num?)?.toInt() ?? 60,
        spoken: j['spoken'] as bool? ?? false,
        loop: j['loop'] as bool? ?? true,
        maxSnoozes: (j['maxSnoozes'] as num?)?.toInt() ?? 0,
        snoozeMinutes: (j['snoozeMinutes'] as num?)?.toInt() ?? 5,
        snoozeCount: (j['snoozeCount'] as num?)?.toInt() ?? 0,
        wakeCheck: j['wakeCheck'] as bool? ?? false,
        mathTask: j['mathTask'] as bool? ?? false,
        shabbatSafe: j['shabbatSafe'] as bool? ?? false,
        isCheck: j['isCheck'] as bool? ?? false,
        transient: j['transient'] as bool? ?? false,
        isLock: j['isLock'] as bool? ?? false,
        sound: j['sound'] as String?,
        link: j['link'] as String?,
        song: j['song'] as String?,
        songSeconds: (j['songSeconds'] as num?)?.toInt() ?? 0,
        shakeTask: j['shakeTask'] as bool? ?? false,
        loudness: Loudness.fromJson(j['loudness']) ?? Loudness.standard,
        snoozeBy: _ways(j['snoozeBy']),
        stopBy: _ways(j['stopBy']),
        shortenBy: (j['shortenBy'] as num?)?.toInt() ?? 0,
        autoSnoozeMinutes: (j['autoSnoozeMinutes'] as num?)?.toInt() ?? 0,
        snoozeTask: StopTask.values.where((t) => t.name == j['snoozeTask']).firstOrNull ?? StopTask.none,
        puzzle: StopTask.values.where((t) => t.name == j['puzzle']).firstOrNull ?? StopTask.none,
        scanCode: j['scanCode'] as String?,
        gentle: j['gentle'] as bool? ?? false,
        delivery: ReminderDelivery.fromJson((j['delivery'] as Map<String, dynamic>?) ?? {}),
        iWill: j['iWill'] as String? ?? '',
        priority: AlarmPriority.parse(j['priority']) ?? AlarmPriority.loud,
      );
    } catch (_) {
      return RingPayload(title: fallbackTitle ?? l10n.alarm, body: fallbackBody, ringSeconds: 60);
    }
  }

  static Set<StopWay> _ways(Object? l) => {
    for (final n in (l is List ? l : const [])) ?StopWay.values.where((w) => w.name == n).firstOrNull,
  };
}
