import 'package:flutter/material.dart';

/// Consolidated time formatting utility.
/// Eliminates duplicate time formatting logic across the codebase.
class TimeFormatter {
  TimeFormatter._();

  /// Formats a [DateTime] to 12-hour format with AM/PM period.
  /// Example: "09:30 AM", "02:45 PM"
  /// Optional [amText] and [pmText] can be provided for localization.
  static String formatTime(
    DateTime time, {
    bool use24Hour = false,
    String amText = 'AM',
    String pmText = 'PM',
  }) {
    final int hour = time.hour;
    final int minute = time.minute;

    if (use24Hour) {
      return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
    }

    final String period = hour >= 12 ? pmText : amText;
    final int displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
  }

  /// Formats a [DateTime] to 12-hour format without AM/PM period.
  /// Example: "09:30", "02:45"
  static String formatTimeOnly(DateTime time) {
    final int hour = time.hour;
    final int minute = time.minute;
    final int displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }

  /// Returns the period string (AM/PM) for a given [DateTime].
  /// Optional [amText] and [pmText] can be provided for localization.
  static String getPeriod(
    DateTime time, {
    String amText = 'AM',
    String pmText = 'PM',
  }) {
    return time.hour >= 12 ? pmText : amText;
  }

  /// Formats a [Duration] to HH:MM:SS format.
  /// Example: "2:05:30", "0:45:12"
  static String formatDuration(Duration duration) {
    final int hours = duration.inHours;
    final int minutes = duration.inMinutes.remainder(60);
    final int seconds = duration.inSeconds.remainder(60);
    return '$hours:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  /// Formats a [Duration] to HH:MM:SS format with zero-padded hours.
  /// Example: "02:05:30", "00:45:12"
  static String formatCountdown(Duration duration) {
    final int hours = duration.inHours;
    final int minutes = duration.inMinutes.remainder(60);
    final int seconds = duration.inSeconds.remainder(60);
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  /// Formats a [Duration] to HH:MM format (no seconds).
  /// Example: "02:30", "00:45"
  static String formatDurationShort(Duration duration) {
    final int hours = duration.inHours;
    final int minutes = duration.inMinutes.remainder(60);
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}';
  }

  /// Calculates the remaining duration from now until a target time
  /// and returns it as a formatted HH:MM string.
  /// Returns "--:--" if target time is null, "00:00" if already passed.
  static String formatTimeRemaining(DateTime? targetTime) {
    if (targetTime == null) return '--:--';

    final int nowMillis = DateTime.now().millisecondsSinceEpoch;
    final int targetMillis = targetTime.millisecondsSinceEpoch;
    final int diffMillis = targetMillis - nowMillis;

    if (diffMillis <= 0) return '00:00';

    final int totalSeconds = diffMillis ~/ 1000;
    final int hours = totalSeconds ~/ 3600;
    final int minutes = (totalSeconds % 3600) ~/ 60;
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}';
  }

  /// Formats a [TimeOfDay] to 12-hour format with AM/PM period.
  /// Example: "9:30 AM", "2:45 PM"
  /// Optional [amText] and [pmText] can be provided for localization.
  static String formatTimeOfDay(
    TimeOfDay time, {
    String amText = 'AM',
    String pmText = 'PM',
  }) {
    final int hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final String minute = time.minute.toString().padLeft(2, '0');
    final String period = time.period == DayPeriod.am ? amText : pmText;
    return '$hour:$minute $period';
  }

  /// Placeholder string for unloaded times.
  static const String placeholder = '--:--';

  /// Placeholder string for countdown.
  static const String countdownPlaceholder = '--:--:--';
}
