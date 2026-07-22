import 'package:flutter/material.dart';

/// Contrast helpers for drawing readable content on top of a [Color].
extension ColorContrast on Color {
  /// Luminance above which black text stays more readable than white.
  static const double _contrastThreshold = 0.5;

  /// Black or white — whichever stays readable on top of this color.
  Color get readableForeground {
    return computeLuminance() > _contrastThreshold
        ? Colors.black
        : Colors.white;
  }
}
