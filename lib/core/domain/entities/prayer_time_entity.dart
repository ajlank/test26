import 'package:equatable/equatable.dart';
import 'package:one_ummah/core/utils/formatters/time_formatter.dart';

enum PrayerType { fajr, sunrise, duha, dhuhr, asr, sunset, maghrib, isha }

class PrayerTimeEntity extends Equatable {
  final PrayerType type;
  final String name;
  final DateTime time;
  final bool isCurrent;

  const PrayerTimeEntity({
    required this.type,
    required this.name,
    required this.time,
    this.isCurrent = false,
  });

  String get formattedTime => TimeFormatter.formatTime(time);

  String get timeOnly => TimeFormatter.formatTimeOnly(time);

  String get period => TimeFormatter.getPeriod(time);

  PrayerTimeEntity copyWith({
    PrayerType? type,
    String? name,
    DateTime? time,
    bool? isCurrent,
  }) {
    return PrayerTimeEntity(
      type: type ?? this.type,
      name: name ?? this.name,
      time: time ?? this.time,
      isCurrent: isCurrent ?? this.isCurrent,
    );
  }

  @override
  List<Object?> get props => [type, name, time, isCurrent];
}
