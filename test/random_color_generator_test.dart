import 'dart:math';

import 'package:colors_app_2026/data/random_color_generator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const fixedSeed = 42;
  const sampleCount = 1000;
  const distinctSampleCount = 10;
  const opaqueAlpha = 1.0;

  group('RandomColorGenerator', () {
    test('always produces fully opaque colors', () {
      final generator = RandomColorGenerator(random: Random(fixedSeed));

      for (var i = 0; i < sampleCount; i++) {
        expect(generator.next().a, opaqueAlpha);
      }
    });

    test('is reproducible for a fixed seed', () {
      final first = RandomColorGenerator(random: Random(fixedSeed)).next();
      final second = RandomColorGenerator(random: Random(fixedSeed)).next();

      expect(first, second);
    });

    test('produces different colors across calls', () {
      final generator = RandomColorGenerator(random: Random(fixedSeed));

      final colors = {
        for (var i = 0; i < distinctSampleCount; i++) generator.next(),
      };

      expect(colors.length, greaterThan(1));
    });
  });
}
