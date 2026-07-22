import 'package:colors_app_2026/l10n/generated/app_localizations.dart';
import 'package:colors_app_2026/ui/color_extensions.dart';
import 'package:flutter/material.dart';

/// Bottom sheet that lists previously generated colors with their hex codes.
class ColorHistorySheet extends StatelessWidget {
  /// Creates the sheet.
  const ColorHistorySheet({
    required this.colors,
    required this.onSelected,
    super.key,
  });

  /// Colors to display, newest first.
  final List<Color> colors;

  /// Called with the color the user taps.
  final ValueChanged<Color> onSelected;

  static const double _verticalPadding = 8;
  static const double _horizontalPadding = 16;
  static const double _maxHeightFraction = 0.5;

  @override
  Widget build(BuildContext context) {
    if (colors.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(_horizontalPadding),
        child: Center(child: Text(AppLocalizations.of(context).noColorsYet)),
      );
    }

    final maxHeight = MediaQuery.sizeOf(context).height * _maxHeightFraction;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: ListView(
        shrinkWrap: true,
        padding: EdgeInsets.fromLTRB(
          _horizontalPadding,
          _verticalPadding,
          _horizontalPadding,
          _verticalPadding + bottomInset,
        ),
        children: [
          for (final color in colors)
            _ColorRow(color: color, onTap: () => onSelected(color)),
        ],
      ),
    );
  }
}

class _ColorRow extends StatelessWidget {
  const _ColorRow({required this.color, required this.onTap});

  final Color color;
  final VoidCallback onTap;

  static const double _swatchSize = 40;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: _swatchSize,
        height: _swatchSize,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.black12),
        ),
      ),
      title: Text(color.hexCode),
    );
  }
}
