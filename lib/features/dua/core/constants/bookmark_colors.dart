import 'dart:ui';

/// Provides a collection of predefined colors for bookmark folders.
///
/// This class contains a curated list of Material Design inspired colors
/// that can be used for categorizing and visually distinguishing
/// bookmark folders in the Dua feature.
///
/// Usage:
/// ```dart
/// final colors = BookmarkColors.defaultColors;
/// final firstColor = BookmarkColors.defaultColors.first;
/// ```
class BookmarkColors {
  BookmarkColors._();

  /// Default list of colors available for bookmark folders.
  ///
  /// Contains 13 carefully selected colors that provide good visual
  /// distinction while maintaining a cohesive aesthetic.
  static const List<Color> defaultColors = [
    Color(0xff66BB6A), // Green
    Color(0xff7986CB), // Indigo
    Color(0xff4FC3F7), // Light Blue
    Color(0xff4DB6AC), // Teal
    Color(0xff9CCC65), // Light Green
    Color(0xffDCE775), // Lime
    Color(0xffFFB74D), // Orange
    Color(0xffFF8A65), // Deep Orange
    Color(0xffBA68C8), // Purple
    Color(0xffF06292), // Pink
    Color(0xffE57373), // Red
    Color(0xffBCAAA4), // Brown
    Color(0xff90A4AE), // Blue Grey
  ];
}
