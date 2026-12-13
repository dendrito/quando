import 'package:flutter_test/flutter_test.dart';
import 'package:quando/features/ringing/ring_payload.dart';
import 'package:quando/features/sounds/domain/loudness.dart';

void main() {
  test('no fade-in plays at full volume from the start; a chosen fade still applies', () {
    final plain = Loudness.standard.copyWith(fadeInSeconds: 0).toVolumeSettings(30);
    expect(plain.fadeSteps, isEmpty);
    final chosen = Loudness.standard.copyWith(fadeInSeconds: 8).toVolumeSettings(30);
    expect(chosen.fadeSteps, isNotEmpty);
  });

  test('a loudness with no volume set plays at the phone volume', () {
    final v = const Loudness(volume: null).toVolumeSettings(30);
    expect(v.volume, isNull);
    expect(const Loudness(volume: 100).toVolumeSettings(30).volume, 1.0);
  });

  test('a voice clip drops a saved fade', () {
    const faded = RingPayload(
      title: 't',
      body: 'b',
      ringSeconds: 60,
      loudness: Loudness(volume: 80, fadeInSeconds: 10, fadeOutSeconds: 5),
    );
    final clip = faded.withoutFades();
    expect(clip.loudness.fadeInSeconds, 0);
    expect(clip.loudness.fadeOutSeconds, 0);
    expect(clip.loudness.volume, 80);
  });
}
