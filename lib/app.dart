import 'package:colors_app_2026/l10n/generated/app_localizations.dart';
import 'package:colors_app_2026/ui/color_generator_page.dart';
import 'package:flutter/material.dart';

/// Root application widget.
class App extends StatelessWidget {
  /// Creates the app.
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Colors',
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: ColorGeneratorPage(),
    );
  }
}
