import 'package:kosher_dart/kosher_dart.dart' show JewishCalendar;

import '../core/util/local_time.dart';

import 'dart:convert';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/geo/offline_cities.dart';
import '../core/scheduler/scheduler.dart';
import '../core/util/format.dart';
import '../core/util/platform.dart';
import '../features/alarms/data/alarm_registrar.dart';
import '../features/settings/domain/quick_setups.dart';
import '../features/alarms/domain/user_alarm.dart';
import '../features/beta/beta_log.dart';
import '../features/calendar/data/calendar_reader.dart';
import '../features/calendar/data/google_calendar.dart';
import '../features/calendar/data/loud_notifications.dart';
import '../features/busy/data/busy_mode.dart';
import '../features/busy/domain/busy.dart';
import '../features/calendar/data/mac_calendar_reader.dart';
import '../features/calendar/domain/calendar_rule.dart';
import '../features/calendar/domain/calendar_sync.dart';
import '../features/events/domain/event.dart';
import '../features/events/domain/sun_times.dart';
import '../features/integrations/data/sender.dart';
import '../features/integrations/data/tuya_client.dart';
import '../features/integrations/data/tuya_scene_cache.dart';
import '../features/integrations/domain/tuya.dart';
import '../features/rules/domain/alarm_priority.dart';
import '../features/rules/domain/reminder_delivery.dart';
import '../features/integrations/domain/integrations.dart';
import '../features/lock/domain/lock.dart';
import '../features/lock/domain/shabbat_calendar.dart';
import '../features/quotes/data/quote_bank.dart';
import '../features/quotes/domain/quote.dart';
import '../features/ringing/ring_payload.dart';
import '../features/rules/domain/alarm_rule.dart';
import '../features/rules/domain/presets.dart';
import '../features/settings/domain/alarm_options.dart';
import '../features/sounds/domain/sound.dart';
import '../features/shabbat/domain/jewish_times.dart';
import '../features/shabbat/domain/place.dart';
import '../features/shabbat/domain/zemanim.dart';
import '../features/shabbat/ui/city_picker.dart'
    show LocationFailure, LocationProblem, locationLookupProvider;
import '../features/weather_alarms/data/weather_alarm_alarms.dart';
import '../features/weather_alarms/data/weather_alarm_providers.dart';
import '../features/shabbat/domain/preparation.dart';
import '../features/home/domain/home_display.dart';
import '../features/settings/domain/ui_level.dart';
import '../features/home/domain/zone_places.dart';

import 'edition.dart';

import 'package:quando/l10n/l10n.dart';

/// The current time. Overridden in tests.
final clockProvider = Provider<DateTime Function()>(
  (ref) =>
      () => DateTime.now().toUtc(),
);

/// Settings storage. Loaded in main() and overridden there, so reads are
/// synchronous everywhere else.
final prefsProvider = Provider<SharedPreferences>(
  (ref) => throw StateError('prefsProvider must be overridden in main()'),
);

class HomeDisplayNotifier extends Notifier<HomeDisplay> {
  @override
  HomeDisplay build() {
    try {
      final prefs = ref.read(prefsProvider);
      var d = HomeDisplay.fromJson(
        jsonDecode(prefs.getString('home.display') ?? '{}') as Map<String, dynamic>,
        parashaDefault: jewishHome,
      );
      // Once: sun, moon, moon phase and weather became the default, so switch them on for people who had
      // them off only because that used to be the default.
      if (prefs.getBool('home.display.allOn') != true) {
        prefs.setBool('home.display.allOn', true);
        d = d.copyWith(night: true, moon: true, moonDetails: true, weather: true);
        prefs.setString('home.display', jsonEncode(d.toJson()));
      }
      return d;
    } catch (_) {
      return HomeDisplay(parasha: jewishHome);
    }
  }

  Future<void> set(HomeDisplay value) async {
    state = value;
    await ref.read(prefsProvider).setString('home.display', jsonEncode(value.toJson()));
  }
}

final homeDisplayProvider = NotifierProvider<HomeDisplayNotifier, HomeDisplay>(HomeDisplayNotifier.new);

// ---- Theme: the phone's, Dark or Light ----

enum ThemeChoice { auto, dark, light }

class ThemeChoiceNotifier extends Notifier<ThemeChoice> {
  static const key = 'ui.theme';

  @override
  ThemeChoice build() =>
      ThemeChoice.values.where((t) => t.name == ref.read(prefsProvider).getString(key)).firstOrNull ??
      ThemeChoice.auto;

  void set(ThemeChoice choice) {
    ref.read(prefsProvider).setString(key, choice.name);
    state = choice;
  }
}

final themeChoiceProvider = NotifierProvider<ThemeChoiceNotifier, ThemeChoice>(ThemeChoiceNotifier.new);

// ---- Simple or Everything ----

class UiLevelNotifier extends Notifier<UiLevel> {
  @override
  UiLevel build() => UiLevelStore.read(ref.read(prefsProvider));

  void set(UiLevel level) {
    ref.read(prefsProvider).setString(UiLevelStore.levelKey, level.name);
    state = level;
  }
}

final uiLevelProvider = NotifierProvider<UiLevelNotifier, UiLevel>(UiLevelNotifier.new);

/// True on a brand-new install until its one question is answered.
class FirstRunNotifier extends Notifier<bool> {
  @override
  bool build() => UiLevelStore.pending(ref.read(prefsProvider));

  /// New installs start with "Morning that works" (wake-up check on, snooze
  /// once), the setup most people need.
  void answer(UiLevel level) {
    ref.read(uiLevelProvider.notifier).set(level);
    ref.read(alarmOptionsProvider.notifier).update(morningApplied);
    state = false;
  }
}

final firstRunProvider = NotifierProvider<FirstRunNotifier, bool>(FirstRunNotifier.new);

// ---- Language ----

/// The language chosen in Settings, e.g. `pt` or `zh_Hant`. null = the phone's.
class LanguageNotifier extends Notifier<String?> {
  SharedPreferences get _prefs => ref.read(prefsProvider);

  @override
  String? build() => _prefs.getString('language');

  void set(String? tag) {
    tag == null ? _prefs.remove('language') : _prefs.setString('language', tag);
    state = tag;
  }
}

final languageProvider = NotifierProvider<LanguageNotifier, String?>(LanguageNotifier.new);

/// The language Quando speaks right now. Anything that builds words
/// (event titles, preset names, alarm bodies) watches it, so all of it
/// is made again in the new language when it changes.
class LocaleNotifier extends Notifier<Locale> {
  @override
  Locale build() => currentLocale;

