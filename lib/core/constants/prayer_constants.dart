import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';

/// Centralized constants for prayer time calculations.
/// Eliminates magic numbers scattered throughout the codebase.
class PrayerConstants {
  PrayerConstants._();

  // ─────────────────────────────────────────────────────────────────
  // Prohibited Time Offsets (in minutes)
  // ─────────────────────────────────────────────────────────────────

  /// Minutes after sunrise when the morning prohibited time ends.
  static const int sunriseProhibitedEndMinutes = 15;

  /// Minutes before Dhuhr when the noon prohibited time starts.
  static const int dhuhrProhibitedStartMinutes = 5;

  /// Minutes before Maghrib when the evening prohibited time starts.
  static const int maghribProhibitedStartMinutes = 15;

  // ─────────────────────────────────────────────────────────────────
  // Fasting Time Offsets (in minutes)
  // ─────────────────────────────────────────────────────────────────

  /// Minutes before Fajr when Suhoor (Sahri) ends.
  static const int suhoorEndBeforeFajrMinutes = 10;

  // ─────────────────────────────────────────────────────────────────
  // Prayer Names
  // ─────────────────────────────────────────────────────────────────

  /// Display names for each prayer type.
  static const Map<PrayerType, String> prayerNames = {
    PrayerType.fajr: 'Fajr',
    PrayerType.sunrise: 'Sunrise',
    PrayerType.dhuhr: 'Dhuhr',
    PrayerType.asr: 'Asr',
    PrayerType.sunset: 'Sunset',
    PrayerType.maghrib: 'Maghrib',
    PrayerType.isha: 'Isha',
  };

  /// Returns the display name for a prayer type.
  static String getPrayerName(PrayerType type) {
    return prayerNames[type] ?? '';
  }

  // ─────────────────────────────────────────────────────────────────
  // Prohibited Time Labels
  // ─────────────────────────────────────────────────────────────────

  /// Label for the morning prohibited time (after Fajr until sunrise + offset).
  static const String morningProhibitedLabel = 'Morning';

  /// Label for the noon prohibited time (around Zawal/solar noon).
  static const String noonProhibitedLabel = 'Noon';

  /// Label for the evening prohibited time (before Maghrib).
  static const String eveningProhibitedLabel = 'Evening';

  // ─────────────────────────────────────────────────────────────────
  // Fasting Labels
  // ─────────────────────────────────────────────────────────────────

  /// Label for Suhoor (pre-dawn meal).
  static const String suhoorLabel = 'Suhoor';

  /// Label for Iftar (breaking fast).
  static const String iftarLabel = 'Iftar';

  // ─────────────────────────────────────────────────────────────────
  // Weekday Names (English)
  // ─────────────────────────────────────────────────────────────────

  /// List of weekday names starting from Monday (index 0).
  /// Usage: weekdays[dateTime.weekday - 1]
  static const List<String> weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  /// Returns the weekday name for a given [DateTime].
  static String getWeekdayName(DateTime date) {
    return weekdays[date.weekday - 1];
  }

  // ─────────────────────────────────────────────────────────────────
  // Month Names (English)
  // ─────────────────────────────────────────────────────────────────

  /// List of month names starting from January (index 0).
  /// Usage: months[dateTime.month - 1]
  static const List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  /// Returns the month name for a given [DateTime].
  static String getMonthName(DateTime date) {
    return months[date.month - 1];
  }

  // ─────────────────────────────────────────────────────────────────
  // UI Constants
  // ─────────────────────────────────────────────────────────────────

  /// Title for prohibited times bottom sheet/dialog.
  static const String prohibitedTimesTitle = 'Salah Prohibited Time';

  /// Placeholder for unloaded time values.
  static const String timePlaceholder = '--:--';

  // ─────────────────────────────────────────────────────────────────
  // Animation Durations
  // ─────────────────────────────────────────────────────────────────

  /// Standard animation duration for prayer-related UI elements.
  static const Duration animationDuration = Duration(milliseconds: 200);

  // ─────────────────────────────────────────────────────────────────
  // Tracker Constants
  // ─────────────────────────────────────────────────────────────────

  /// Number of main obligatory prayers per day.
  static const int mainPrayersPerDay = 5;

  /// Days in a week (for weekly tracker calculations).
  static const int daysInWeek = 7;

  /// Total main prayers in a week.
  static const int weeklyPrayersTotal = mainPrayersPerDay * daysInWeek;
}
