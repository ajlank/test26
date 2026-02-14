import 'package:one_ummah/core/domain/entities/daily_prayer_times.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';

/// Extension on PrayerType for common operations
extension PrayerTypeExtension on PrayerType {
  /// Returns localized display name
  String get displayName => switch (this) {
    PrayerType.fajr => 'Fajr',
    PrayerType.sunrise => 'Sunrise',
    PrayerType.duha => 'Duha',
    PrayerType.dhuhr => 'Dhuhr',
    PrayerType.asr => 'Asr',
    PrayerType.sunset => 'Sunset',
    PrayerType.maghrib => 'Maghrib',
    PrayerType.isha => 'Isha',
  };

  /// Gets PrayerTimeEntity from DailyPrayerTimes
  PrayerTimeEntity? getPrayerEntity(DailyPrayerTimes times) => switch (this) {
    PrayerType.fajr => times.fajr,
    PrayerType.sunrise => times.sunrise,
    PrayerType.duha => times.duha,
    PrayerType.dhuhr => times.dhuhr,
    PrayerType.asr => times.asr,
    PrayerType.sunset => times.sunset,
    PrayerType.maghrib => times.maghrib,
    PrayerType.isha => times.isha,
  };

  /// Gets prayer time from DailyPrayerTimes
  DateTime? getTimeFrom(DailyPrayerTimes times) => getPrayerEntity(times)?.time;

  /// Gets formatted time string from DailyPrayerTimes
  String? getTimeOnlyFrom(DailyPrayerTimes times) =>
      getPrayerEntity(times)?.timeOnly;
}
