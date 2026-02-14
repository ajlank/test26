import 'package:one_ummah/core/domain/entities/daily_prayer_times.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/domain/extensions/prayer_type_extension.dart';
import 'package:one_ummah/core/utils/date_utils.dart';

/// Use case to determine if a prayer can be tracked for a given date
///
/// Rules:
/// - Past dates: all prayers can be tracked
/// - Future dates: no prayers can be tracked
/// - Today: only prayers whose time has passed can be tracked
class CanTrackPrayerUseCase {
  /// Determines if a prayer can be tracked
  ///
  /// [prayerType] - The type of prayer to check
  /// [selectedDate] - The date for which tracking is being checked
  /// [currentTime] - The current time (for testability)
  /// [prayerTimes] - Optional prayer times for the selected date
  ///
  /// Returns true if the prayer can be tracked, false otherwise
  bool call({
    required PrayerType prayerType,
    required DateTime selectedDate,
    required DateTime currentTime,
    DailyPrayerTimes? prayerTimes,
  }) {
    final today = currentTime.dateOnly;
    final selected = selectedDate.dateOnly;

    // Past dates: all prayers can be tracked
    if (selected.isBefore(today)) return true;

    // Future dates: no prayers can be tracked
    if (selected.isAfter(today)) return false;

    // Today: only track prayers whose time has started
    if (prayerTimes == null) return false;

    final prayerTime = prayerType.getTimeFrom(prayerTimes);
    if (prayerTime == null) return false;

    return !currentTime.isBefore(prayerTime);
  }
}
