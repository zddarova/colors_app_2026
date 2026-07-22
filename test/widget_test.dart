import 'dart:math';

import 'package:colors_app_2026/data/random_color_generator.dart';
import 'package:colors_app_2026/l10n/generated/app_localizations.dart';
import 'package:colors_app_2026/ui/color_generator_page.dart';
import 'package:colors_app_2026/ui/color_history_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const fixedSeed = 7;
  const backgroundKey = ValueKey('background');

  Widget buildApp() {
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: ColorGeneratorPage(
        generator: RandomColorGenerator(random: Random(fixedSeed)),
      ),
    );
  }

  Color? backgroundOf(WidgetTester tester) {
    final decoration = tester
        .widget<AnimatedContainer>(find.byKey(backgroundKey))
        .decoration;

    return decoration is BoxDecoration ? decoration.color : null;
  }

  testWidgets('shows the greeting in the center', (tester) async {
    await tester.pumpWidget(buildApp());

    expect(find.text('Hello there'), findsOneWidget);
  });

  testWidgets('changes the background color when tapped', (tester) async {
    await tester.pumpWidget(buildApp());
    final initial = backgroundOf(tester);

    await tester.tap(find.byKey(backgroundKey));
    await tester.pump();

    expect(backgroundOf(tester), isNot(initial));
  });

  testWidgets('opens the history sheet from the history button', (
    tester,
  ) async {
    await tester.pumpWidget(buildApp());
    await tester.tap(find.byKey(backgroundKey));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.history));
    await tester.pumpAndSettle();

    expect(find.byType(ColorHistorySheet), findsOneWidget);
    expect(find.textContaining('#'), findsOneWidget);
  });
}
