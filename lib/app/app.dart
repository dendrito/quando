import 'dart:async';

import 'package:alarm/alarm.dart';
import 'package:alarm/utils/alarm_set.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/alarms/data/missed_log.dart';
import '../features/alarms/data/permissions.dart';
import '../features/alarms/ui/edit_alarm_screen.dart';
import '../features/beta/beta_log.dart';
import '../features/beta/beta_ui.dart';
import '../features/busy/ui/busy_screen.dart';
import '../features/weather_alarms/data/weather_alarm_providers.dart';
import '../features/weather_alarms/data/weather_background.dart';
import '../features/weather_alarms/ui/weather_alarms_screen.dart';
import '../features/share/share_channel.dart';
import '../features/home/domain/sky.dart';
import '../features/widget/home_widget.dart';
import '../features/share/ui/share_card_screen.dart';
import '../features/sounds/domain/sound.dart';
import '../features/calendar/ui/calendar_rule_screen.dart';
import '../features/calendar/ui/calendar_screen.dart';
import '../features/calendar/data/calendar_background.dart';
import '../features/calendar/data/calendar_watch.dart';
import '../features/home/ui/home_screen.dart';
import '../features/integrations/ui/integrations_screen.dart';
import '../features/home/ui/settings_screen.dart';
import '../features/settings/ui/first_run_screen.dart';
import '../features/lock/ui/lock_gate.dart';
import '../features/lock/ui/lock_screen.dart';
import '../features/ringing/ring_payload.dart';
import '../features/ringing/ring_screen.dart';
import '../features/rules/ui/preset_screen.dart';
import '../features/shabbat/ui/shabbat_screen.dart';
import '../features/shabbat/ui/zemanim_screen.dart';
import '../features/sync/sync_service.dart';
import '../features/timers/ui/timers_screen.dart';
import '../features/sounds/ui/sounds_screen.dart';
import '../features/ready/ready_screen.dart';
import '../core/util/platform.dart';
import '../l10n/l10n.dart';
import 'edition.dart';
import 'providers.dart';
import 'theme.dart';

final _navigatorKey = GlobalKey<NavigatorState>();

final _messenger = GlobalKey<ScaffoldMessengerState>();

final _router = GoRouter(
  navigatorKey: _navigatorKey,
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const FirstRunGate(child: HomeScreen()),
    ),
    GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen()),
    GoRoute(path: '/calendar', builder: (context, state) => const CalendarScreen()),
    GoRoute(path: '/lock', builder: (context, state) => const LockScreen()),
    GoRoute(
      path: '/timers',
      builder: (context, state) =>
          TimersScreen(initialTab: int.tryParse(state.uri.queryParameters['tab'] ?? '') ?? 0),
    ),
    GoRoute(path: '/sounds', builder: (context, state) => const SoundsScreen()),
    GoRoute(path: '/connections', builder: (context, state) => const IntegrationsScreen()),
    GoRoute(path: '/ready', builder: (context, state) => const ReadyScreen()),
    GoRoute(path: '/busy', builder: (context, state) => const BusyScreen()),
    GoRoute(path: '/weather-alarms', builder: (context, state) => const WeatherAlarmsScreen()),
    GoRoute(path: '/share', builder: (context, state) => const ShareCardScreen()),
    GoRoute(
      path: '/calendar/rule/:id',
      builder: (context, state) =>
          CalendarRuleScreen(id: state.pathParameters['id']!, timesQuery: state.uri.queryParameters['times']),
    ),
    GoRoute(path: '/shabbat', builder: (context, state) => const ShabbatScreen()),
    GoRoute(path: '/zemanim', builder: (context, state) => const ZemanimScreen()),
    GoRoute(
      path: '/preset/:id',
      builder: (context, state) => PresetScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/alarm/:id',
      builder: (context, state) => EditAlarmScreen(id: state.pathParameters['id']!),
    ),
  ],
);

class QuandoApp extends ConsumerStatefulWidget {
  const QuandoApp({super.key});

  @override
  ConsumerState<QuandoApp> createState() => _QuandoAppState();
}

class _QuandoAppState extends ConsumerState<QuandoApp> with WidgetsBindingObserver {
  StreamSubscription<AlarmSet>? _ringingSub;
  final _shown = <int>{};
  Timer? _syncTimer;

  /// Calendar alarms follow the calendar while the app is open.
  late final _calendarWatch = CalendarWatch(
    onChange: () => ref.read(calendarProvider.notifier).refresh(),
    // The 15-minute background check: also plan again from the real time now,
    // so a daily alarm keeps its place in the 7-day window.
    onBackground: () async {
      ref.invalidate(clockProvider);
      await ref.read(calendarProvider.notifier).refresh();
      await _sync();
    },
  );

