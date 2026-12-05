import 'dart:async';

import 'package:flutter/foundation.dart' show visibleForTesting;

import 'package:alarm/alarm.dart';
import 'package:alarm/utils/alarm_set.dart';

import '../../../app/edition.dart';
import '../../beta/activity_log.dart';
import '../../../core/scheduler/scheduler.dart';
import '../../../core/util/format.dart';
import '../../../core/util/platform.dart';
import '../../integrations/domain/integrations.dart';
import 'missed_log.dart';
import '../../ringing/data/music.dart';
import '../../ringing/data/alarm_audio.dart';
import '../../ringing/data/embedded_music.dart';
import '../../ringing/ring_payload.dart';
import '../../rules/domain/alarm_priority.dart';

import 'package:quando/l10n/l10n.dart';

/// Registers planned alarms with the phone and keeps them in step with the
/// plan: alarms no longer planned are removed, new ones are added. Snoozes,
/// wake-up checks and test alarms are left alone.
class AlarmRegistrar {
  /// Told when an alarm rings, is stopped, snoozed or stops by itself
  /// (Pushover, Zapier, IFTTT...).
  void Function(AlarmHappening what, RingPayload p)? onHappening;

  void _tell(AlarmHappening what, AlarmSettings s) {
    try {
      final p = RingPayload.decode(
        s.payload,
        fallbackTitle: s.notificationSettings.title,
      );
      ActivityLog.add(
        '${what.key} #${s.id} "${p.title}" sound=${p.sound ?? 'phone'}',
      );
      onHappening?.call(
        what,
        RingPayload.decode(
          s.payload,
          fallbackTitle: s.notificationSettings.title,
        ),
      );
    } catch (_) {}
  }

  final _logged = <int, String>{};
  final _stopTimers = <int, Timer>{};
  final _musicMonitors = <int, Timer>{};
  StreamSubscription<AlarmSet>? _ringingSub;
  bool _ready = false;

  Future<void> init() async {
    if (_ready) return;
    await Alarm.init();
    _ready = true;
    _ringingSub ??= Alarm.ringing.listen(_enforceRingDuration);
  }

  Future<int> sync(
    List<ScheduledAlarm> plan,
    RingPayload Function(ScheduledAlarm) payloadFor,
  ) async {
    await init();
    final existing = await Alarm.getAlarms();
    final wanted = {for (final a in plan) a.id: a};

    for (final e in existing) {
      if (RingPayload.decode(e.payload).transient) continue;
      if (wanted.containsKey(e.id)) continue;
      // A ringing alarm is no longer in the plan (its time has passed) but is
      // still saved: a replan while it rings (app opened by the ring, calendar
      // job, widget refresh) must not silence it.
      if (await Alarm.isRinging(e.id)) continue;
      await Alarm.stop(e.id);
    }
    // Re-set everything so changed options (spoken, snooze...) apply.
    var added = 0;
    for (final a in plan) {
      final p = payloadFor(a);
      if (await set(a.id, a.at, p)) {
        added++;
        final line =
            'set #${a.id} ${a.at.toLocal().toIso8601String().substring(5, 16)} ${a.ruleId} ${a.offset.inMinutes}m '
            'sound=${p.sound ?? 'phone'} audio=${p.localAudio} safe=${p.shabbatSafe}';
        // Every sync re-sets the whole plan: write only what changed.
        if (_logged[a.id] != line) {
          _logged[a.id] = line;
          ActivityLog.add(line);
        }
      }
    }
    return added;
  }

  Future<bool> set(int id, DateTime at, RingPayload p) async {
    await init();
    final ok = await Alarm.set(alarmSettings: settingsFor(id, at, p));
    if (ok && isAndroid) unawaited(AlarmAudio.ringFor(id, p.ringSeconds));
    return ok;
  }

  static AlarmSettings settingsFor(int id, DateTime at, RingPayload p) {
    // Normal and the gentle lead-up only play sound: no buzzing, no screen.
    final soft = p.gentle || p.priority == AlarmPriority.normal;
    return _settings(id, at, p, soft);
  }

