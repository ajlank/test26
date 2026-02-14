/// Constants for the Salah Tracker feature
class TrackerConstants {
  TrackerConstants._();

  /// Number of main daily prayers (Fajr, Dhuhr, Asr, Maghrib, Isha)
  static const int mainPrayersCount = 5;

  /// Days in a week
  static const int daysInWeek = 7;

  /// Total possible prayers per week
  static const int weeklyPrayersTotal = mainPrayersCount * daysInWeek;

  /// Standard animation duration for tracker widgets
  static const Duration animationDuration = Duration(milliseconds: 200);
}
