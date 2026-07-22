import 'dart:math';
import 'dart:ui';

/// Produces fully opaque colors with independent, uniformly random channels.
class RandomColorGenerator {
  /// Exclusive upper bound for [Random.nextInt]; yields channel values 0..255.
  static const int _channelBound = 256;

  /// Alpha value of a fully opaque color.
  static const int _opaqueAlpha = 255;

  final Random _random;

  /// Creates a generator. Inject a seeded [Random] to get reproducible output,
  /// which keeps the generation logic testable.
  RandomColorGenerator({Random? random}) : _random = random ?? Random();

  /// Returns a new random opaque [Color].
  Color next() {
    final red = _random.nextInt(_channelBound);
    final green = _random.nextInt(_channelBound);
    final blue = _random.nextInt(_channelBound);

    return Color.fromARGB(_opaqueAlpha, red, green, blue);
  }
}
