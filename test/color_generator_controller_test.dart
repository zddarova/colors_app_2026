import 'dart:math';

import 'package:colors_app_2026/data/random_color_generator.dart';
import 'package:colors_app_2026/ui/color_generator_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const fixedSeed = 42;

  ColorGeneratorController buildController() {
    return ColorGeneratorController(
      RandomColorGenerator(random: Random(fixedSeed)),
    );
  }

  group('ColorGeneratorController', () {
    test('starts white with an empty history', () {
      final controller = buildController();

      expect(controller.color, Colors.white);
      expect(controller.history, isEmpty);
    });

    test('generateColor changes the color, records history and notifies', () {
      final controller = buildController();
      var notifications = 0;
      controller.addListener(() => notifications++);

      controller.generateColor();

      expect(controller.color, isNot(Colors.white));
      expect(controller.history, [controller.color]);
      expect(notifications, 1);
    });

    test('generateColor keeps the newest color first in history', () {
      const generatedCount = 2;
      final controller = buildController();

      for (var i = 0; i < generatedCount; i++) {
        controller.generateColor();
      }

      expect(controller.history.first, controller.color);
      expect(controller.history, hasLength(generatedCount));
    });

    test('selectColor re-applies a color from history', () {
      final controller = buildController()
        ..generateColor()
        ..generateColor();
      final previous = controller.history.last;

      controller.selectColor(previous);

      expect(controller.color, previous);
    });
  });
}
