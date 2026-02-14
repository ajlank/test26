import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/features/tracker/domain/entities/salah_tracker_entry.dart';

/// Converts TrackerStatus to/from database int values
class TrackerStatusMapper {
  TrackerStatusMapper._();

  static int toInt(TrackerStatus status) => switch (status) {
    TrackerStatus.pending => 0,
    TrackerStatus.completed => 1,
    TrackerStatus.missed => 2,
  };

  static TrackerStatus fromInt(int value) => switch (value) {
    1 => TrackerStatus.completed,
    2 => TrackerStatus.missed,
    _ => TrackerStatus.pending,
  };
}

/// Converts PrayerType to/from database int values
class PrayerTypeMapper {
  PrayerTypeMapper._();

  static int toInt(PrayerType type) => switch (type) {
    PrayerType.fajr => 0,
    PrayerType.sunrise => 1,
    PrayerType.duha => 7,
    PrayerType.dhuhr => 2,
    PrayerType.asr => 3,
    PrayerType.sunset => 4,
    PrayerType.maghrib => 5,
    PrayerType.isha => 6,
  };

  static PrayerType fromInt(int value) => switch (value) {
    0 => PrayerType.fajr,
    1 => PrayerType.sunrise,
    2 => PrayerType.dhuhr,
    3 => PrayerType.asr,
    4 => PrayerType.sunset,
    5 => PrayerType.maghrib,
    6 => PrayerType.isha,
    7 => PrayerType.duha,
    _ => PrayerType.fajr,
  };
}
