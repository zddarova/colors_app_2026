import 'package:colors_app_2026/data/random_color_generator.dart';
import 'package:colors_app_2026/l10n/generated/app_localizations.dart';
import 'package:colors_app_2026/ui/color_contrast.dart';
import 'package:flutter/material.dart';

/// Full-screen page that shows a greeting and changes its background to a new
/// random color whenever the user taps anywhere on the screen.
class ColorGeneratorPage extends StatefulWidget {
  /// Creates the page. A custom [generator] can be injected for testing.
  const ColorGeneratorPage({super.key, this.generator});

  /// Color source used by the page; defaults to a real [RandomColorGenerator].
  final RandomColorGenerator? generator;

  @override
  State<ColorGeneratorPage> createState() => _ColorGeneratorPageState();
}

class _ColorGeneratorPageState extends State<ColorGeneratorPage> {
  static const Duration _transitionDuration = Duration(milliseconds: 350);

  late final RandomColorGenerator _generator =
      widget.generator ?? RandomColorGenerator();

  Color _color = Colors.white;

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.headlineMedium?.copyWith(
      color: _color.readableForeground,
    );

    return Scaffold(
      body: GestureDetector(
        onTap: _generateColor,
        child: AnimatedContainer(
          duration: _transitionDuration,
          color: _color,
          alignment: Alignment.center,
          child: Text(
            AppLocalizations.of(context).helloThere,
            style: textStyle,
          ),
        ),
      ),
    );
  }

  void _generateColor() {
    setState(() => _color = _generator.next());
  }
}
