import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';
import 'package:one_ummah/features/tracker/domain/repositories/salah_tracker_repository.dart';

/// Use case to get tracker statistics
class GetTrackerStatisticsUseCase {
  final SalahTrackerRepository _repository;

  GetTrackerStatisticsUseCase({required SalahTrackerRepository repository})
    : _repository = repository;

  /// Get weekly completion count by prayer type
  Future<Map<PrayerType, int>> getWeeklyStats(DateTime weekStart) {
    return _repository.getWeeklyCompletionCount(weekStart);
  }

  /// Get monthly tracker data
  Future<Map<int, DailyTrackerSummary>> getMonthlyStats(int year, int month) {
    return _repository.getMonthlyTracker(year, month);
  }

  /// Get date range tracker data
  Future<List<DailyTrackerSummary>> getDateRangeStats(
    DateTime startDate,
    DateTime endDate,
  ) {
    return _repository.getTrackerForDateRange(startDate, endDate);
  }
}
