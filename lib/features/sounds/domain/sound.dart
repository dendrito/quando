import 'package:quando/l10n/l10n.dart';

import '../../../core/util/platform.dart';

/// A sound an alarm can ring with.
class AlarmSound {
  const AlarmSound({
    required this.id,
    required this.name,
    required this.path,
    this.builtIn = false,
    this.link,
    this.plays = false,
    this.playSeconds = 0,
    this.drive,
    this.repeats = false,
  });

  /// A Google Drive file shared by link. It streams from Drive, or plays from
  /// a downloaded copy when [path] is a local file.
  final String? drive;

  static String driveUrl(String id) =>
      'https://drive.usercontent.google.com/download?id=$id&export=download&confirm=t';

  bool get isDrive => drive != null;
  bool get offline => isDrive && !isRadio;

  final String id;
  final String name;

  /// `assets/sounds/x.wav` for built-in sounds, otherwise relative to the
  /// app's documents folder (what the alarm plugin expects), e.g.
  /// `sounds/abc.m4a`.
  final String path;

  /// Keep the stored cross-device choice stable while using a codec the Mac's
  /// native audio framework can decode for the same built-in recording.
  String get playbackPath => isMacOS && path.startsWith('assets/sounds/gentle_') && path.endsWith('.ogg')
      ? '${path.substring(0, path.length - 4)}.m4a'
      : path;
  final bool builtIn;

  /// A voice or recording rings once by default; true loops it until stopped.
  final bool repeats;

  /// Your own recording or file (a Drive file too, even when streamed), or a
  /// bundled voice: played once, with no
  /// spoken reminder over it. The built-in tones and radio are not.
  bool get isRecorded => !isLink && (isDrive || (!isRadio && (id.startsWith('mine.') || !builtIn)));

  /// A song or playlist in another app, e.g. a Spotify or SoundCloud link.
  /// The alarm rings with [path] (a built-in sound), then opens this when
  /// you stop it.
  final String? link;

  bool get isLink => link != null;

  /// The song itself is the alarm: its app opens and plays it when the
  /// alarm goes off, and [path] rings only if it stays silent. Otherwise
  /// [path] rings and Stop opens the song.
  final bool plays;

  /// Quando pauses the song after this long. 0 = it plays until you stop it.
  final int playSeconds;

  static const playLengths = [0, 5, 15, 30, 60, 300, 900];

  /// "Until you stop it", "5 s", "1 min"…
  static String playLength(int s) =>
      s == 0 ? l10n.untilYouStopIt : (s < 60 ? l10n.secondsShort(s) : l10n.minutesShort(s ~/ 60));

  /// An online radio station: [path] is the stream's address. If it can't
  /// connect, the phone's alarm sound rings instead.
  bool get isRadio => path.startsWith('http://') || path.startsWith('https://');

  /// "Spotify", "SoundCloud", "YouTube"… for a link sound.
  String? get linkApp {
    final l = link?.toLowerCase();
    if (l == null) return null;
    if (l.startsWith('quando-music:')) return 'Apple Music';
    for (final (k, v) in const [
      ('spotify', 'Spotify'),
      ('soundcloud', 'SoundCloud'),
      ('music.youtube', 'YouTube Music'),
      ('youtu', 'YouTube'),
      ('music.apple', 'Apple Music'),
      ('deezer', 'Deezer'),
      ('tidal', 'Tidal'),
      ('pandora', 'Pandora'),
      ('bandcamp', 'Bandcamp'),
    ]) {
      if (l.contains(k)) return v;
    }
    return Uri.tryParse(link!)?.host.replaceFirst('www.', '');
  }

  AlarmSound rename(String name) => copyWith(name: name);

  AlarmSound copyWith({String? name, String? path, bool? plays, int? playSeconds, bool? repeats}) =>
      AlarmSound(
        id: id,
        name: name ?? this.name,
        path: path ?? this.path,
        builtIn: builtIn,
        link: link,
        plays: plays ?? this.plays,
        playSeconds: playSeconds ?? this.playSeconds,
        drive: drive,
        repeats: repeats ?? this.repeats,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'path': path,
    'link': ?link,
    if (plays) 'plays': true,
    if (playSeconds > 0) 'playSeconds': playSeconds,
    if (repeats) 'repeats': true,
  };

  factory AlarmSound.fromJson(Map<String, dynamic> j) => AlarmSound(
    id: j['id'] as String,
    name: j['name'] as String,
    path: j['path'] as String,
    link: j['link'] as String?,
    plays: j['plays'] as bool? ?? false,
    playSeconds: (j['playSeconds'] as num?)?.toInt() ?? 0,
    repeats: j['repeats'] as bool? ?? false,
  );

