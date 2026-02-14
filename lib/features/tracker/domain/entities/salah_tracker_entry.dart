import 'package:equatable/equatable.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/utils/date_utils.dart';

/// Represents a single prayer tracking entry for a specific date
class SalahTrackerEntry extends Equatable {
  final int? id;
  final DateTime date;
  final PrayerType prayerType;
  final TrackerStatus status;
  final DateTime? completedAt;

  const SalahTrackerEntry({
    this.id,
    required this.date,
    required this.prayerType,
    this.status = TrackerStatus.pending,
    this.completedAt,
  });

  SalahTrackerEntry copyWith({
    int? id,
    DateTime? date,
    PrayerType? prayerType,
    TrackerStatus? status,
    DateTime? completedAt,
  }) {
    return SalahTrackerEntry(
      id: id ?? this.id,
      date: date ?? this.date,
      prayerType: prayerType ?? this.prayerType,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  /// Creates a unique date key for comparison (YYYYMMDD format)
  int get dateKey => date.toDateKey();

  @override
  List<Object?> get props => [id, date, prayerType, status, completedAt];
}

/// Status of a prayer tracking entry
enum TrackerStatus { pending, completed, missed }
