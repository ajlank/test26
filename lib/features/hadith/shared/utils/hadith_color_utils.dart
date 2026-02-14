import 'package:flutter/material.dart';

/// Extension methods for color conversion in the hadith feature.
/// This keeps Flutter framework dependencies in the presentation layer
/// while entities remain framework-agnostic.

/// Extension to convert nullable hex string to Color
extension HadithColorHexExtension on String? {
  /// Converts a hex color string (e.g., "#FF5733" or "FF5733") to a Flutter Color.
  /// Returns null if the string is null, empty, or invalid.
  Color? toColor() {
    if (this == null || this!.isEmpty) return null;
    try {
      String hex = this!.replaceAll('#', '');
      // Pad with 'F' if needed for alpha channel
      if (hex.length == 6) {
        hex = 'FF$hex';
      }
      return Color(int.parse(hex, radix: 16));
    } catch (_) {
      return null;
    }
  }

  /// Converts a hex color string to Color with a fallback.
  Color toColorOrDefault([Color fallback = Colors.grey]) {
    return toColor() ?? fallback;
  }
}

/// Extension to convert non-nullable hex string to Color
extension HadithColorHexNonNullExtension on String {
  /// Converts a hex color string (e.g., "#FF5733" or "FF5733") to a Flutter Color.
  /// Returns grey if invalid.
  Color toColorSafe([Color fallback = Colors.grey]) {
    if (isEmpty) return fallback;
    try {
      String hex = replaceAll('#', '');
      if (hex.length == 6) {
        hex = 'FF$hex';
      }
      return Color(int.parse(hex, radix: 16));
    } catch (_) {
      return fallback;
    }
  }
}

/// Extension to convert int color value to Color
extension HadithColorIntExtension on int {
  /// Converts an integer color value (ARGB format) to a Flutter Color.
  Color toColor() => Color(this);
}

/// Extension to convert nullable int color value to Color
extension HadithColorIntNullableExtension on int? {
  /// Converts a nullable integer color value to Color.
  /// Returns null if the int is null.
  Color? toColor() => this != null ? Color(this!) : null;

  /// Converts a nullable integer color value to Color with fallback.
  Color toColorOrDefault([Color fallback = Colors.grey]) {
    return this != null ? Color(this!) : fallback;
  }
}

/// Extension to convert Color to int for storage
extension HadithColorToIntExtension on Color {
  /// Converts a Flutter Color to an integer value for database storage.
  int toColorValue() => toARGB32();
}
