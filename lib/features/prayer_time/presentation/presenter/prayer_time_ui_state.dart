import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/core/domain/entities/daily_prayer_times.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/features/prayer_time/domain/entities/prayer_alarm_settings.dart';
import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';

class PrayerTimeUiState extends BaseUiState {
  final DateTime selectedDate;
  final DailyPrayerTimes? prayerTimes;
  final DailyTrackerSummary? trackerSummary;
  final Duration remainingTime;
  final String locationName;
  final String countryIso;
  final String calculationMethod;
  final List<WeekDayProgress> weeklyProgress;
  final Map<int, DailyTrackerSummary> monthlyProgress;
  final int progressTabIndex;
  final Map<PrayerType, PrayerAlarmSettings> alarmSettings;

  const PrayerTimeUiState({
    super.isLoading = false,
    super.userMessage,
    required this.selectedDate,
    this.prayerTimes,
    this.trackerSummary,
    this.remainingTime = Duration.zero,
    this.locationName = 'Dhaka',
    this.countryIso = 'BD',
    this.calculationMethod = 'Muslim World League',
    this.weeklyProgress = const [],
    this.monthlyProgress = const {},
    this.progressTabIndex = 0,
    this.alarmSettings = const {},
  });

  factory PrayerTimeUiState.initial() {
    return PrayerTimeUiState(
      isLoading: true,
      userMessage: null,
      selectedDate: DateTime.now(),
    );
  }

  /// Check if alarm is enabled for a specific prayer
  bool isAlarmEnabled(PrayerType prayerType) {
    return alarmSettings[prayerType]?.isEnabled ?? false;
  }

  /// Get alarm settings for a specific prayer
  PrayerAlarmSettings getAlarmSettings(PrayerType prayerType) {
    return alarmSettings[prayerType] ??
        PrayerAlarmSettings(prayerType: prayerType);
  }

  @override
  PrayerTimeUiState copyWith({
    bool? isLoading,
    String? userMessage,
    DateTime? selectedDate,
    DailyPrayerTimes? prayerTimes,
    DailyTrackerSummary? trackerSummary,
    Duration? remainingTime,
    String? locationName,
    String? countryIso,
    String? calculationMethod,
    List<WeekDayProgress>? weeklyProgress,
    Map<int, DailyTrackerSummary>? monthlyProgress,
    int? progressTabIndex,
    Map<PrayerType, PrayerAlarmSettings>? alarmSettings,
  }) {
    return PrayerTimeUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      selectedDate: selectedDate ?? this.selectedDate,
      prayerTimes: prayerTimes ?? this.prayerTimes,
      trackerSummary: trackerSummary ?? this.trackerSummary,
      remainingTime: remainingTime ?? this.remainingTime,
      locationName: locationName ?? this.locationName,
      countryIso: countryIso ?? this.countryIso,
      calculationMethod: calculationMethod ?? this.calculationMethod,
      weeklyProgress: weeklyProgress ?? this.weeklyProgress,
      monthlyProgress: monthlyProgress ?? this.monthlyProgress,
      progressTabIndex: progressTabIndex ?? this.progressTabIndex,
      alarmSettings: alarmSettings ?? this.alarmSettings,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    selectedDate,
    prayerTimes,
    trackerSummary,
    remainingTime,
    locationName,
    countryIso,
    calculationMethod,
    weeklyProgress,
    monthlyProgress,
    progressTabIndex,
    alarmSettings,
  ];
}

class WeekDayProgress {
  final DateTime date;
  final int completedPrayers;
  final int totalPrayers;

  const WeekDayProgress({
    required this.date,
    required this.completedPrayers,
    this.totalPrayers = 5,
  });
}
