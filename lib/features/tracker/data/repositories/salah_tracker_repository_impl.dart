import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/utils/date_utils.dart';
import 'package:one_ummah/features/tracker/data/datasources/salah_tracker_local_datasource.dart';
import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';
import 'package:one_ummah/features/tracker/domain/entities/salah_tracker_entry.dart';
import 'package:one_ummah/features/tracker/domain/repositories/salah_tracker_repository.dart';

/// Implementation of SalahTrackerRepository
class SalahTrackerRepositoryImpl implements SalahTrackerRepository {
  final SalahTrackerLocalDataSource _localDataSource;

  SalahTrackerRepositoryImpl({
    required SalahTrackerLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  /// Convert list of entries to DailyTrackerSummary
  DailyTrackerSummary _toSummary(
    DateTime date,
    List<SalahTrackerEntry> entries,
  ) {
    final Map<PrayerType, SalahTrackerEntry> entriesMap = {};

    // Initialize with pending entries for all main prayers
    for (final type in DailyTrackerSummary.mainPrayers) {
      entriesMap[type] = SalahTrackerEntry(
        date: date,
        prayerType: type,
        status: TrackerStatus.pending,
      );
    }

    // Override with actual entries
    for (final entry in entries) {
      if (DailyTrackerSummary.mainPrayers.contains(entry.prayerType)) {
        entriesMap[entry.prayerType] = entry;
      }
    }

    return DailyTrackerSummary(date: date, entries: entriesMap);
  }

  @override
  Future<DailyTrackerSummary> getTrackerForDate(DateTime date) async {
    final entries = await _localDataSource.getEntriesForDate(date);
    return _toSummary(date, entries);
  }

  @override
  Future<List<DailyTrackerSummary>> getTrackerForDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final entries = await _localDataSource.getEntriesForDateRange(
      startDate,
      endDate,
    );

    // Group entries by date
    final Map<int, List<SalahTrackerEntry>> entriesByDate = {};
    for (final entry in entries) {
      final key = entry.dateKey;
      entriesByDate.putIfAbsent(key, () => []).add(entry);
    }

    // Create summaries for each day in range
    final List<DailyTrackerSummary> summaries = [];
    DateTime current = DateTime(startDate.year, startDate.month, startDate.day);
    final DateTime end = DateTime(endDate.year, endDate.month, endDate.day);

    while (!current.isAfter(end)) {
      final key = current.toDateKey();
      final dayEntries = entriesByDate[key] ?? [];
      summaries.add(_toSummary(current, dayEntries));
      current = current.add(const Duration(days: 1));
    }

    return summaries;
  }

  @override
  Future<SalahTrackerEntry> updateTrackerEntry({
    required DateTime date,
    required PrayerType prayerType,
    required TrackerStatus status,
  }) async {
    return _localDataSource.updateEntryStatus(
      date: date,
      prayerType: prayerType,
      status: status,
    );
  }

  @override
  Future<SalahTrackerEntry> togglePrayerCompletion({
    required DateTime date,
    required PrayerType prayerType,
  }) async {
    final entry = await _localDataSource.getOrCreateEntry(
      date: date,
      prayerType: prayerType,
    );

    final newStatus = entry.status == TrackerStatus.completed
        ? TrackerStatus.pending
        : TrackerStatus.completed;

    return _localDataSource.updateEntryStatus(
      date: date,
      prayerType: prayerType,
      status: newStatus,
    );
  }

  @override
  Future<Map<PrayerType, int>> getWeeklyCompletionCount(
    DateTime weekStart,
  ) async {
    final weekEnd = weekStart.add(const Duration(days: 6));
    return _localDataSource.getCompletionCountByPrayerType(weekStart, weekEnd);
  }

  @override
  Future<Map<int, DailyTrackerSummary>> getMonthlyTracker(
    int year,
    int month,
  ) async {
    final startDate = DateTime(year, month, 1);
    final endDate = DateTime(year, month + 1, 0); // Last day of month

    final summaries = await getTrackerForDateRange(startDate, endDate);

    final Map<int, DailyTrackerSummary> result = {};
    for (final summary in summaries) {
      result[summary.date.day] = summary;
    }

    return result;
  }

  @override
  Stream<DailyTrackerSummary> watchTrackerForDate(DateTime date) {
    return _localDataSource
        .watchEntriesForDate(date)
        .map((entries) => _toSummary(date, entries));
  }
}
