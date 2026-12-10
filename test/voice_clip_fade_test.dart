import 'package:flutter_test/flutter_test.dart';
import 'package:quando/features/sounds/domain/loudness.dart';

void main() {
  test('a 3 s clip with no fades plays at full volume from the start', () {
    final v = Loudness.standard.copyWith(fadeInSeconds: 0, fadeOutSeconds: 0).toVolumeSettings(30);
    expect(v.fadeSteps, isEmpty);
  });

  test('the default 10 s fade-in would hide a short clip', () {
    expect(Loudness.standard.toVolumeSettings(30).fadeSteps, isNotEmpty);
  });
}
