import 'package:kosher_dart/kosher_dart.dart';

import 'jewish_times.dart';
import 'place.dart';

/// When dawn (Alot Hashahar) is.
enum DawnOpinion {
  /// Sun 16.1° below the horizon.
  deg16,

  /// 72 fixed minutes before sunrise.
  min72,
}

/// The earliest time for talit and tefillin (Misheyakir).
enum TalitOpinion {
  /// Sun 11.5° below the horizon.
  deg11_5,

  /// Sun 10.2° below the horizon.
  deg10_2,
}

/// How the day's hours are counted for Shema and Tefila.
enum DayCount {
  /// Vilna Gaon: sunrise to sunset.
  gra,

  /// Magen Avraham: dawn to nightfall.
  mga,
}

/// The person's own tradition for the day's times. Nightfall follows the
/// end-of-Shabbat choice, so Shabbat and the Zemanim screen always agree.
class ZemanimOpinions {
  const ZemanimOpinions({
    this.dawn = DawnOpinion.deg16,
    this.talit = TalitOpinion.deg11_5,
    this.day = DayCount.gra,
  });

  final DawnOpinion dawn;
  final TalitOpinion talit;
  final DayCount day;

  ZemanimOpinions copyWith({DawnOpinion? dawn, TalitOpinion? talit, DayCount? day}) =>
      ZemanimOpinions(dawn: dawn ?? this.dawn, talit: talit ?? this.talit, day: day ?? this.day);

  Map<String, dynamic> toJson() => {'dawn': dawn.name, 'talit': talit.name, 'day': day.name};

  factory ZemanimOpinions.fromJson(Map<String, dynamic> j) {
    T pick<T extends Enum>(List<T> values, Object? name, T fallback) =>
        values.firstWhere((v) => v.name == name, orElse: () => fallback);
    return ZemanimOpinions(
      dawn: pick(DawnOpinion.values, j['dawn'], DawnOpinion.deg16),
      talit: pick(TalitOpinion.values, j['talit'], TalitOpinion.deg11_5),
      day: pick(DayCount.values, j['day'], DayCount.gra),
    );
  }
}

/// The times of the day, in order.
enum ZemanKind { alot, talit, sunrise, shema, tefila, midday, minhaGedola, plag, sunset, tzet, midnight }

class Zeman {
  const Zeman(this.kind, this.at);
  final ZemanKind kind;

  /// In UTC; null when the sun never gets that low that day.
  final DateTime? at;
}

/// The day's zemanim for [place] on [civilDay] (the place's own date),
/// worked out on the phone with KosherJava (kosher_dart, NOAA, sea level).
List<Zeman> zemanimFor(
  Place place,
  DateTime civilDay,
  ZemanimOpinions o, {
  HavdalahOpinion nightfall = HavdalahOpinion.sephardiLondon,
}) {
  final noon = DateTime.utc(civilDay.year, civilDay.month, civilDay.day, 12);
  final z = ComplexZmanimCalendar.intGeoLocation(
    GeoLocation.setLocation(place.name, place.latitude, place.longitude, noon),
  );
  final mga72 = o.dawn == DawnOpinion.min72;
  final shema = switch (o.day) {
    DayCount.gra => z.getSofZmanShmaGRA(),
    DayCount.mga => mga72 ? z.getSofZmanShmaMGA() : z.getSofZmanShmaMGA16Point1Degrees(),
  };
  final tefila = switch (o.day) {
    DayCount.gra => z.getSofZmanTfilaGRA(),
    DayCount.mga => mga72 ? z.getSofZmanTfilaMGA() : z.getSofZmanTfilaMGA16Point1Degrees(),
  };
  final midday = z.getChatzos();
  // Halachic midnight: twelve hours after midday.
  final midnight = midday?.add(const Duration(hours: 12));
  return [
    Zeman(ZemanKind.alot, (mga72 ? z.getAlos72() : z.getAlos16Point1Degrees())?.toUtc()),
    Zeman(
      ZemanKind.talit,
      (o.talit == TalitOpinion.deg11_5 ? z.getMisheyakir11Point5Degrees() : z.getMisheyakir10Point2Degrees())
          ?.toUtc(),
    ),
    Zeman(ZemanKind.sunrise, z.getSeaLevelSunrise()?.toUtc()),
    Zeman(ZemanKind.shema, shema?.toUtc()),
    Zeman(ZemanKind.tefila, tefila?.toUtc()),
    Zeman(ZemanKind.midday, midday?.toUtc()),
    Zeman(ZemanKind.minhaGedola, z.getMinchaGedola()?.toUtc()),
    Zeman(ZemanKind.plag, z.getPlagHamincha()?.toUtc()),
    Zeman(ZemanKind.sunset, z.getSeaLevelSunset()?.toUtc()),
    Zeman(ZemanKind.tzet, JewishTimes(place: place, havdalah: nightfall).nightfallOn(civilDay)),
    Zeman(ZemanKind.midnight, midnight?.toUtc()),
  ];
}