  @override
  void initState() {
    super.initState();
    if (supportsLocalAlarms) {
      WidgetsBinding.instance.addObserver(this);
      _calendarWatch.start();
      _listen();
      // Keep the phone's alarms in step with the plan, whatever changes it.
      ref.listenManual(planProvider, (_, _) => _scheduleSync());
      ref.listenManual(payloadForProvider, (_, _) => _scheduleSync());
      ref.listenManual(busyWindowsProvider, (_, _) => _scheduleSync());
      ref.listenManual(busySettingsProvider, (_, _) => _scheduleSync());
      ref.listenManual(weatherAlertsProvider, (_, _) => _scheduleSync());
      ref.listenManual(weatherPlaceProvider, (_, _) => ref.read(weatherAlertsProvider.notifier).refresh());
      ref.listenManual(
        weatherAlarmSettingsProvider,
        (_, _) => ref.read(weatherAlertsProvider.notifier).refresh(),
      );
      // New calendar rules may reach further ahead: read events again.
      ref.listenManual(calendarRulesProvider, (_, next) {
        ref.read(calendarProvider.notifier).refresh();
        if (isAndroid) CalendarBackground.schedule();
      });
      // Signed in to sync: pick up where it left off.
      ref.read(syncProvider);
      _start();
    }
    // Share to Quando?: a song link shared from another app.
    if (isAndroid) {
      ShareChannel.onShared(_songShared);
      ShareChannel.sharedText().then((t) {
        if (t != null) _songShared(t);
      });
    }
  }

  /// Saves a shared song link as an alarm sound. At ring time it opens in
  /// its own app, with a built-in sound as the backup.
  void _songShared(String text) {
    final link = songLinkIn(text);
    if (link == null) {
      _messenger.currentState?.showSnackBar(SnackBar(content: Text(l10n.notALink)));
      return;
    }
    final sounds = ref.read(soundsProvider.notifier);
    if (ref.read(soundsProvider).any((s) => s.link == link)) {
      _router.push('/sounds');
      return;
    }
    final sound = AlarmSound(
      id: 'link.${DateTime.now().millisecondsSinceEpoch}',
      name: '',
      path: AlarmSound.builtIns[1].path,
      link: link,
      plays: true,
    );
    final named = sound.rename(l10n.songOn(sound.linkApp ?? l10n.theWeb));
    sounds.add(named);
    _router.push('/sounds');
    _messenger.currentState?.showSnackBar(SnackBar(content: Text(l10n.songSaved(named.name))));
  }

  Future<void> _start() async {
    BetaLog.opened();
    await ensureAlarmPermissions();
    ref.invalidate(readinessProvider);
    await ref.read(calendarProvider.notifier).refresh();
    // The fix runs alongside: alarms are set without waiting for GPS, and a new
    // weather place refreshes the forecast by itself.
    unawaited(_locationFix());
    await ref.read(weatherAlertsProvider.notifier).refresh();
    if (isAndroid) await WeatherBackground.schedule(ref.read(weatherAlarmSettingsProvider).active);
    await _sync();
    // Android: plan again in the background (every 15 minutes, after a restart,
    // an update or a time zone change), also for a user who never opens
    // Quando? and has no calendar alarms: the plan only reaches a week ahead.
    if (isAndroid) unawaited(CalendarBackground.schedule());
  }

  void _scheduleSync() {
    _syncTimer?.cancel();
    _syncTimer = Timer(const Duration(seconds: 1), _sync);
  }