  void changed(Locale l) {
    if (l != state) state = l;
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(LocaleNotifier.new);

// ---- Quotes about time ----

/// Which kinds of quotes the home screen shows. Empty = none.
class QuoteSourcesNotifier extends Notifier<Set<QuoteSource>> {
  SharedPreferences get _prefs => ref.read(prefsProvider);

  @override
  Set<QuoteSource> build() {
    final saved = _prefs.getStringList('quoteSources');
    final offered = kodesh ? jewishSources : QuoteSource.values.toSet();
    // Nothing saved yet, or only names from an older version: show them all.
    if (saved == null || (saved.isNotEmpty && !offered.any((s) => saved.contains(s.name)))) return offered;
    return {
      for (final s in offered)
        if (saved.contains(s.name)) s,
    };
  }

  void toggle(QuoteSource s, bool on) {
    state = on ? {...state, s} : ({...state}..remove(s));
    _prefs.setStringList('quoteSources', [for (final x in state) x.name]);
  }
}

final quoteSourcesProvider = NotifierProvider<QuoteSourcesNotifier, Set<QuoteSource>>(
  QuoteSourcesNotifier.new,
);

/// Extra quotes the user opted into: Carnaval, near me. Off by default.
class QuoteOccasionsNotifier extends Notifier<Set<QuoteOccasion>> {
  SharedPreferences get _prefs => ref.read(prefsProvider);

  @override
  Set<QuoteOccasion> build() {
    if (kodesh) return const {};
    final saved = _prefs.getStringList('quoteOccasions') ?? const [];
    return {
      for (final o in QuoteOccasion.values)
        if (saved.contains(o.name)) o,
    };
  }

  void toggle(QuoteOccasion o, bool on) {
    state = on ? {...state, o} : ({...state}..remove(o));
    _prefs.setStringList('quoteOccasions', [for (final x in state) x.name]);
  }
}

final quoteOccasionsProvider = NotifierProvider<QuoteOccasionsNotifier, Set<QuoteOccasion>>(
  QuoteOccasionsNotifier.new,
);

/// Where the user is, for "Near me" quotes.
final quotePlacesProvider = Provider<Set<String>>(
  // A place named with its district ("Santa Teresa, Rio de Janeiro") counts as its city.
  (ref) => placeTags(ref.watch(homeZoneProvider), city: ref.watch(placeProvider).name.split(', ').last),
);

/// Every quote for the language in use.
final quotesProvider = Provider<List<Quote>>((ref) {
  final l = ref.watch(localeProvider);
  final key = l.languageCode == 'zh' && l.scriptCode == 'Hant' ? 'zh_Hant' : l.languageCode;
  final all = quoteBank[key] ?? quoteBank['en']!;
  return kodesh
      ? [
          for (final q in all)
            if (q.isJewish) q,
        ]
      : all;
});

// ---- Time zones ----

/// The phone's own zone, e.g. `America/Sao_Paulo`. Read in main(); null in
/// tests and when it can't be read.
final deviceZoneProvider = Provider<String?>((ref) => null);

class TimeZones {
  const TimeZones({this.fixed, this.clocks = const []});

  /// null = follow the phone.
  final String? fixed;

  /// Extra world clocks on the home screen.
  final List<String> clocks;
}

class TimeZonesNotifier extends Notifier<TimeZones> {
  SharedPreferences get _prefs => ref.read(prefsProvider);

  /// Set when the fixed zone was picked on this device. Older builds synced
  /// the pick to every device, so a laptop could end up on another
  /// device's zone (Detroit on a Mac in São Paulo).
  static const pickedHereKey = 'zone.pickedHere';

  @override
  TimeZones build() {
    // By default Quando? follows where the device is. A zone that arrived
    // from another device is dropped; only one picked here stays.
    if (_prefs.containsKey('zone.fixed') && _prefs.getBool(pickedHereKey) != true) {
      _prefs.remove('zone.fixed');
    }
    return TimeZones(
      fixed: _prefs.getString('zone.fixed'),
      clocks: _prefs.getStringList('zone.clocks') ?? const [],
    );
  }

  void followPhone() {
    _prefs.remove('zone.fixed');
    _prefs.remove(pickedHereKey);
    state = TimeZones(clocks: state.clocks);
  }

  void setFixed(String zone) {
    _prefs.setString('zone.fixed', zone);
    _prefs.setBool(pickedHereKey, true);
    state = TimeZones(fixed: zone, clocks: state.clocks);
  }

  void addClock(String zone) {
    if (state.clocks.contains(zone)) return;
    _setClocks([...state.clocks, zone]);
  }

  void removeClock(String zone) => _setClocks([
    for (final z in state.clocks)
      if (z != zone) z,
  ]);

  void _setClocks(List<String> clocks) {
    _prefs.setStringList('zone.clocks', clocks);
    state = TimeZones(fixed: state.fixed, clocks: clocks);
  }
}

final timeZonesProvider = NotifierProvider<TimeZonesNotifier, TimeZones>(TimeZonesNotifier.new);

/// The zone Quando shows times in and sets everyday alarms in: the one you
/// picked on this device, else the device's own (which follows where you
/// are), else your Shabbat city's.
final homeZoneProvider = Provider<String>(
  (ref) =>
      ref.watch(timeZonesProvider).fixed ??
      ref.watch(deviceZoneProvider) ??
      ref.watch(placeProvider).timeZone,
);

/// Sky-only coordinates are local to this device and never change Shabbat
/// customs or the timezone used to schedule alarms.
class SkyLocationNotifier extends Notifier<Place?> {
  @override
  Place? build() {
    try {
      final raw = ref.read(prefsProvider).getString('sky.place.local');
      return raw == null ? null : Place.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  void set(Place place) {
    state = place;
    ref.read(prefsProvider).setString('sky.place.local', jsonEncode(place.toJson()));
  }

  /// Back to following the phone.
  void clear() {
    state = null;
    ref.read(prefsProvider).remove('sky.place.local');
  }
}

final skyLocationProvider = NotifierProvider<SkyLocationNotifier, Place?>(SkyLocationNotifier.new);

/// Where the phone is: its last automatic fix, named offline from the bundled
/// city list. One fix serves every place that follows the phone (Shabbat, sky
/// and weather), so they never ask for location at the same moment. Stays on
/// this device and is never synced.
class HereNotifier extends Notifier<Place?> {
  static const key = 'here.place';
  DateTime? _lastFix;
  Future<Place>? _pending;

  @override
  Place? build() {
    try {
      final raw = ref.read(prefsProvider).getString(key);
      return raw == null ? null : Place.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  static const allowedKey = 'here.allowed';

  /// Matai? never asks for the phone's position on its own: only after the
  /// person taps "Use my location" once. Quando? follows the phone.
  bool get allowed => ref.read(prefsProvider).getBool(allowedKey) ?? !kodesh;

  /// Stops using the phone's position until "Use my location" is tapped again.
  Future<void> stop() async {
    final p = ref.read(prefsProvider);
    await p.setBool(allowedKey, false);
    await p.remove(key);
    _lastFix = null;
    state = null;
  }

  /// A fresh fix, at most every 20 minutes unless [force]. Throws a
  /// [LocationFailure] when there is none. [force] is a person's own tap, so
  /// it also allows the phone's position from then on.
  Future<Place> refresh({bool force = false}) {
    if (force && !allowed) ref.read(prefsProvider).setBool(allowedKey, true);
    if (!force && !allowed) return Future.error(const LocationFailure(LocationProblem.denied));
    final here = state, last = _lastFix;
    if (!force &&
        here != null &&
        last != null &&
        DateTime.now().difference(last) < const Duration(minutes: 20)) {
      return Future.value(here);
    }
    return _pending ??= _fix().whenComplete(() => _pending = null);
  }

  Future<Place> _fix() async {
    final point = await ref.read(locationLookupProvider).current();
    final name = await OfflineCities.nearest(point.latitude, point.longitude);
    final place = Place(
      name: name ?? l10n.currentLocation,
      latitude: point.latitude,
      longitude: point.longitude,
      timeZone: ref.read(deviceZoneProvider) ?? ref.read(homeZoneProvider),
    );
    _lastFix = DateTime.now();
    state = place;
    await ref.read(prefsProvider).setString(key, jsonEncode(place.toJson()));
    return place;
  }
}

final hereProvider = NotifierProvider<HereNotifier, Place?>(HereNotifier.new);

/// Where the sun and moon are for: the Shabbat city when chosen for the sky,
/// else a city picked for the sky, else the phone's own position, else the
/// time zone's city until a fix arrives.
final skyPlaceProvider = Provider<Place?>((ref) {
  if (ref.watch(homeDisplayProvider).skyUseShabbat) return ref.watch(placeProvider);
  final zone = ref.watch(homeZoneProvider);
  final saved = ref.watch(skyLocationProvider);
  if (saved != null) return saved;
  final here = ref.watch(hereProvider);
  if (here != null) return here;
  // Prefer the catalog's named timezone city, never an unrelated city that
  // merely shares an offset. Fixed-offset zones have no geographic location.
  return ZonePlaces.forZone(zone);
});

/// Where sunrise and sunset alarms are for: the same place as the sky card,
/// never the Shabbat city alone (which may be another city on purpose).
final sunPlaceProvider = Provider<Place>((ref) => ref.watch(skyPlaceProvider) ?? ref.watch(placeProvider));

/// Where the weather is for. Separate from the Shabbat place and the sky:
/// by default the phone's precise position, or a city picked by hand.
class WeatherLocationNotifier extends Notifier<Place?> {
  SharedPreferences get _prefs => ref.read(prefsProvider);

  /// True when a city was picked by hand, so the phone's position is not used.
  bool get manual => _prefs.getBool('weather.place.manual') ?? false;

  @override
  Place? build() {
    try {
      final raw = _prefs.getString('weather.place');
      return raw == null ? null : Place.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  void _store(Place place, {required bool manual}) {
    state = place;
    _prefs
      ..setString('weather.place', jsonEncode(place.toJson()))
      ..setBool('weather.place.manual', manual);
  }

  void setManual(Place place) => _store(place, manual: true);

  /// Back to the phone's position.
  void useDevice() {
    _prefs
      ..remove('weather.place')
      ..remove('weather.place.manual');
    state = null;
  }

  /// A fresh GPS fix, unless a city was picked by hand. Throws a
  /// [LocationFailure] when there is none; [quiet] callers ignore it.
  Future<void> refreshPrecise({bool force = false}) async {
    if (manual) return;
    try {
      _store(await ref.read(hereProvider.notifier).refresh(force: force), manual: false);
    } catch (e) {
      if (force) rethrow;
      debugPrint('Quando?: no precise weather location: $e');
    }
  }
}

final weatherLocationProvider = NotifierProvider<WeatherLocationNotifier, Place?>(
  WeatherLocationNotifier.new,
);

/// The place weather is read for: the precise or chosen weather location,
/// else the sky's place until a fix arrives. Never the Shabbat setting alone.
final weatherPlaceProvider = Provider<Place?>((ref) {
  final own = ref.watch(weatherLocationProvider);
  if (own != null) return own;
  final zone = ref.watch(homeZoneProvider);
  return ref.watch(hereProvider) ?? ref.watch(skyLocationProvider) ?? ZonePlaces.forZone(zone);
});

class PlaceNotifier extends Notifier<Place> {
  SharedPreferences get _prefs => ref.read(prefsProvider);

  @override
  Place build() {
    final name = _prefs.getString('place.name');
    final base = Places.all.firstWhere((p) => p.name == name, orElse: () => Places.jerusalem);
    try {
      final raw = _prefs.getString('place.local');
      if (raw != null) return Place.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      // Preserve the saved catalog city if a local location is invalid.
    }
    return base.copyWith(
      inIsrael: _prefs.getBool('place.inIsrael'),
      candleLightingMinutes: _prefs.getInt('place.candleMinutes'),
    );
  }

  /// True when a city was picked by hand, so the phone's position is not used.
  bool get manual => _prefs.getBool('place.manual') ?? false;

  /// Follows the phone's position unless a city was picked by hand.
  Future<void> refreshPrecise() async {
    if (manual) return;
    try {
      final fix = await ref.read(hereProvider.notifier).refresh();
      final device = ref.read(deviceZoneProvider);
      if (device == null) return;
      final here = state;
      if ((here.latitude - fix.latitude).abs() < .02 && (here.longitude - fix.longitude).abs() < .02) {
        // Same spot: keep its settings, but replace a bare "Current location"
        // with the city's name.
        if (_prefs.containsKey('place.local') && here.name != fix.name) setLocal(here.renamed(fix.name));
        return;
      }
      setLocal(
        Place(
          name: fix.name,
          latitude: fix.latitude,
          longitude: fix.longitude,
          timeZone: device,
          inIsrael: device == 'Asia/Jerusalem',
          candleLightingMinutes: candleMinutesFor(fix, device),
        ),
      );
    } catch (e) {
      debugPrint('Quando?: no precise Shabbat location: $e');
    }
  }

  /// Keep a custom the person chose only while they stay in the same
  /// timezone; a new place gets that place's common custom.
  int candleMinutesFor(Place fix, String zone) =>
      (_prefs.getBool('place.candleChosen') ?? false) && state.timeZone == zone
      ? state.candleLightingMinutes
      : Places.candleMinutesAt(fix.latitude, fix.longitude);

  void set(Place place) {
    state = place;
    _prefs.setBool('place.manual', true);
    // Matai?: a city picked by name means the phone's position is not used.
    if (kodesh) ref.read(hereProvider.notifier).stop();
    _prefs.remove('place.candleChosen');
    // A city from the offline list isn't in the catalog: keep its details here.
    if (Places.all.any((p) => p.name == place.name && p.timeZone == place.timeZone)) {
      _prefs.remove('place.local');
    } else {
      _prefs.setString('place.local', jsonEncode(place.toJson()));
    }
    _prefs
      ..setString('place.name', place.name)
      ..remove('place.inIsrael')
      ..remove('place.candleMinutes');
  }

  /// Coordinates from location services stay on this device.
  void setLocal(Place place) {
    state = place;
    _prefs.remove('place.manual');
    _prefs.setString('place.local', jsonEncode(place.toJson()));
  }

  void setInIsrael(bool value) {
    state = state.copyWith(inIsrael: value);
    if (_prefs.containsKey('place.local')) {
      _prefs.setString('place.local', jsonEncode(state.toJson()));
    } else {
      _prefs.setBool('place.inIsrael', value);
    }
  }

  void setCandleMinutes(int minutes) {
    state = state.copyWith(candleLightingMinutes: minutes);
    _prefs.setBool('place.candleChosen', true);
    if (_prefs.containsKey('place.local')) {
      _prefs.setString('place.local', jsonEncode(state.toJson()));
    } else {
      _prefs.setInt('place.candleMinutes', minutes);
    }
  }
}

final placeProvider = NotifierProvider<PlaceNotifier, Place>(PlaceNotifier.new);

class PreparationNotifier extends Notifier<Preparation> {
  @override
  Preparation build() {
    try {
      return Preparation.fromJson(
        jsonDecode(ref.read(prefsProvider).getString('shabbat.preparation') ?? '{}') as Map<String, dynamic>,
      );
    } catch (_) {
      return const Preparation();
    }
  }

  void setEnabled(bool enabled) => _save(Preparation(enabled: enabled, skipUntil: state.skipUntil));
  void skipUntil(DateTime? until) => _save(Preparation(enabled: state.enabled, skipUntil: until));
  void _save(Preparation value) {
    state = value;
    ref.read(prefsProvider).setString('shabbat.preparation', jsonEncode(value.toJson()));
  }
}

final preparationProvider = NotifierProvider<PreparationNotifier, Preparation>(PreparationNotifier.new);

class HavdalahNotifier extends Notifier<HavdalahOpinion> {
  @override
  HavdalahOpinion build() {
    final name = ref.read(prefsProvider).getString('havdalah');
    return HavdalahOpinion.values.firstWhere(
      (h) => h.name == name,
      // Matai? and Meu Quando? start on S&P London (KosherJava, 16 min, 7°+5).
      orElse: () => jewishHome ? HavdalahOpinion.sephardiLondon : HavdalahOpinion.geonim,
    );
  }

  void set(HavdalahOpinion value) {
    state = value;
    ref.read(prefsProvider).setString('havdalah', value.name);
  }
}

final havdalahProvider = NotifierProvider<HavdalahNotifier, HavdalahOpinion>(HavdalahNotifier.new);

/// Two switches: alarms for ordinary Shabbatot, and for festivals (Yom Tov).
/// A festival that falls on or next to Shabbat is one period, rings once, and
/// follows the Shabbat switch.
class _SwitchNotifier extends Notifier<bool> {
  _SwitchNotifier(this.key);
  final String key;

  @override
  bool build() => ref.read(prefsProvider).getBool(key) ?? true;

  void set(bool value) {
    state = value;
    ref.read(prefsProvider).setBool(key, value);
  }
}

final festivalAlarmsProvider = NotifierProvider<_SwitchNotifier, bool>(
  () => _SwitchNotifier('alarms.festivals'),
);
final shabbatAlarmsProvider = NotifierProvider<_SwitchNotifier, bool>(
  () => _SwitchNotifier('alarms.shabbat'),
);

/// A festival, or Shabbat with a festival: more than one night, or no Saturday.
bool periodHasFestival(HolyPeriod p, String zone) => !periodHasShabbat(p, zone) || p.names.length > 1;

/// Shabbat that falls in Chanukah: its Saturday is a day of Chanukah.
bool periodIsShabbatChanukah(HolyPeriod p, String zone) {
  final start = inZone(p.start, zone);
  final end = inZone(p.end, zone);
  for (
    var d = DateTime.utc(start.year, start.month, start.day);
    !d.isAfter(DateTime.utc(end.year, end.month, end.day));
    d = d.add(const Duration(days: 1))
  ) {
    if (d.weekday == DateTime.saturday) {
      return JewishCalendar.fromDateTime(DateTime(d.year, d.month, d.day)).getYomTovIndex() ==
          JewishCalendar.CHANUKAH;
    }
  }
  return false;
}

/// Meu Quando?: the candle-lighting greeting of a festival (or Shabbat with a
/// festival) is "Shabbat shalom, chag sameach", not the plain Shabbat one.
ScheduledAlarm _festivalVoice(ScheduledAlarm a, List<HolyPeriod> periods, String zone) {
  if (!mine || !AlarmSound.mineVoicesBundled) return a;
  if (a.soundId != 'mine.shabat' || a.offset != Duration.zero) return a;
  final p = periods.where((p) => !a.at.isBefore(p.start) && !a.at.isAfter(p.end)).firstOrNull;
  if (p == null) return a;
  if (periodIsShabbatChanukah(p, zone)) return a.withSound('mine.chanukah');
  if (!periodHasFestival(p, zone)) return a;
  return a.withSound('mine.chag');
}

/// Meu Quando? Chanukah lights. The voice clips all open with "Shabbat shalom",
/// so only Friday's lights (the night Shabbat comes in) get the Chanukah one.
/// Saturday night's lights fall at Havdalah: no countdown, which would ring
/// during Shabbat and sound like a second Havdalah.
ScheduledAlarm? chanukahVoice(ScheduledAlarm a) {
  const prefix = 'jewish.chanukah.';
  if (!a.eventId.startsWith(prefix)) return a;
  final d = a.eventId.substring(prefix.length).split('-').map(int.parse).toList();
  final weekday = DateTime.utc(d[0], d[1], d[2]).weekday;
  if (weekday == DateTime.saturday) return a.offset.isNegative ? null : a;
  if (!mine || !AlarmSound.mineVoicesBundled) return a;
  if (weekday == DateTime.friday && a.offset == Duration.zero) return a.withSound('mine.chanukah');
  return a;
}

/// True when some day from [p]'s start to its end is a Saturday in [zone].
bool periodHasShabbat(HolyPeriod p, String zone) {
  final start = inZone(p.start, zone);
  final end = inZone(p.end, zone);
  for (
    var d = DateTime.utc(start.year, start.month, start.day);
    !d.isAfter(DateTime.utc(end.year, end.month, end.day));
    d = d.add(const Duration(days: 1))
  ) {
    if (d.weekday == DateTime.saturday) return true;
  }
  return false;
}

/// The person's own tradition for dawn, talit and the day's hours.
class ZemanimOpinionsNotifier extends Notifier<ZemanimOpinions> {
  @override
  ZemanimOpinions build() {
    try {
      return ZemanimOpinions.fromJson(
        jsonDecode(ref.read(prefsProvider).getString('zemanim.opinions') ?? '{}') as Map<String, dynamic>,
      );
    } catch (_) {
      return const ZemanimOpinions();
    }
  }

  void set(ZemanimOpinions value) {
    state = value;
    ref.read(prefsProvider).setString('zemanim.opinions', jsonEncode(value.toJson()));
  }
}

final zemanimOpinionsProvider = NotifierProvider<ZemanimOpinionsNotifier, ZemanimOpinions>(
  ZemanimOpinionsNotifier.new,
);

class RulesNotifier extends Notifier<List<AlarmRule>> {
  SharedPreferences get _prefs => ref.read(prefsProvider);

  @override
  List<AlarmRule> build() {
    ref.watch(localeProvider);
    final saved = _decode(_prefs.getString('rules.enabled'));
    // Meu Quando?: "every hour" became off by default; turn it off once on
    // phones that saved it on before that.
    if (mine && _prefs.getBool('rules.mineHourlyOff') != true) {
      _prefs.setBool('rules.mineHourlyOff', true);
      if (saved['preset.hourly'] == true) {
        saved['preset.hourly'] = false;
        _prefs.setString('rules.enabled', jsonEncode(saved));
      }
    }
    final custom = _custom();
    return [
      for (final r in Presets.all.map((p) => p.withCustomFrom(custom)))
        saved.containsKey(r.id)
            ? r.copyWith(enabled: saved[r.id])
            // Quando? asks first: Shabbat alarms start off until you turn them on.
            : (jewishHome ? r : r.copyWith(enabled: false)),
    ];
  }

  void toggle(String id, bool enabled) {
    state = [for (final r in state) r.id == id ? r.copyWith(enabled: enabled) : r];
    _prefs.setString('rules.enabled', jsonEncode({for (final r in state) r.id: r.enabled}));
  }

  /// Changes a preset's times or sound, and remembers the change.
  void edit(String id, AlarmRule Function(AlarmRule) change) {
    state = [for (final r in state) r.id == id ? change(r) : r];
    final custom = _custom()..[id] = state.firstWhere((r) => r.id == id).customJson();
    _prefs.setString('rules.custom', jsonEncode(custom));
  }

  /// Back to the preset as Quando ships it, keeping it on or off.
  void reset(String id) {
    final custom = _custom()..remove(id);
    _prefs.setString('rules.custom', jsonEncode(custom));
    final preset = Presets.all.firstWhere((p) => p.id == id);
    state = [for (final r in state) r.id == id ? preset.copyWith(enabled: r.enabled) : r];
  }

  /// Presets you deleted: off, and out of the list until restored.
  Set<String> get hidden => (_prefs.getStringList('rules.hidden') ?? const []).toSet();

  void hide(String id) {
    toggle(id, false);
    _prefs.setStringList('rules.hidden', {...hidden, id}.toList());
    ref.notifyListeners();
  }

  void restore(String id) {
    _prefs.setStringList('rules.hidden', [
      for (final h in hidden)
        if (h != id) h,
    ]);
    toggle(id, true);
  }

  /// Whether the user has changed this preset.
  bool isCustom(String id) => _custom().containsKey(id);

  Map<String, dynamic> _custom() {
    try {
      return jsonDecode(_prefs.getString('rules.custom') ?? '{}') as Map<String, dynamic>;
    } catch (_) {
      return {};
    }
  }

  static Map<String, bool> _decode(String? raw) {
    try {
      return (jsonDecode(raw ?? '{}') as Map<String, dynamic>).map((k, v) => MapEntry(k, v as bool));
    } catch (_) {
      return {};
    }
  }
}

final rulesProvider = NotifierProvider<RulesNotifier, List<AlarmRule>>(RulesNotifier.new);

extension on AlarmRule {
  AlarmRule withCustomFrom(Map<String, dynamic> custom) {
    final j = custom[id];
    return j is Map<String, dynamic> ? withCustom(j) : this;
  }
}

/// Single alarms the user chose to skip, by their stable id.
class SkippedNotifier extends Notifier<Set<int>> {
  SharedPreferences get _prefs => ref.read(prefsProvider);

  @override
  Set<int> build() => {
    for (final s in _prefs.getStringList('plan.skipped') ?? const <String>[]) ?int.tryParse(s),
  };

  void skip(int id, bool skipped) {
    final next = {...state};
    skipped ? next.add(id) : next.remove(id);
    // Only the newest few hundred matter: the plan reaches a week ahead.
    final kept = next.toList();
    state = kept.length > 400 ? kept.sublist(kept.length - 400).toSet() : next;
    _prefs.setStringList('plan.skipped', [for (final i in state) '$i']);
  }
}

final skippedProvider = NotifierProvider<SkippedNotifier, Set<int>>(SkippedNotifier.new);

class AlarmOptionsNotifier extends Notifier<AlarmOptions> {
  @override
  AlarmOptions build() {
    try {
      final raw = ref.read(prefsProvider).getString('alarmOptions');
      return raw == null
          ? const AlarmOptions()
          : AlarmOptions.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const AlarmOptions();
    }
  }

  void update(AlarmOptions Function(AlarmOptions) change) {
    state = change(state);
    ref.read(prefsProvider).setString('alarmOptions', jsonEncode(state.toJson()));
  }
}

final alarmOptionsProvider = NotifierProvider<AlarmOptionsNotifier, AlarmOptions>(AlarmOptionsNotifier.new);

const scheduler = Scheduler();

final jewishTimesProvider = Provider<JewishTimes>(
  (ref) => JewishTimes(
    place: ref.watch(placeProvider),
    havdalah: ref.watch(havdalahProvider),
    dawn: ref.watch(zemanimOpinionsProvider.select((o) => o.dawn)),
  ),
);

/// Festivals with their own alarms that are close: from yesterday to three
/// weeks ahead. Their cards show on Shabbat & festivals only then.
final nearFestivalsProvider = Provider<Set<EventKind>>((ref) {
  final now = ref.watch(clockProvider)();
  final times = ref.watch(jewishTimesProvider);
  ref.watch(localeProvider);
  return {
    for (final e in times.events(now.subtract(const Duration(days: 1)), now.add(const Duration(days: 21))))
      if (e.kind == EventKind.purim ||
          e.kind == EventKind.chanukahLights ||
          e.kind == EventKind.fastStart ||
          e.kind == EventKind.fastEnd)
        e.kind,
  };
});

/// The fast that is on right now: its end, from the fast's start until it ends.
AnchorEvent? fastInProgress(Iterable<AnchorEvent> events, DateTime now) {
  const start = 'jewish.fast.start.';
  const end = 'jewish.fast.end.';
  final starts = {
    for (final e in events)
      if (e.id.startsWith(start)) e.id.substring(start.length): e.at,
  };
  for (final e in events) {
    if (e.kind != EventKind.fastEnd || !e.id.startsWith(end) || !e.at.isAfter(now)) continue;
    final began = starts[e.id.substring(end.length)];
    if (began == null || !began.isAfter(now)) return e;
  }
  return null;
}

/// The fast to show on the home screen, once Shabbat is in use.
final fastNowProvider = Provider<AnchorEvent?>((ref) {
  if (!ref.watch(shabbatInUseProvider)) return null;
  final now = ref.watch(clockProvider)();
  final times = ref.watch(jewishTimesProvider);
  ref.watch(localeProvider);
  final events = times.events(now.subtract(const Duration(days: 1)), now.add(const Duration(days: 1)));
  return fastInProgress(events, now);
});

/// Events wide enough to plan every rule's alarms for the next 7 days.
// ---- Calendars ----

final calendarReaderProvider = Provider<CalendarReader>(
  (ref) => isMacOS ? MacCalendarReader() : DeviceCalendarReader(),
);

/// "Make calendar notifications loud" (Android).
final loudNotificationsProvider = Provider<LoudNotifications>(
  (ref) => LoudNotifications(ref.watch(prefsProvider)),
);

/// Google Calendar read online, for when it isn't on the phone.
final onlineCalendarsProvider = Provider<OnlineCalendars>((ref) => GoogleCalendars());

class CalendarRulesNotifier extends Notifier<List<CalendarRule>> {
  SharedPreferences get _prefs => ref.read(prefsProvider);

  @override
  List<CalendarRule> build() {
    try {
      final raw = _prefs.getString('calendarRules');
      if (raw == null) return const [];
      return [for (final j in jsonDecode(raw) as List) CalendarRule.fromJson(j as Map<String, dynamic>)];
    } catch (_) {
      return const [];
    }
  }

  void save(CalendarRule rule) {
    final i = state.indexWhere((r) => r.id == rule.id);
    _set(i < 0 ? [...state, rule] : [for (final r in state) r.id == rule.id ? rule : r]);
  }

  void toggle(String id, bool enabled) =>
      _set([for (final r in state) r.id == id ? r.copyWith(enabled: enabled) : r]);

  void delete(String id) => _set([
    for (final r in state)
      if (r.id != id) r,
  ]);

  void _set(List<CalendarRule> rules) {
    state = rules;
    _prefs.setString('calendarRules', jsonEncode([for (final r in rules) r.toJson()]));
  }
}

final calendarRulesProvider = NotifierProvider<CalendarRulesNotifier, List<CalendarRule>>(
  CalendarRulesNotifier.new,
);

/// What rules that don't follow the calendar live remember of it: each
/// event as first seen. See [CalendarSync].
class CalendarMemoryNotifier extends Notifier<Map<String, RuleMemory>> {
  SharedPreferences get _prefs => ref.read(prefsProvider);
  static const _key = 'calendarMemory';

  @override
  Map<String, RuleMemory> build() {
    try {
      final raw = _prefs.getString(_key);
      if (raw == null) return const {};
      return {
        for (final e in (jsonDecode(raw) as Map<String, dynamic>).entries)
          e.key: ?RuleMemory.fromJson(e.value),
      };
    } catch (_) {
      return const {};
    }
  }

  /// Takes in the calendar as read just now.
  void observe(List<AnchorEvent> events, DateTime now) {
    final next = rememberEvents(
      rules: ref.read(calendarRulesProvider),
      events: events,
      memory: state,
      now: now,
    );
    final raw = jsonEncode({for (final e in next.entries) e.key: e.value.toJson()});
    if (raw == _prefs.getString(_key)) return;
    state = next;
    _prefs.setString(_key, raw);
  }
}

final calendarMemoryProvider = NotifierProvider<CalendarMemoryNotifier, Map<String, RuleMemory>>(
  CalendarMemoryNotifier.new,
);

/// What we know about your calendars: the phone's own, and Google
/// Calendar read online.
class CalendarState {
  const CalendarState({
    this.phone = false,
    this.google,
    this.loaded = false,
    this.calendars = const [],
    this.selected = const {},
    this.events = const [],
    this.error,
    this.googleError,
  });

  /// Allowed to read the phone's calendars.
  final bool phone;

  /// The Google account read online, when signed in.
  final String? google;

  /// Some calendar is connected.
  bool get access => phone || google != null;

  final bool loaded;
  final List<PhoneCalendar> calendars;

  /// Calendars whose events can ring alarms.
  final Set<String> selected;

  /// Start and end events from the selected calendars.
  final List<AnchorEvent> events;
  final String? error;

  /// Google Calendar couldn't be read just now (offline, or signed out).
  final String? googleError;
}

class CalendarNotifier extends Notifier<CalendarState> {
  SharedPreferences get _prefs => ref.read(prefsProvider);
  CalendarReader get _phone => ref.read(calendarReaderProvider);
  OnlineCalendars get _online => ref.read(onlineCalendarsProvider);

  static const _googleKey = 'calendars.google';
  static const _selectedKey = 'calendars.selected';

  static const _orderKey = 'calendars.order';
  static const _collapsedKey = 'calendars.collapsed';

  @override
  CalendarState build() => const CalendarState();

  /// Calendars in the user's own order; new ones go last, in the phone's order.
  List<PhoneCalendar> _ordered(List<PhoneCalendar> cals) {
    final order = _prefs.getStringList(_orderKey) ?? const <String>[];
    if (order.isEmpty) return cals;
    final rank = {for (var i = 0; i < order.length; i++) order[i]: i};
    final indexed = [for (var i = 0; i < cals.length; i++) (i, cals[i])];
    indexed.sort((a, b) {
      final ra = rank[a.$2.id] ?? order.length + a.$1;
      final rb = rank[b.$2.id] ?? order.length + b.$1;
      return ra.compareTo(rb);
    });
    return [for (final e in indexed) e.$2];
  }

  /// Saves a new order for [ids] (one group); [to] is the final index. The rest keep their places.
  Future<void> moveCalendar(List<String> ids, int from, int to) async {
    final group = [...ids];
    group.insert(to, group.removeAt(from));
    final all = [for (final c in state.calendars) c.id];
    final slots = [
      for (var i = 0; i < all.length; i++)
        if (ids.contains(all[i])) i,
    ];
    for (var i = 0; i < slots.length; i++) {
      all[slots[i]] = group[i];
    }
    await _prefs.setStringList(_orderKey, all);
    final byId = {for (final c in state.calendars) c.id: c};
    state = CalendarState(
      phone: state.phone,
      google: state.google,
      loaded: state.loaded,
      calendars: [for (final id in all) byId[id]!],
      selected: state.selected,
      events: state.events,
      error: state.error,
      googleError: state.googleError,
    );
  }

  /// Puts every account's calendars in A–Z order and remembers it.
  Future<void> sortCalendarsAlphabetically() =>
      _regroup((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

  Future<void> _regroup(int Function(PhoneCalendar, PhoneCalendar) compare) async {
    final groups = <String, List<PhoneCalendar>>{};
    for (final c in state.calendars) {
      groups.putIfAbsent(c.account ?? '', () => []).add(c);
    }
    // List.sort isn't stable, so break ties by the current position.
    final pos = {for (var i = 0; i < state.calendars.length; i++) state.calendars[i].id: i};
    final sorted = [
      for (final g in groups.values)
        ...([...g]..sort((a, b) {
          final c = compare(a, b);
          return c != 0 ? c : pos[a.id]!.compareTo(pos[b.id]!);
        })),
    ];
    await _prefs.setStringList(_orderKey, [for (final c in sorted) c.id]);
    state = CalendarState(
      phone: state.phone,
      google: state.google,
      loaded: state.loaded,
      calendars: sorted,
      selected: state.selected,
      events: state.events,
      error: state.error,
      googleError: state.googleError,
    );
  }

  static const _recentKey = 'calendars.recent';

  /// Remembers calendars just chosen for an alarm, newest first.
  Future<void> markUsed(Iterable<String> ids) async {
    final used = ids.toList();
    if (used.isEmpty) return;
    final old = _prefs.getStringList(_recentKey) ?? const <String>[];
    await _prefs.setStringList(_recentKey, [...used, ...old.where((id) => !used.contains(id))]);
  }

  /// Puts every account's most recently used calendars first.
  Future<void> sortCalendarsByRecent() async {
    final recent = _prefs.getStringList(_recentKey) ?? const <String>[];
    final rank = {for (var i = 0; i < recent.length; i++) recent[i]: i};
    await _regroup((a, b) => (rank[a.id] ?? recent.length).compareTo(rank[b.id] ?? recent.length));
  }

  /// Account groups the user folded away.
  Set<String> get collapsedGroups => _prefs.getStringList(_collapsedKey)?.toSet() ?? {};

  Future<void> setGroupCollapsed(String group, bool collapsed) async {
    final s = collapsedGroups;
    collapsed ? s.add(group) : s.remove(group);
    await _prefs.setStringList(_collapsedKey, s.toList());
  }

  /// null = never chosen: every calendar is used.
  Set<String>? get _savedSelection => _prefs.getStringList(_selectedKey)?.toSet();

  /// Ask for the phone's calendars.
  Future<void> connect() async {
    try {
      if (!await _phone.requestAccess()) {
        state = CalendarState(
          loaded: true,
          google: state.google,
          calendars: state.calendars,
          selected: state.selected,
          events: state.events,
          error: l10n.calendarNotAllowed,
        );
        return;
      }
    } catch (e) {
      state = CalendarState(loaded: true, google: state.google, error: '$e');
      return;
    }
    await refresh();
  }

  /// Sign in to Google and read its calendars online. Calendars you hide in
  /// Google Calendar, and ones this phone already shows from the same
  /// account, start switched off so nothing rings twice.
  Future<bool> connectGoogle() async {
    final email = await _online.signIn();
    if (email == null) return false;
    await _prefs.setString(_googleKey, email);
    try {
      final phoneCals = await _phoneCalendars();
      final googleCals = await _online.calendars();
      final selected = _savedSelection ?? {for (final c in phoneCals) c.id};
      final onPhone = {
        for (final c in phoneCals)
          if (c.account?.toLowerCase() == email.toLowerCase()) c.name.toLowerCase(),
      };
      selected.addAll([
        for (final c in googleCals)
          if (c.suggested && !onPhone.contains(c.name.toLowerCase())) c.id,
      ]);
      await _prefs.setStringList(_selectedKey, selected.toList());
    } catch (_) {
      // Read again below, and say so there.
    }
    await refresh();
    return true;
  }

  Future<void> disconnectGoogle() async {
    await _online.signOut();
    await _prefs.remove(_googleKey);
    final saved = _savedSelection;
    if (saved != null) {
      await _prefs.setStringList(_selectedKey, [
        for (final id in saved)
          if (!GoogleCalendarApi.owns(id)) id,
      ]);
    }
    await refresh();
  }

  Future<List<PhoneCalendar>> _phoneCalendars() async =>
      await _phone.hasAccess() ? await _phone.calendars() : const [];

  /// Events from every selected calendar, wherever it lives.
  Future<List<AnchorEvent>> read(DateTime from, DateTime to) async {
    final ids = state.selected;
    if (ids.isEmpty) return const [];
    final phoneIds = {
      for (final id in ids)
        if (!GoogleCalendarApi.owns(id)) id,
    };
    return [
      if (state.phone && phoneIds.isNotEmpty) ...await _phone.events(from, to, phoneIds),
      if (state.google != null) ...await _online.events(from, to, ids),
    ];
  }

  /// Reads calendars and events again. Quietly does nothing without access.
  Future<void> refresh() async {
    final google = _prefs.getString(_googleKey);
    final now = ref.read(clockProvider)();
    final rules = [for (final r in ref.read(calendarRulesProvider)) ...r.toAlarmRules()];
    final window = scheduler.eventWindow(now, rules);
    final from = window.from.subtract(const Duration(days: 1));
    final to = window.to.isAfter(now.add(const Duration(days: 62)))
        ? now.add(const Duration(days: 62))
        : window.to;

    var phone = false;
    var phoneCals = <PhoneCalendar>[];
    String? error;
    try {
      phone = await _phone.hasAccess();
      if (phone) phoneCals = await _phone.calendars();
    } catch (e) {
      phone = state.phone;
      phoneCals = [
        for (final c in state.calendars)
          if (c.source == CalendarSource.phone) c,
      ];
      error = '$e';
    }

    // Google online. When it can't be read, keep what we had: alarms
    // already planned from it still ring.
    var googleCals = <PhoneCalendar>[];
    String? googleError;
    if (google != null) {
      try {
        googleCals = await _online.calendars();
      } catch (_) {
        googleCals = [
          for (final c in state.calendars)
            if (c.source == CalendarSource.google) c,
        ];
        googleError = l10n.googleCalendarUnreachable;
      }
    }

    if (!phone && google == null) {
      state = CalendarState(loaded: true, error: error);
      return;
    }

    final calendars = _ordered([...phoneCals, ...googleCals]);
    final selected =
        _savedSelection ??
        {
          for (final c in calendars)
            if (c.suggested) c.id,
        };
    final phoneIds = {
      for (final id in selected)
        if (!GoogleCalendarApi.owns(id)) id,
    };
    final googleIds = selected.difference(phoneIds);

    final events = <AnchorEvent>[];
    if (phone && phoneIds.isNotEmpty) {
      try {
        events.addAll(await _phone.events(from, to, phoneIds));
      } catch (e) {
        error = '$e';
        events.addAll(state.events.where((e) => !GoogleCalendarApi.owns(e.source)));
      }
    }
    if (google != null && googleIds.isNotEmpty) {
      try {
        if (googleError != null) throw StateError('offline');
        events.addAll(await _online.events(from, to, googleIds));
      } catch (_) {
        googleError ??= l10n.googleCalendarUnreachable;
        events.addAll(state.events.where((e) => googleIds.contains(e.source)));
      }
    }
    // Rules that don't follow the calendar live take what is new. Only
    // from a full read: an event missing from a failed read isn't new news.
    if (error == null && googleError == null) {
      ref.read(calendarMemoryProvider.notifier).observe(events, now);
    }
    state = CalendarState(
      phone: phone,
      google: google,
      loaded: true,
      calendars: calendars,
      selected: selected,
      // Nothing changed (most re-reads): keep the same list, so alarms
      // aren't planned and set again for nothing.
      events: _sameEvents(events, state.events) ? state.events : events,
      error: error,
      googleError: googleError,
    );
  }

  static bool _sameEvents(List<AnchorEvent> a, List<AnchorEvent> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      final x = a[i], y = b[i];
      if (x.id != y.id || x.at != y.at || x.title != y.title || x.source != y.source || x.kind != y.kind) {
        return false;
      }
      if (x.reminders.length != y.reminders.length) return false;
      for (var j = 0; j < x.reminders.length; j++) {
        if (x.reminders[j] != y.reminders[j]) return false;
      }
    }
    return true;
  }

  Future<void> select(String id, bool on) async {
    final s = {...state.selected};
    on ? s.add(id) : s.remove(id);
    await _prefs.setStringList(_selectedKey, s.toList());
    await refresh();
  }
}

final calendarProvider = NotifierProvider<CalendarNotifier, CalendarState>(CalendarNotifier.new);

/// Presets plus the user's calendar rules.
final allRulesProvider = Provider<List<AlarmRule>>(
  (ref) => [
    ...ref.watch(rulesProvider),
    for (final r in ref.watch(calendarRulesProvider)) ...r.toAlarmRules(),
  ],
);

final eventsProvider = Provider<List<AnchorEvent>>((ref) {
  ref.watch(localeProvider);
  final now = ref.watch(clockProvider)();
  final window = scheduler.eventWindow(now, ref.watch(allRulesProvider));
  final jewish = ref.watch(jewishTimesProvider);
  final events = jewish.events(window.from, window.to);
  final festivals = ref.watch(festivalAlarmsProvider);
  final shabbats = ref.watch(shabbatAlarmsProvider);
  if (!festivals || !shabbats) {
    final zone = ref.watch(placeProvider).timeZone;
    final off = [
      for (final p in jewish.periods(window.from, window.to))
        // No Saturday in it: a festival. With a Saturday (a festival touching
        // Shabbat too): it follows the Shabbat switch and rings once.
        if (!periodHasShabbat(p, zone) ? !festivals : !shabbats) p,
    ];
    // Purim and fasts ring on their own, even at the very moment a Shabbat ends.
    bool ownAlarm(AnchorEvent e) =>
        e.kind == EventKind.purim || e.kind == EventKind.fastStart || e.kind == EventKind.fastEnd;
    events.removeWhere(
      (e) => !ownAlarm(e) && off.any((p) => !e.at.isBefore(p.start) && !e.at.isAfter(p.end)),
    );
  }
  events
    ..addAll(ref.watch(calendarProvider.select((c) => c.events)))
    ..addAll(rememberedEvents(ref.watch(calendarRulesProvider), ref.watch(calendarMemoryProvider)));
  final wantsSun = ref
      .watch(allRulesProvider)
      .any((r) => r.enabled && r.appliesTo.any((k) => k == EventKind.sunrise || k == EventKind.sunset));
  if (wantsSun) {
    events.addAll(SunTimes(place: ref.watch(sunPlaceProvider)).events(window.from, window.to));
  }
  return events..sort((a, b) => a.at.compareTo(b.at));
});

/// Everything an event alarm can be set around, for the next 60 days:
/// calendar events (start), Shabbat and festival times, and two weeks of
/// sunrises and sunsets. Feeds the event search.
final searchableEventsProvider = FutureProvider.autoDispose<List<AnchorEvent>>((ref) async {
  ref.watch(localeProvider);
  final now = ref.watch(clockProvider)();
  final to = now.add(const Duration(days: 60));
  final cal = ref.watch(calendarProvider);
  final out = <AnchorEvent>[
    ...ref.watch(jewishTimesProvider).events(now, to),
    ...SunTimes(place: ref.watch(sunPlaceProvider)).events(now, now.add(const Duration(days: 14))),
  ];
  if (cal.access && cal.selected.isNotEmpty) {
    try {
      out.addAll(await ref.read(calendarProvider.notifier).read(now, to));
    } catch (_) {
      // Calendar unreadable just now: search the rest.
    }
  }
  return out.where((e) => e.at.isAfter(now) && e.kind != EventKind.calendarEnd).toList()
    ..sort((a, b) => a.at.compareTo(b.at));
});

class UserAlarmsNotifier extends Notifier<List<UserAlarm>> {
  SharedPreferences get _prefs => ref.read(prefsProvider);

  @override
  List<UserAlarm> build() {
    try {
      final raw = _prefs.getString('userAlarms');
      if (raw == null) return const [];
      return [for (final j in jsonDecode(raw) as List) UserAlarm.fromJson(j as Map<String, dynamic>)]
        ..sort(_byTime);
    } catch (_) {
      return const [];
    }
  }

  static int _byTime(UserAlarm a, UserAlarm b) => (a.hour * 60 + a.minute).compareTo(b.hour * 60 + b.minute);

  /// Adds or replaces [alarm]. A one-off alarm is pinned to its next time,
  /// or to [at] when given (e.g. "tomorrow at 6", said at 5 in the morning).
  void save(UserAlarm alarm, {DateTime? at}) {
    final fixed = alarm.repeats
        ? alarm
        : alarm.copyWith(
            onceAt:
                at ??
                UserAlarm.nextAt(
                  alarm.hour,
                  alarm.minute,
                  ref.read(clockProvider)(),
                  alarm.zone ?? ref.read(homeZoneProvider),
                ),
          );
    _set([
      for (final a in state)
        if (a.id != alarm.id) a,
      fixed,
    ]);
    BetaLog.alarmSaved();
  }

  /// A copy of alarm [id], right after it in the list. Returns the copy.
  UserAlarm duplicate(String id) {
    final i = state.indexWhere((a) => a.id == id);
    final copy = UserAlarm.fromJson({
      ...state[i].toJson(),
      'id': DateTime.now().microsecondsSinceEpoch.toRadixString(36),
    });
    _set([...state.sublist(0, i + 1), copy, ...state.sublist(i + 1)]);
    return copy;
  }

  void toggle(String id, bool enabled) {
    final a = state.firstWhere((a) => a.id == id);
    if (enabled && !a.repeats) {
      save(a.copyWith(enabled: true));
    } else {
      _set([for (final x in state) x.id == id ? x.copyWith(enabled: enabled) : x]);
    }
  }

  void delete(String id) => _set([
    for (final a in state)
      if (a.id != id) a,
  ]);

  /// Before the defaults change: alarms that follow the default sound or
  /// ring length keep what they have now, so only new alarms follow the new.
  void pinDefaults(AlarmOptions before, {bool sound = false, bool ring = false}) {
    var changed = false;
    final out = [
      for (final a in state)
        () {
          var x = a;
          if (sound && a.delivery.soundId == null) {
            x = x.copyWith(
              delivery: x.delivery.copyWith(soundId: before.soundId ?? '__phone__', useDefaultSound: false),
            );
          }
          if (ring && a.ringSeconds == null) x = x.copyWith(ringSeconds: before.ringSeconds);
          changed = changed || !identical(x, a);
          return x;
        }(),
    ];
    if (changed) _set(out);
  }

  /// Every group name in use, A to Z.
  List<String> get groups => {
    for (final a in state)
      if (a.group.isNotEmpty) a.group,
  }.toList()..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));

  /// Turns every alarm in [group] on or off at once.
  void toggleGroup(String group, bool enabled) {
    for (final a in [...state]) {
      if (a.group == group && a.enabled != enabled) toggle(a.id, enabled);
    }
  }

  /// Renames a group; an empty name takes its alarms out of any group.
  void renameGroup(String from, String to) =>
      _set([for (final a in state) a.group == from ? a.copyWith(group: to.trim()) : a]);

  void _set(List<UserAlarm> alarms) {
    state = alarms..sort(_byTime);
    _prefs.setString('userAlarms', jsonEncode([for (final a in state) a.toJson()]));
  }
}

final userAlarmsProvider = NotifierProvider<UserAlarmsNotifier, List<UserAlarm>>(UserAlarmsNotifier.new);

// ---- Sounds ----

/// Built-in sounds plus the user's recordings and files.
class SoundsNotifier extends Notifier<List<AlarmSound>> {
  SharedPreferences get _prefs => ref.read(prefsProvider);

  @override
  List<AlarmSound> build() {
    ref.watch(localeProvider);
    try {
      final raw = _prefs.getString('sounds');
      final own = raw == null
          ? const <AlarmSound>[]
          : [for (final j in jsonDecode(raw) as List) AlarmSound.fromJson(j as Map<String, dynamic>)];
      // Drive songs follow you between devices; each device keeps its own
      // downloaded copy, or streams.
      final files = (jsonDecode(_prefs.getString('sounds.drive.files') ?? '{}') as Map)
          .cast<String, String>();
      final drive = [
        for (final j in jsonDecode(_prefs.getString('sounds.drive') ?? '[]') as List)
          AlarmSound(
            id: j['id'] as String,
            name: j['name'] as String,
            path: files[j['id']] ?? AlarmSound.driveUrl(j['drive'] as String),
            drive: j['drive'] as String,
          ),
      ];
      return [
        ...AlarmSound.builtIns,
        if (mine && AlarmSound.mineVoicesBundled) ...AlarmSound.mineVoices,
        ...own,
        ...drive,
      ];
    } catch (_) {
      return [...AlarmSound.builtIns, if (mine && AlarmSound.mineVoicesBundled) ...AlarmSound.mineVoices];
    }
  }

  void add(AlarmSound s) => _set([...state, s]);

  void replace(AlarmSound sound) => _set([for (final s in state) s.id == sound.id ? sound : s]);

  void rename(String id, String name) => _set([for (final s in state) s.id == id ? s.rename(name) : s]);

  void delete(String id) {
    _set([
      for (final s in state)
        if (s.id != id) s,
    ]);
    // Anything that used it goes back to the default.
    final o = ref.read(alarmOptionsProvider);
    if (o.soundId == id) ref.read(alarmOptionsProvider.notifier).update((x) => x.copyWith(phoneSound: true));
  }

  void _set(List<AlarmSound> all) {
    state = all;
    _prefs.setString(
      'sounds',
      jsonEncode([
        for (final s in all)
          if (!s.builtIn && !s.isDrive) s.toJson(),
      ]),
    );
    final d = [
      for (final s in all)
        if (s.isDrive) s,
    ];
    _prefs.setString(
      'sounds.drive',
      jsonEncode([
        for (final s in d) {'id': s.id, 'name': s.name, 'drive': s.drive},
      ]),
    );
    _prefs.setString(
      'sounds.drive.files',
      jsonEncode({
        for (final s in d)
          if (s.offline) s.id: s.path,
      }),
    );
  }
}

final soundsProvider = NotifierProvider<SoundsNotifier, List<AlarmSound>>(SoundsNotifier.new);

/// "Phone alarm sound" for null, otherwise the sound's name.
String soundName(List<AlarmSound> sounds, String? id) => id == null
    ? l10n.phoneAlarmSound
    : (sounds.where((s) => s.id == id).firstOrNull?.name ?? l10n.phoneAlarmSound);

// ---- Lock mode ----

class LockSettingsNotifier extends Notifier<LockSettings> {
  SharedPreferences get _prefs => ref.read(prefsProvider);

  @override
  LockSettings build() {
    try {
      final raw = _prefs.getString('lock');
      return raw == null
          ? const LockSettings(shabbat: jewishHome)
          : LockSettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const LockSettings();
    }
  }

  void update(LockSettings Function(LockSettings) change) {
    state = change(state);
    _prefs.setString('lock', jsonEncode(state.toJson()));
  }

  void lockFor(Duration d) => update((s) => s.copyWith(manualUntil: DateTime.now().toUtc().add(d)));
}

final lockSettingsProvider = NotifierProvider<LockSettingsNotifier, LockSettings>(LockSettingsNotifier.new);

/// Whether Shabbat shows on Quando?'s home and settings: always in Matai?,
/// and in Quando? only once you've turned on Shabbat mode or a Shabbat alarm,
/// or once a Shabbat or holiday calendar is detected.
final shabbatInUseProvider = Provider<bool>(
  (ref) =>
      jewishHome ||
      ref.watch(lockSettingsProvider).shabbat ||
      ref.watch(rulesProvider).any((r) => r.enabled && r.id != 'preset.sunrise' && r.id != 'preset.sunset') ||
      // A Shabbat or holiday calendar (or candle lighting / havdalah events)
      // among the calendars the person picked also brings Shabbat in.
      ref.watch(shabbatCalendarsProvider).isNotEmpty,
);

/// True once Shabbat is in use but no city was ever chosen or found, so the
/// times would silently be Jerusalem's. Asked once.
final placeNeedsAskProvider = Provider<bool>((ref) {
  if (!ref.watch(shabbatInUseProvider)) return false;
  ref.watch(placeProvider);
  final p = ref.read(prefsProvider);
  return !p.containsKey('place.name') &&
      !p.containsKey('place.local') &&
      !(p.getBool('place.asked') ?? false);
});

/// Locks the user ended early with "hold to unlock".
class DismissedLocksNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => (ref.read(prefsProvider).getStringList('lock.dismissed') ?? const []).toSet();

  void dismiss(LockPeriod p) {
    // Keep the list short: only the latest few matter.
    final next = {...state, ...p.allIds}.toList();
    state = next.skip(next.length > 50 ? next.length - 50 : 0).toSet();
    ref.read(prefsProvider).setStringList('lock.dismissed', state.toList());
    if (p.allIds.any((id) => id.startsWith('manual.'))) {
      ref.read(lockSettingsProvider.notifier).update((s) => s.copyWith(clearManual: true));
    }
  }
}

final dismissedLocksProvider = NotifierProvider<DismissedLocksNotifier, Set<String>>(
  DismissedLocksNotifier.new,
);

/// The picked calendars that are Shabbat calendars (Hebcal, a synagogue's
/// times...). Shabbat lock screens and suggestions show only for these.
final shabbatCalendarsProvider = Provider<Set<String>>((ref) {
  final cal = ref.watch(calendarProvider);
  return shabbatCalendarIds([
    for (final c in cal.calendars)
      if (cal.selected.contains(c.id)) c,
  ], cal.events);
});

/// Upcoming and current locks.
final lockPeriodsProvider = Provider<List<LockPeriod>>((ref) {
  ref.watch(localeProvider);
  return lockPeriods(
    settings: ref.watch(lockSettingsProvider),
    holy: ref.watch(periodsProvider),
    calendarEvents: ref.watch(calendarProvider.select((c) => c.events)),
    now: ref.watch(clockProvider)(),
    dismissed: ref.watch(dismissedLocksProvider),
    shabbatCalendars: ref.watch(shabbatCalendarsProvider),
  );
});

/// A 1-second, silent-ish alarm when each lock starts: it opens Quando,
/// which then locks (and pins itself).
final lockStartAlarmsProvider = Provider<List<ScheduledAlarm>>((ref) {
  final settings = ref.watch(lockSettingsProvider);
  if (!settings.openAtStart) return const [];
  final now = ref.watch(clockProvider)();
  final end = now.add(scheduler.horizon);
  return [
    for (final p in ref.watch(lockPeriodsProvider))
      if (p.start.isAfter(now) && !p.start.isAfter(end))
        ScheduledAlarm(
          id: stableId('lock|${p.id}'),
          at: p.start,
          title: l10n.lockMode,
          body: p.reason,
          ringDuration: const Duration(seconds: 1),
          ruleId: 'lock',
          eventId: p.id,
          offset: Duration.zero,
        ),
  ];
});

/// The alarms that will ring: the full plan minus the ones you skipped.
final planProvider = Provider<List<ScheduledAlarm>>((ref) {
  ref.watch(localeProvider);
  final skipped = ref.watch(skippedProvider);
  final now = ref.watch(clockProvider)();
  return [
    for (final a in ref.watch(fullPlanProvider))
      if (!skipped.contains(a.id)) ...[?gentleBefore(a, now), a],
  ]..sort((a, b) => a.at.compareTo(b.at));
});

/// The soft alarm some minutes before [a], if it asks for one and that
/// moment is still ahead.
ScheduledAlarm? gentleBefore(ScheduledAlarm a, DateTime now) {
  final m = a.style.gentleMinutes;
  if (m <= 0 || a.ruleId == 'lock' || !a.delivery.localAudio) return null;
  final at = a.at.subtract(Duration(minutes: m));
  if (!at.isAfter(now)) return null;
  return ScheduledAlarm(
    id: stableId('gentle|${a.id}'),
    at: at,
    title: a.title,
    body: a.body,
    ringDuration: a.ringDuration,
    ringDurationOverride: a.ringDurationOverride,
    ruleId: 'gentle.${a.ruleId}',
    eventId: a.eventId,
    offset: a.offset,
    soundId: a.soundId,
    style: a.style,
  );
}

/// Every alarm for the week ahead, skipped ones included.
final fullPlanProvider = Provider<List<ScheduledAlarm>>((ref) {
  ref.watch(localeProvider);
  final now = ref.watch(clockProvider)();
  final zone = ref.watch(homeZoneProvider);
  final ring = Duration(seconds: ref.watch(alarmOptionsProvider).ringSeconds);
  final periods = ref.watch(periodsProvider);
  final fromRules = scheduler.plan(
    now: now,
    events: ref.watch(eventsProvider),
    rules: ref.watch(allRulesProvider),
    allowReminder: ref.watch(preparationProvider).allows,
  );
  // A Shabbat rule (candle lighting, Havdalah) already rings this minute: an
  // alarm of your own at the same minute would ring right after it. Keep the rule's.
  final shabbatMinutes = {
    for (final r in fromRules)
      if (r.eventId.startsWith('jewish.')) r.at.millisecondsSinceEpoch ~/ 60000,
  };
  return [
    ...[for (final r in fromRules) ?chanukahVoice(_festivalVoice(r, periods, zone))],
    for (final a in ref.watch(userAlarmsProvider))
      for (final x in a.plan(now: now, horizon: scheduler.horizon, zone: zone, defaultRing: ring))
        if (!shabbatMinutes.contains(x.at.millisecondsSinceEpoch ~/ 60000)) x,
    ...ref.watch(lockStartAlarmsProvider),
    ...weatherAlarmsFor(ref.watch(weatherAlertsProvider), now),
  ]..sort((a, b) => a.at.compareTo(b.at));
});

/// Shabbat and festival periods over the planning horizon.
final periodsProvider = Provider<List<HolyPeriod>>((ref) {
  ref.watch(localeProvider);
  final now = ref.watch(clockProvider)();
  return ref.watch(jewishTimesProvider).periods(now, now.add(const Duration(days: 60)));
});

/// The Shabbat or festival period that is on now or comes next.
final nextPeriodProvider = Provider<HolyPeriod?>((ref) {
  final periods = ref.watch(periodsProvider);
  return periods.isEmpty ? null : periods.first;
});

/// How each planned alarm behaves when it rings. Alarms inside Shabbat or a
/// festival never ask to be touched.
final payloadForProvider = Provider<RingPayload Function(ScheduledAlarm)>((ref) {
  ref.watch(localeProvider);
  final options = ref.watch(alarmOptionsProvider);
  final integrations = ref.watch(integrationsProvider);
  // Shabbat rules (no snooze, no song, nothing to touch) apply only to people
  // who use Shabbat: a Saturday alarm for anyone else is an ordinary alarm.
  final periods = ref.watch(shabbatInUseProvider) ? ref.watch(periodsProvider) : const <HolyPeriod>[];
  final sounds = {for (final s in ref.watch(soundsProvider)) s.id: s.path};
  final links = {for (final s in ref.watch(soundsProvider)) s.id: s};
  return (a) {
    final id = a.soundId ?? options.soundId;
    var p = _payload(a, options, periods);
    if (a.iWill.isNotEmpty && !a.ruleId.startsWith('gentle.')) p = p.withIWill(a.iWill);
    final delivery = a.ruleId.startsWith('gentle.')
        ? const ReminderDelivery(pushoverEnabled: false)
        : a.delivery;
    // A disconnected/paused account must not silently disable the local fallback.
    final remoteReady =
        integrations.pushoverReady &&
        !(integrations.pauseOnShabbat && p.shabbatSafe) &&
        delivery.pushoverEnabled != false;
    // Candle lighting and Havdalah ring loud unless that alarm says otherwise.
    final level = a.ruleId.startsWith('gentle.') || a.ruleId == 'lock'
        ? AlarmPriority.loud
        : delivery.priority ??
              (a.eventId.startsWith('jewish.') && options.priority.index < AlarmPriority.loud.index
                  ? AlarmPriority.loud
                  : options.priority);
    final quiet = level == AlarmPriority.quiet;
    p = p.withDelivery(
      quiet
          ? delivery.copyWith(localAudio: false)
          : !delivery.localAudio && !remoteReady
          ? delivery.copyWith(localAudio: true)
          : delivery,
    );
    p = p.withPriority(level);
    // No live radio on Shabbat or a festival: a built-in sound instead.
    // A Meu Quando? voice clip missing from this build (CI builds have none)
    // falls back to the app's own sound, never the phone's stock ringtone.
    final path = sounds[id] ?? (id != null && id.startsWith('mine.') ? AlarmSound.builtIns[0].path : null);
    final radio = path != null && (path.startsWith('http://') || path.startsWith('https://'));
    p = _withSound(p, radio && p.shabbatSafe ? AlarmSound.builtIns[1].path : path);
    // A voice clip says it all: the phone's own voice must not talk over it.
    final voiceClip = !p.isLock && id != null && id.startsWith('mine.') && sounds.containsKey(id);
    if (voiceClip) p = p.withoutSpeech().withClipVolume();
    final song = links[id];
    // A recording plays on its own: once (or repeating), no spoken reminder.
    if (!p.isLock && song != null && song.isRecorded) p = p.withRecording(loop: song.repeats);
    // Never open another app on Shabbat or a festival.
    if (!p.isLock && !p.shabbatSafe && song?.link != null) {
      p = p.withSong(song!.link!, plays: song.plays, seconds: song.playSeconds);
    }
    if (p.isLock) return p;
    p = p.withStyle(a.style);
    // Candle lighting and Havdalah: no Snooze.
    if (a.eventId.startsWith('jewish.')) p = p.withoutSnooze();
    if (!a.ruleId.startsWith('gentle.')) {
      final out = options.fadesForAll ? p.withFadesOf(options.loudness) : p;
      // A voice clip starts at full volume, even when an older install saved a fade.
      return voiceClip ? out.withoutFades() : out;
    }
    final calm =
        (AlarmSound.calm.where((c) => c.id == a.style.gentleSound).firstOrNull ?? AlarmSound.calm.first).path;
    return p.gentleLeadUp(a.style.gentleMinutes, calm);
  };
});

RingPayload _withSound(RingPayload p, String? path) => p.isLock ? p : p.withSound(path);

RingPayload _payload(ScheduledAlarm a, AlarmOptions options, List<HolyPeriod> periods) {
  final p = RingPayload.forAlarm(
    title: a.title,
    body: a.body,
    options: options,
    shabbatSafe: periods.any((p) => p.contains(a.at)),
  );
  if (a.ruleId == 'lock') {
    return RingPayload(title: a.title, body: a.body, ringSeconds: 1, spoken: false, isLock: true);
  }
  // A user alarm can have its own ring length.
  return a.ringDurationOverride || a.ruleId.startsWith('user.') || a.ruleId.startsWith('gentle.user.')
      ? p.withRingSeconds(a.ringDuration.inSeconds)
      : p;
}

// ---- Integrations ----

class IntegrationsNotifier extends Notifier<IntegrationSettings> {
  @override
  IntegrationSettings build() {
    try {
      final raw = ref.read(prefsProvider).getString('integrations');
      return raw == null
          ? const IntegrationSettings()
          : IntegrationSettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const IntegrationSettings();
    }
  }

  void update(IntegrationSettings Function(IntegrationSettings) change) {
    state = change(state);
    ref.read(prefsProvider).setString('integrations', jsonEncode(state.toJson()));
  }

  void addWebhook(Webhook w) => update((s) => s.copyWith(webhooks: [...s.webhooks, w]));

  void replaceWebhook(Webhook w) =>
      update((s) => s.copyWith(webhooks: [for (final x in s.webhooks) x.id == w.id ? w : x]));

  void removeWebhook(String id) => update(
    (s) => s.copyWith(
      webhooks: [
        for (final x in s.webhooks)
          if (x.id != id) x,
      ],
    ),
  );
}

final integrationsProvider = NotifierProvider<IntegrationsNotifier, IntegrationSettings>(
  IntegrationsNotifier.new,
);

final integrationSenderProvider = Provider<IntegrationSender>(
  (ref) => IntegrationSender(() => ref.read(integrationsProvider), tuya: ref.read(tuyaClientProvider)),
);

final tuyaClientProvider = Provider<TuyaClient>((ref) => TuyaClient());
final tuyaScenesProvider = Provider<List<TuyaScene>>(
  (ref) => TuyaSceneCache.read(ref.read(prefsProvider), ref.watch(integrationsProvider).tuya),
);

final registrarProvider = Provider<AlarmRegistrar>((ref) {
  final sender = ref.read(integrationSenderProvider);
  final r = AlarmRegistrar()..onHappening = (what, p) => sender.send(what, p);
  ref.onDispose(r.dispose);
  return r;
});

// ---- Busy mode ----

class BusySettingsNotifier extends Notifier<BusySettings> {
  @override
  BusySettings build() => BusySettings.decode(ref.read(prefsProvider).getString(BusyMode.settingsKey));

  void update(BusySettings Function(BusySettings) change) {
    state = change(state);
    ref.read(prefsProvider).setString(BusyMode.settingsKey, jsonEncode(state.toJson()));
  }
}

final busySettingsProvider = NotifierProvider<BusySettingsNotifier, BusySettings>(BusySettingsNotifier.new);

final busyModeProvider = Provider<BusyMode>((ref) => BusyMode(ref.watch(prefsProvider)));

/// Busy stretches over the planning week.
final busyWindowsProvider = Provider<List<BusyWindow>>((ref) {
  final now = ref.watch(clockProvider)();
  return busyWindows(
    now: now,
    until: now.add(scheduler.horizon),
    events: ref.watch(eventsProvider),
    calendarRules: ref.watch(calendarRulesProvider),
    // From before now, so a stretch that already started still counts.
    plan: [
      for (final a in ref.watch(userAlarmsProvider))
        if (a.busyMinutes > 0)
          ...a.plan(
            now: now.subtract(Duration(minutes: a.busyMinutes)),
            horizon: scheduler.horizon,
            zone: ref.watch(homeZoneProvider),
            defaultRing: const Duration(minutes: 1),
          ),
    ],
    busyMinutesByAlarm: {
      for (final a in ref.watch(userAlarmsProvider))
        if (a.busyMinutes > 0) a.id: a.busyMinutes,
    },
    locks: ref.watch(lockPeriodsProvider),
    settings: ref.watch(busySettingsProvider),
  );
});
