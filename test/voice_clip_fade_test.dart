import 'package:flutter_test/flutter_test.dart';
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
}
