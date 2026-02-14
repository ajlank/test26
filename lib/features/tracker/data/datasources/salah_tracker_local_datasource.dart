import 'package:drift/drift.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/utils/date_utils.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database.dart';
import 'package:one_ummah/features/tracker/data/mappers/tracker_mappers.dart';
import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';
import 'package:one_ummah/features/tracker/domain/entities/salah_tracker_entry.dart';

/// Local data source for Salah tracker using Drift database
class SalahTrackerLocalDataSource {
  final UserDataDatabase _database;

  SalahTrackerLocalDataSource({required UserDataDatabase database})
    : _database = database;

  /// Convert database data to domain entity
  SalahTrackerEntry _toEntity(SalahTrackerData data) {
    return SalahTrackerEntry(
      id: data.id,
      date: DateKeyUtils.fromDateKey(data.dateKey),
      prayerType: PrayerTypeMapper.fromInt(data.prayerType),
      status: TrackerStatusMapper.fromInt(data.status),
      completedAt: data.completedAt,
    );
  }

  /// Get all tracker entries for a specific date
  Future<List<SalahTrackerEntry>> getEntriesForDate(DateTime date) async {
    final int dateKey = date.toDateKey();
    final query = _database.select(_database.salahTrackers)
      ..where((tbl) => tbl.dateKey.equals(dateKey));
    final results = await query.get();
    return results.map(_toEntity).toList();
  }

  /// Get tracker entries for a date range
  Future<List<SalahTrackerEntry>> getEntriesForDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final int startKey = startDate.toDateKey();
    final int endKey = endDate.toDateKey();
    final query = _database.select(_database.salahTrackers)
      ..where((tbl) => tbl.dateKey.isBetweenValues(startKey, endKey));
    final results = await query.get();
    return results.map(_toEntity).toList();
  }

  /// Get or create a tracker entry for a specific prayer
  Future<SalahTrackerEntry> getOrCreateEntry({
    required DateTime date,
    required PrayerType prayerType,
  }) async {
    final int dateKey = date.toDateKey();
    final int prayerTypeInt = PrayerTypeMapper.toInt(prayerType);

    final query = _database.select(_database.salahTrackers)
      ..where(
        (tbl) =>
            tbl.dateKey.equals(dateKey) & tbl.prayerType.equals(prayerTypeInt),
      );

    final existing = await query.getSingleOrNull();
    if (existing != null) {
      return _toEntity(existing);
    }

    // Create new entry
    final now = DateTime.now();
    final id = await _database
        .into(_database.salahTrackers)
        .insert(
          SalahTrackersCompanion.insert(
            dateKey: dateKey,
            prayerType: prayerTypeInt,
            status: const Value(0),
            createdAt: now,
            updatedAt: now,
          ),
        );

    return SalahTrackerEntry(
      id: id,
      date: date,
      prayerType: prayerType,
      status: TrackerStatus.pending,
    );
  }

  /// Update tracker entry status
  Future<SalahTrackerEntry> updateEntryStatus({
    required DateTime date,
    required PrayerType prayerType,
    required TrackerStatus status,
  }) async {
    final int dateKey = date.toDateKey();
    final int prayerTypeInt = PrayerTypeMapper.toInt(prayerType);
    final now = DateTime.now();
    final DateTime? completedAt = status == TrackerStatus.completed
        ? now
        : null;

    // Check if entry exists
    final query = _database.select(_database.salahTrackers)
      ..where(
        (tbl) =>
            tbl.dateKey.equals(dateKey) & tbl.prayerType.equals(prayerTypeInt),
      );

    final existing = await query.getSingleOrNull();

    if (existing != null) {
      // Update existing
      await (_database.update(_database.salahTrackers)..where(
            (tbl) =>
                tbl.dateKey.equals(dateKey) &
                tbl.prayerType.equals(prayerTypeInt),
          ))
          .write(
            SalahTrackersCompanion(
              status: Value(TrackerStatusMapper.toInt(status)),
              completedAt: Value(completedAt),
              updatedAt: Value(now),
            ),
          );

      return SalahTrackerEntry(
        id: existing.id,
        date: date,
        prayerType: prayerType,
        status: status,
        completedAt: completedAt,
      );
    } else {
      // Insert new
      final id = await _database
          .into(_database.salahTrackers)
          .insert(
            SalahTrackersCompanion.insert(
              dateKey: dateKey,
              prayerType: prayerTypeInt,
              status: Value(TrackerStatusMapper.toInt(status)),
              completedAt: Value(completedAt),
              createdAt: now,
              updatedAt: now,
            ),
          );

      return SalahTrackerEntry(
        id: id,
        date: date,
        prayerType: prayerType,
        status: status,
        completedAt: completedAt,
      );
    }
  }

  /// Watch entries for a specific date
  Stream<List<SalahTrackerEntry>> watchEntriesForDate(DateTime date) {
    final int dateKey = date.toDateKey();
    final query = _database.select(_database.salahTrackers)
      ..where((tbl) => tbl.dateKey.equals(dateKey));
    return query.watch().map((results) => results.map(_toEntity).toList());
  }

  /// Get completion count for a date range grouped by prayer type
  Future<Map<PrayerType, int>> getCompletionCountByPrayerType(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final entries = await getEntriesForDateRange(startDate, endDate);
    final Map<PrayerType, int> counts = {};

    for (final type in DailyTrackerSummary.mainPrayers) {
      counts[type] = entries
          .where(
            (e) => e.prayerType == type && e.status == TrackerStatus.completed,
          )
          .length;
    }

    return counts;
  }
}