  Future<void> _sync() async {
    try {
      final plan = ref.read(planProvider);
      await ref.read(registrarProvider).sync(plan, ref.read(payloadForProvider));
      // Real alarms only: not gentle lead-ups, locks or silent reminders.
      MissedLog.remember([
        for (final a in plan)
          if (a.delivery.localAudio && a.ruleId != 'lock' && !a.ruleId.startsWith('gentle.'))
            (id: a.id, at: a.at),
      ], ref.read(clockProvider)());
    } catch (e) {
      debugPrint('Quando?: could not set alarms: $e');
    }
    // Matai? has no notification listener and no Busy mode (fewer permissions).
    if (isAndroid && !kodesh) {
      try {
        await ref
            .read(loudNotificationsProvider)
            .publish(
              now: DateTime.now(),
              plan: ref.read(planProvider),
              payloadFor: ref.read(payloadForProvider),
              quiet: ref.read(shabbatInUseProvider) ? ref.read(periodsProvider) : const [],
            );
      } catch (e) {
        debugPrint('Quando?: could not prepare loud calendar notifications: $e');
      }
      try {
        final busy = ref.read(busySettingsProvider);
        await ref
            .read(busyModeProvider)
            .publish(
              settings: busy,
              windows: ref.read(busyWindowsProvider),
              replyText: busy.replyText.trim().isEmpty
                  ? l10n.busyReplyDefault('{until}')
                  : busy.replyText.trim(),
              holy: ref.read(shabbatInUseProvider) ? ref.read(periodsProvider) : const [],
            );
      } catch (e) {
        debugPrint('Quando?: could not prepare Busy mode: $e');
      }
    }
    if (isAndroid) {
      try {
        final now = DateTime.now();
        final place = ref.read(skyPlaceProvider);
        final sky = place == null ? null : SkyDay.of(place, now);
        await HomeWidget(ref.read(prefsProvider)).publish(
          plan: ref.read(planProvider),
          sunrise: sky?.sunrise,
          sunset: sky?.sunset,
          label: l10n.nextAlarmHeading,
          none: l10n.noAlarmsThisWeek,
        );
      } catch (e) {
        debugPrint('Quando?: could not update the widget: $e');
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Back after a while: plan again from the real time now.
    if (state == AppLifecycleState.resumed) {
      BetaLog.opened();
      final ctx = _navigatorKey.currentContext;
      if (ctx != null && BetaLog.surveyDue()) unawaited(askBetaSurvey(ctx));
      ref.invalidate(clockProvider);
      ref.read(calendarProvider.notifier).refresh();
      _locationFix().then((_) => ref.read(weatherAlertsProvider.notifier).refresh());
      _calendarWatch.start();
    } else if (state == AppLifecycleState.paused) {
      _calendarWatch.stop();
    }
  }

  /// One fresh position for every place that follows the phone: Shabbat
  /// (unless a city was picked by hand), the sky (unless a city was picked for
  /// it) and the weather (when in use and not picked by hand).
  Future<void> _locationFix() async {
    final display = ref.read(homeDisplayProvider);
    final sky = !display.skyUseShabbat && ref.read(skyLocationProvider) == null;
    final weather = ref.read(weatherAlarmSettingsProvider).active || display.weather;
    unawaited(ref.read(placeProvider.notifier).refreshPrecise());
    if (weather) await ref.read(weatherLocationProvider.notifier).refreshPrecise();
    if (sky) {
      try {
        await ref.read(hereProvider.notifier).refresh();
      } catch (e) {
        debugPrint('Quando?: no location for the sky: $e');
      }
    }
  }

  Future<void> _listen() async {
    await ref.read(registrarProvider).init();
    // Seeded stream: also fires when the phone opens the app for an alarm.
    _ringingSub = Alarm.ringing.listen((set) {
      final ids = set.alarms.map((a) => a.id).toSet();
      _shown.removeWhere((id) => !ids.contains(id));
      for (final alarm in set.alarms) {
        if (!_shown.add(alarm.id)) continue;
        if (RingPayload.decode(alarm.payload).isLock) {
          // Its only job was to open Quando; the lock screen takes over.
          Alarm.stop(alarm.id);
        } else if (RingPayload.decode(alarm.payload).localAudio) {
          _showRinging(alarm);
        }
      }
    });
  }

  void _showRinging(AlarmSettings alarm) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigatorKey.currentState?.push(
        MaterialPageRoute<void>(fullscreenDialog: true, builder: (_) => RingScreen(alarm: alarm)),
      );
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _calendarWatch.stop();
    _syncTimer?.cancel();
    _ringingSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final language = ref.watch(languageProvider);
    final choice = ref.watch(themeChoiceProvider);
    final light = switch (choice) {
      ThemeChoice.light => true,
      ThemeChoice.dark => false,
      ThemeChoice.auto => MediaQuery.platformBrightnessOf(context) == Brightness.light,
    };
    return MaterialApp.router(
      onGenerateTitle: (_) => appTitle,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(light: light),
      routerConfig: _router,
      scaffoldMessengerKey: _messenger,
      locale: language == null ? null : localeFromTag(language),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: (wanted, _) {
        final locale = useLocale(wanted ?? const []);
        // Words already made in the old language are made again.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) ref.read(localeProvider.notifier).changed(locale);
        });
        return locale;
      },
      // A new language rebuilds every screen with the new words.
      builder: (context, child) => KeyedSubtree(
        key: ValueKey((Localizations.localeOf(context), light)),
        child: LockGate(child: child!),
      ),
    );
  }
}