  static AlarmSettings _settings(
    int id,
    DateTime at,
    RingPayload p,
    bool soft,
  ) => AlarmSettings(
    id: id,
    dateTime: at.toLocal(),
    // null = the phone's alarm sound; otherwise built-in or the user's own.
    assetAudioPath: p.localAudio ? p.sound : null,
    loopAudio: p.loop,
    // The gentle lead-up only plays sound: no buzzing, no screen.
    vibrate: p.localAudio && !soft,
    androidFullScreenIntent: p.localAudio && !soft,
    warningNotificationOnKill: true,
    // Meu Quando?: a connected Bluetooth device alone, unless the level says phone too.
    preferConnectedAudioDevice: mine && !p.priority.onPhoneToo,
    // Each alarm's own volume and fades, shrunk to fit a short ring.
    volumeSettings: !p.localAudio
        ? const VolumeSettings.fixed(volume: 0, showSystemUI: false)
        : p.isLock
        ? const VolumeSettings.fixed(volume: 0.15)
        : (p.song == null ? p.loudness : p.loudness.backupForSong)
              .toVolumeSettings(p.ringSeconds),
    notificationSettings: NotificationSettings(
      title: p.title,
      body: p.body,
      // A check must be answered on the ringing screen.
      stopButton: p.gentle
          ? l10n.stop
          : (p.isCheck || p.hasTask || p.isLock ? null : l10n.stop),
    ),
    payload: p.encode(),
  );

  /// Rings once more in [RingPayload.snoozeMinutes]. Returns false when the
  /// snooze limit is reached.
  Future<bool> snooze(AlarmSettings ringing) async {
    final p = RingPayload.decode(
      ringing.payload,
      fallbackTitle: ringing.notificationSettings.title,
    );
    if (!p.canSnooze) return false;
    unawaited(Music.pause(alarmId: ringing.id));
    await Alarm.stop(ringing.id);
    _tell(AlarmHappening.snoozed, ringing);
    final next = p.snoozed();
    await set(
      stableId('snooze|${ringing.id}|${next.snoozeCount}'),
      DateTime.now().add(Duration(minutes: p.snoozeMinutes)),
      next,
    );
    return true;
  }

  /// Stops a ringing alarm. With the wake-up check on, schedules "Are you
  /// up?" in 3 minutes and returns its id, so the screen can cancel it.
  Future<int?> stop(AlarmSettings ringing) async {
    unawaited(Music.pause(alarmId: ringing.id));
    await Alarm.stop(ringing.id);
    _tell(AlarmHappening.stopped, ringing);
    return _scheduleCheck(ringing);
  }

  Future<void> cancel(int id) => Alarm.stop(id);

  static const checkDelay = Duration(minutes: 3);

  Future<int?> _scheduleCheck(AlarmSettings ringing) async {
    final p = RingPayload.decode(ringing.payload);
    if (!p.localAudio || !p.wakeCheck || p.isCheck) return null;
    final id = stableId('check|${ringing.id}');
    await set(id, DateTime.now().add(checkDelay), p.check());
    return id;
  }

