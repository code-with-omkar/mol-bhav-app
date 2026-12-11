import 'package:flutter/painting.dart';

/// Brand colours for the MolBhav mark. Map these onto the existing theme
/// tokens instead of duplicating them; they are listed here so the mark is
/// self-contained.
abstract final class MbBrandPalette {
  /// Brand green: launcher background, native splash, primary actions.
  static const Color forest = Color(0xFF1F6F4A);

  /// Text and dark surfaces.
  static const Color ink = Color(0xFF14261F);

  /// Light surfaces.
  static const Color cream = Color(0xFFFBF8F1);

  /// "Right price" amber. Used for the left leaf and highlights.
  static const Color amber = Color(0xFFF2A62B);

  /// Light lime used on dark or green backgrounds.
  static const Color lime = Color(0xFFBFE88F);

  /// Gradient stops used by [MbLogoPainter].
  static const Color gradientDeep = Color(0xFF14583A);
  static const Color gradientBright = Color(0xFF3DB070);
  static const Color amberLight = Color(0xFFFFD06B);
  static const Color limeStrong = Color(0xFF9BD13F);
  static const Color limeSoft = Color(0xFFC8EA7A);
}