  static List<AlarmSound> get builtIns => [
    AlarmSound(
      id: 'builtin.chime',
      name: l10n.soundSoftChime,
      path: 'assets/sounds/soft_chime.wav',
      builtIn: true,
    ),
    AlarmSound(
      id: 'builtin.rise',
      name: l10n.soundMorningRise,
      path: 'assets/sounds/morning_rise.wav',
      builtIn: true,
    ),
    AlarmSound(
      id: 'builtin.beep',
      name: l10n.soundClassicBeep,
      path: 'assets/sounds/classic_beep.wav',
      builtIn: true,
    ),
  ];

  /// Curió's own voice recordings for Meu Quando?'s Shabbat alarms: Iris
  /// Lettieri counts down to candle lighting and Havdalah, Craque Daniel
  /// says "Shabat shalom" and "Shabua tob". Bundled in the Mine build only.
  /// False in CI builds, where the gitignored mp3s are missing.
  static bool mineVoicesBundled = false;

  static List<AlarmSound> get mineVoices => [
    for (final (m, label) in [(120, '2 h'), (60, '1 h'), (30, '30 min'), (15, '15 min'), (5, '5 min')])
      AlarmSound(
        id: 'mine.velas.$m',
        name: 'Velas · $label · Iris',
        path: 'assets/mine/velas_$m.mp3',
        builtIn: true,
      ),
    AlarmSound(
      id: 'mine.shabat',
      name: 'Shabat shalom · Daniel',
      path: 'assets/mine/shabat_shalom.mp3',
      builtIn: true,
    ),
    AlarmSound(
      id: 'mine.chag',
      name: 'Shabbat shalom, chag sameach',
      path: 'assets/mine/chag_sameach.mp3',
      builtIn: true,
    ),
    AlarmSound(
      id: 'mine.chanukah',
      name: 'Shabbat shalom, Chanukah sameach',
      path: 'assets/mine/chanuka_sameach.mp3',
      builtIn: true,
    ),
    AlarmSound(
      id: 'mine.jejum',
      name: 'Jejum de caxerut · Daniel',
      path: 'assets/mine/jejum_comecou.mp3',
      builtIn: true,
    ),
    AlarmSound(
      id: 'mine.shabua',
      name: 'Shabua tob · Daniel',
      path: 'assets/mine/shabua_tob.mp3',
      builtIn: true,
    ),
  ];

  /// Soft, looping lead-up sounds for the gentle wake-up only; they are not
  /// alarm sounds. Made for Quando by tool/gen_gentle_sounds.py.
  static List<AlarmSound> get calm => [
    AlarmSound(id: 'calm.city', name: l10n.calmCity, path: 'assets/sounds/gentle_city.ogg', builtIn: true),
    AlarmSound(id: 'calm.birds', name: l10n.calmBirds, path: 'assets/sounds/gentle_birds.ogg', builtIn: true),
    AlarmSound(id: 'calm.waves', name: l10n.calmWaves, path: 'assets/sounds/gentle_waves.ogg', builtIn: true),
    AlarmSound(id: 'calm.rain', name: l10n.calmRain, path: 'assets/sounds/gentle_rain.ogg', builtIn: true),
    AlarmSound(
      id: 'calm.stream',
      name: l10n.calmStream,
      path: 'assets/sounds/gentle_stream.ogg',
      builtIn: true,
    ),
    AlarmSound(id: 'calm.wind', name: l10n.calmWind, path: 'assets/sounds/gentle_wind.ogg', builtIn: true),
    AlarmSound(id: 'calm.fire', name: l10n.calmFire, path: 'assets/sounds/gentle_fire.ogg', builtIn: true),
    AlarmSound(id: 'calm.night', name: l10n.calmNight, path: 'assets/sounds/gentle_night.ogg', builtIn: true),
  ];

  /// Who recorded the calm sounds, as their licences ask.
  static List<(String, String, String)> get calmCredits => [
    (l10n.calmCity, 'gezortenplotz, freesound.org', 'CC BY'),
    (l10n.calmBirds, 'kvgarlic, freesound.org', 'CC0'),
    (l10n.calmWaves, 'Luftrum, freesound.org', 'CC BY'),
    (l10n.calmRain, 'alex36917, freesound.org', 'CC BY'),
    (l10n.calmStream, 'gluckose, freesound.org', 'CC0'),
    (l10n.calmWind, 'felix.blume, freesound.org', 'CC0'),
    (l10n.calmFire, 'ezwa, soundbible.com', l10n.publicDomain),
    (l10n.calmNight, 'Lisa Redfern, soundbible.com', l10n.publicDomain),
  ];
}
