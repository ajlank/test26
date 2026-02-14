import 'package:equatable/equatable.dart';
import 'package:one_ummah/core/constants/prayer_constants.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/utils/formatters/time_formatter.dart';

class DailyPrayerTimes extends Equatable {
  final DateTime date;
  final PrayerTimeEntity fajr;
  final PrayerTimeEntity sunrise;
  final PrayerTimeEntity duha;
  final PrayerTimeEntity dhuhr;
  final PrayerTimeEntity asr;
  final PrayerTimeEntity sunset;
  final PrayerTimeEntity maghrib;
  final PrayerTimeEntity isha;
  final PrayerType? currentPrayer;
  final PrayerTimeEntity? nextPrayer;

  const DailyPrayerTimes({
    required this.date,
    required this.fajr,
    required this.sunrise,
    required this.duha,
    required this.dhuhr,
    required this.asr,
    required this.sunset,
    required this.maghrib,
    required this.isha,
    this.currentPrayer,
    this.nextPrayer,
  });

  List<PrayerTimeEntity> get mainPrayers => [fajr, dhuhr, asr, maghrib, isha];

  List<PrayerTimeEntity> get allPrayers => [
    fajr,
    sunrise,
    dhuhr,
    asr,
    sunset,
    maghrib,
    isha,
  ];

  DateTime get suhoorEndTime => fajr.time.subtract(
    const Duration(minutes: PrayerConstants.suhoorEndBeforeFajrMinutes),
  );

  DateTime get iftarTime => maghrib.time;

  /// Duha time starts 10 minutes after sunrise
  DateTime get duhaStartTime => sunrise.time.add(const Duration(minutes: 10));

  /// Duha time ends 10 minutes before Dhuhr
  DateTime get duhaEndTime => dhuhr.time.subtract(const Duration(minutes: 10));

  /// Prohibited time after sunrise (sunrise to sunrise + 10 min)
  DateTime get prohibitedAfterSunriseEnd => duhaStartTime;

  /// Prohibited time before Dhuhr (dhuhr - 10 min to dhuhr)
  DateTime get prohibitedBeforeDhuhrStart => duhaEndTime;

  String get formattedDuhaStartTime => TimeFormatter.formatTime(duhaStartTime);
  String get formattedDuhaEndTime => TimeFormatter.formatTime(duhaEndTime);

  String get formattedSuhoorTime => TimeFormatter.formatTime(suhoorEndTime);

  String get formattedIftarTime => maghrib.formattedTime;

  PrayerTimeEntity? get currentPrayerEntity {
    if (currentPrayer == null) return null;
    return _getPrayerByType(currentPrayer!);
  }

  PrayerTimeEntity? get nextPrayerEntity => nextPrayer;

  PrayerTimeEntity? _getPrayerByType(PrayerType type) {
    switch (type) {
      case PrayerType.fajr:
        return fajr;
      case PrayerType.sunrise:
        return sunrise;
      case PrayerType.duha:
        return duha;
      case PrayerType.dhuhr:
        return dhuhr;
      case PrayerType.asr:
        return asr;
      case PrayerType.sunset:
        return sunset;
      case PrayerType.maghrib:
        return maghrib;
      case PrayerType.isha:
        return isha;
    }
  }

  DailyPrayerTimes copyWith({
    DateTime? date,
    PrayerTimeEntity? fajr,
    PrayerTimeEntity? sunrise,
    PrayerTimeEntity? duha,
    PrayerTimeEntity? dhuhr,
    PrayerTimeEntity? asr,
    PrayerTimeEntity? sunset,
    PrayerTimeEntity? maghrib,
    PrayerTimeEntity? isha,
    PrayerType? currentPrayer,
    PrayerTimeEntity? nextPrayer,
  }) {
    return DailyPrayerTimes(
      date: date ?? this.date,
      fajr: fajr ?? this.fajr,
      sunrise: sunrise ?? this.sunrise,
      duha: duha ?? this.duha,
      dhuhr: dhuhr ?? this.dhuhr,
      asr: asr ?? this.asr,
      sunset: sunset ?? this.sunset,
      maghrib: maghrib ?? this.maghrib,
      isha: isha ?? this.isha,
      currentPrayer: currentPrayer ?? this.currentPrayer,
      nextPrayer: nextPrayer ?? this.nextPrayer,
    );
  }

  @override
  List<Object?> get props => [
    date,
    fajr,
    sunrise,
    duha,
    dhuhr,
    asr,
    sunset,
    maghrib,
    isha,
    currentPrayer,
    nextPrayer,
  ];
}
