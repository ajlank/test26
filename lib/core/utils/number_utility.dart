/// Extension methods for numeric types
library;

/// Extension for int to provide duration helpers
extension IntNumberExtensions on int {
  /// Convert int to Duration in milliseconds
  /// Example: `500.inMilliseconds` returns `Duration(milliseconds: 500)`
  Duration get inMilliseconds => Duration(milliseconds: this);

  /// Convert int to Duration in seconds
  Duration get inSeconds => Duration(seconds: this);

  /// Convert int to Duration in minutes
  Duration get inMinutes => Duration(minutes: this);
}

/// Extension for double to provide duration helpers
extension DoubleNumberExtensions on double {
  /// Convert double to Duration in milliseconds
  Duration get inMilliseconds => Duration(milliseconds: round());

  /// Convert double to Duration in seconds
  Duration get inSeconds => Duration(milliseconds: (this * 1000).round());
}

/// Number converter for localization
class NumberConverter {
  NumberConverter._();

  /// Bengali number map
  static const Map<String, String> _bengaliNumbers = {
    '0': '০',
    '1': '১',
    '2': '২',
    '3': '৩',
    '4': '৪',
    '5': '৫',
    '6': '৬',
    '7': '৭',
    '8': '৮',
    '9': '৯',
  };

  /// Convert number string to localized format
  static String convertNumber({
    required String number,
    required String locale,
  }) {
    if (locale == 'bn') {
      return number.split('').map((char) {
        return _bengaliNumbers[char] ?? char;
      }).join();
    }
    return number;
  }
}