  /// Stops each alarm after its ring duration, so nobody needs to touch the
  /// phone (important on Shabbat).
  ///
  /// This runs while the app process is alive, which the alarm plugin keeps
  /// going while ringing. A native stop timer that survives the app being
  /// killed is planned for milestone 2.
  void _enforceRingDuration(AlarmSet ringing) {
    for (final settings in ringing.alarms) {
      if (_stopTimers.containsKey(settings.id)) continue;
      MissedLog.rang(settings.id, settings.dateTime);
      _tell(AlarmHappening.ring, settings);
      final p = RingPayload.decode(settings.payload);
      // The real alarm takes over from its gentle lead-up.
      if (!p.gentle) {
        for (final other in ringing.alarms) {
          if (other.id != settings.id &&
              RingPayload.decode(other.payload).gentle) {
            unawaited(Alarm.stop(other.id));
          }
        }
      }
      if (p.localAudio &&
          p.song != null &&
          !p.gentle &&
          !p.shabbatSafe &&
          EmbeddedMusic.parse(p.song) == null) {
        unawaited(_playSong(settings, p));
      }
      // Auto-snooze: untouched for its set time with snoozes left, so it
      // snoozes instead of ringing on or stopping.
      final autoSnooze =
          p.localAudio && p.autoSnoozeMinutes > 0 && p.canSnooze && !p.isCheck;
      final seconds = !p.localAudio
          ? 1
          : autoSnooze && p.autoSnoozeMinutes * 60 < p.ringSeconds
          ? p.autoSnoozeMinutes * 60
          : p.ringSeconds;
      _stopTimers[settings.id] = Timer(Duration(seconds: seconds), () async {
        if (await Alarm.isRinging(settings.id)) {
          unawaited(Music.pause(alarmId: settings.id));
          if (autoSnooze && await snooze(settings)) return;
          await Alarm.stop(settings.id);
          _tell(AlarmHappening.autoStopped, settings);
          // Slept through it? The wake-up check still comes.
          if (!p.gentle) await _scheduleCheck(settings);
        }
      });
    }
    // Forget timers for alarms the user already stopped.
    final ids = ringing.alarms.map((a) => a.id).toSet();
    _stopTimers.removeWhere((id, t) {
      if (ids.contains(id)) return false;
      t.cancel();
      _musicMonitors.remove(id)?.cancel();
      unawaited(Music.pause(alarmId: id));
      return true;
    });
  }

  /// The song is the alarm: once its app is playing it, Quando's own
  /// backup sound stops. If it stays silent, the backup rings on as usual.
  Future<void> _playSong(AlarmSettings settings, RingPayload p) async {
    // The ring timer remains the owner. A successful provider only mutes the
    // local backup; it must not dismiss the card or cancel the alarm's timer.
    // The backup goes quiet right away: while the song's app opens and buffers
    // nothing else may sound. It comes back only if the song fails to start,
    // or stays silent for a long stretch (never on a brief buffering gap).
    var muted = await AlarmAudio.mute(settings.id, true);
    final ok = await Music.start(
      p.song!,
      playFor: Duration(seconds: p.ringSeconds),
      alarmId: settings.id,
    );
    if (!ok) {
      if (muted && await Alarm.isRinging(settings.id))
        await AlarmAudio.mute(settings.id, false);
      return;
    }
    if (!await Alarm.isRinging(settings.id)) {
      await Music.pause(alarmId: settings.id);
      return;
    }
    if (!muted && !(muted = await AlarmAudio.mute(settings.id, true))) {
      await Music.pause(alarmId: settings.id);
      return;
    }
    var checking = false;
    var silentTicks = 0;
    _musicMonitors[settings.id]?.cancel();
    _musicMonitors[settings.id] = Timer.periodic(const Duration(seconds: 1), (
      timer,
    ) async {
      if (checking) return;
      checking = true;
      try {
        if (!await Alarm.isRinging(settings.id)) {
          timer.cancel();
          return;
        }
        final audible = await Music.playingFor(settings.id);
        silentTicks = audible ? 0 : silentTicks + 1;
        // Only change the backup on a real change: every call resets its fade.
        if (audible && !muted) {
          muted = await AlarmAudio.mute(settings.id, true);
        } else if (!audible && muted && silentTicks >= songSilenceGrace) {
          muted = !await AlarmAudio.mute(settings.id, false);
        }
        if (!Music.owns(settings.id)) timer.cancel();
      } finally {
        checking = false;
      }
    });
  }

  /// Seconds the song may stay silent (buffering, between tracks) before the
  /// backup sound takes over.
  @visibleForTesting
  static int songSilenceGrace = 10;

  Future<void> dispose() async {
    await _ringingSub?.cancel();
    for (final t in _stopTimers.values) {
      t.cancel();
    }
    for (final t in _musicMonitors.values) {
      t.cancel();
    }
    for (final id in _stopTimers.keys) {
      unawaited(Music.pause(alarmId: id));
    }
  }
}
