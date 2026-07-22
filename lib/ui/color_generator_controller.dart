import 'package:colors_app_2026/data/random_color_generator.dart';
import 'package:flutter/material.dart';

/// Holds the current background color and the history of generated colors,
/// mutating them on demand and notifying listeners.
class ColorGeneratorController extends ChangeNotifier {
  final RandomColorGenerator _generator;
  final List<Color> _history = <Color>[];

  Color _color = Colors.white;

  /// The background color currently displayed to the user.
  Color get color => _color;

  /// Previously generated colors, newest first. Read-only for listeners.
  List<Color> get history => List.unmodifiable(_history);

  /// Creates a controller that draws colors from [_generator].
  ColorGeneratorController(this._generator);

  /// Generates a new random color, records it in [history] and notifies.
  void generateColor() {
    _color = _generator.next();
    _history.insert(0, _color);
    notifyListeners();
  }

  /// Re-applies a color picked from [history]. No-op if already shown.
  void selectColor(Color color) {
    if (color == _color) {
      return;
    }

    _color = color;
    notifyListeners();
  }
}
