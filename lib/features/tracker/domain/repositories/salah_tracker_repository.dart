import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';
import 'package:one_ummah/features/tracker/domain/entities/salah_tracker_entry.dart';

/// Repository interface for Salah tracker operations
abstract class SalahTrackerRepository {
  /// Get tracker entries for a specific date
  Future<DailyTrackerSummary> getTrackerForDate(DateTime date);

  /// Get tracker entries for a date range
  Future<List<DailyTrackerSummary>> getTrackerForDateRange(
    DateTime startDate,
    DateTime endDate,
  );

  /// Update or create a tracker entry
  Future<SalahTrackerEntry> updateTrackerEntry({
    required DateTime date,
    required PrayerType prayerType,
    required TrackerStatus status,
  });

  /// Toggle prayer completion status
  Future<SalahTrackerEntry> togglePrayerCompletion({
    required DateTime date,
    required PrayerType prayerType,
  });

  /// Get weekly statistics
  Future<Map<PrayerType, int>> getWeeklyCompletionCount(DateTime weekStart);

  /// Get monthly statistics
  Future<Map<int, DailyTrackerSummary>> getMonthlyTracker(int year, int month);

  /// Stream of tracker updates for a specific date
  Stream<DailyTrackerSummary> watchTrackerForDate(DateTime date);
}
