import 'package:flutter/material.dart';

/// Presentation helpers for a [Color].
extension ColorExtensions on Color {
  static const double _contrastThreshold = 0.5;
  static const int _hexRadix = 16;
  static const int _byteMask = 0xFF;
  static const int _channelDigits = 2;
  static const int _redShift = 16;
  static const int _greenShift = 8;

  /// Black or white — whichever stays readable on top of this color.
  Color get readableForeground {
    return computeLuminance() > _contrastThreshold
        ? Colors.black
        : Colors.white;
  }

  /// The color as an uppercase `#RRGGBB` hex string.
  String get hexCode {
    final argb = toARGB32();
    final red = (argb >> _redShift) & _byteMask;
    final green = (argb >> _greenShift) & _byteMask;
    final blue = argb & _byteMask;

    return '#${_channelHex(red)}${_channelHex(green)}${_channelHex(blue)}';
  }

  String _channelHex(int channel) {
    return channel
        .toRadixString(_hexRadix)
        .toUpperCase()
        .padLeft(_channelDigits, '0');
  }
}
