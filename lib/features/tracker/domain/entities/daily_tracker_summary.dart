import 'package:equatable/equatable.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/utils/date_utils.dart';
import 'package:one_ummah/features/tracker/domain/entities/salah_tracker_entry.dart';

/// Summary of prayer tracking for a specific date
class DailyTrackerSummary extends Equatable {
  final DateTime date;
  final Map<PrayerType, SalahTrackerEntry> entries;

  const DailyTrackerSummary({required this.date, required this.entries});

  /// Get the tracker entry for a specific prayer type
  SalahTrackerEntry? getEntry(PrayerType type) => entries[type];

  /// Check if a prayer is completed
  bool isCompleted(PrayerType type) =>
      entries[type]?.status == TrackerStatus.completed;

  /// Get count of completed prayers (excluding sunrise and sunset)
  int get completedCount => _mainPrayers
      .where((type) => entries[type]?.status == TrackerStatus.completed)
      .length;

  /// Get total main prayers count (Fajr, Dhuhr, Asr, Maghrib, Isha)
  int get totalMainPrayers => _mainPrayers.length;

  /// Main prayers (5 daily prayers)
  static const List<PrayerType> _mainPrayers = [
    PrayerType.fajr,
    PrayerType.dhuhr,
    PrayerType.asr,
    PrayerType.maghrib,
    PrayerType.isha,
  ];

  /// Get main prayers list
  static List<PrayerType> get mainPrayers => _mainPrayers;

  /// Get completion percentage
  double get completionPercentage =>
      totalMainPrayers > 0 ? (completedCount / totalMainPrayers) * 100 : 0;

  /// Creates a unique date key for comparison (YYYYMMDD format)
  int get dateKey => date.toDateKey();

  DailyTrackerSummary copyWith({
    DateTime? date,
    Map<PrayerType, SalahTrackerEntry>? entries,
  }) {
    return DailyTrackerSummary(
      date: date ?? this.date,
      entries: entries ?? this.entries,
    );
  }

  /// Creates an empty summary for a date with all prayers pending
  factory DailyTrackerSummary.empty(DateTime date) {
    final Map<PrayerType, SalahTrackerEntry> entries = {};
    for (final type in _mainPrayers) {
      entries[type] = SalahTrackerEntry(
        date: date,
        prayerType: type,
        status: TrackerStatus.pending,
      );
    }
    return DailyTrackerSummary(date: date, entries: entries);
  }

  @override
  List<Object?> get props => [date, entries];
}
