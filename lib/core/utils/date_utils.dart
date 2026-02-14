/// DateTime extension utilities for date key operations
extension DateKeyExtension on DateTime {
  /// Converts DateTime to int key (YYYYMMDD format)
  int toDateKey() => year * 10000 + month * 100 + day;

  /// Returns date without time component
  DateTime get dateOnly => DateTime(year, month, day);

  /// Checks if this date is same day as other
  bool isSameDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;
}

/// Utility class for date key operations
class DateKeyUtils {
  DateKeyUtils._();

  /// Creates DateTime from int key (YYYYMMDD format)
  static DateTime fromDateKey(int dateKey) {
    final year = dateKey ~/ 10000;
    final month = (dateKey % 10000) ~/ 100;
    final day = dateKey % 100;
    return DateTime(year, month, day);
  }
}
