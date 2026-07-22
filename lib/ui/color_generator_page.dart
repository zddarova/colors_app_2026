import 'package:colors_app_2026/data/random_color_generator.dart';
import 'package:colors_app_2026/l10n/generated/app_localizations.dart';
import 'package:colors_app_2026/ui/color_extensions.dart';
import 'package:colors_app_2026/ui/color_generator_controller.dart';
import 'package:colors_app_2026/ui/color_history_sheet.dart';
import 'package:flutter/material.dart';

/// Full-screen page that shows a greeting and changes its background to a new
/// random color whenever the user taps anywhere on the screen. A button opens
/// the history of previously generated colors.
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

  late final ColorGeneratorController _controller = ColorGeneratorController(
    widget.generator ?? RandomColorGenerator(),
  );

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, child) {
        final color = _controller.color;
        final textStyle = Theme.of(context).textTheme.headlineMedium?.copyWith(
          color: color.readableForeground,
        );

        return Scaffold(
          floatingActionButton: child,
          body: GestureDetector(
            onTap: _controller.generateColor,
            child: AnimatedContainer(
              key: const ValueKey('background'),
              duration: _transitionDuration,
              color: color,
              alignment: Alignment.center,
              child: Text(
                AppLocalizations.of(context).helloThere,
                style: textStyle,
              ),
            ),
          ),
        );
      },
      child: _HistoryButton(onPressed: _openHistory),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openHistory() {
    return showModalBottomSheet<void>(
      context: context,
      builder: (context) => ColorHistorySheet(
        colors: _controller.history,
        onSelected: (color) {
          _controller.selectColor(color);
          Navigator.of(context).pop();
        },
      ),
    );
  }
}

class _HistoryButton extends StatelessWidget {
  const _HistoryButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      tooltip: AppLocalizations.of(context).history,
      child: const Icon(Icons.history),
    );
  }
}
