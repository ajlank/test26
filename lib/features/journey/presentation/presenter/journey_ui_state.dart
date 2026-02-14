import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/journey/domain/entities/journey_stats.dart';
import 'package:one_ummah/features/journey/domain/entities/streak_info.dart';
import 'package:one_ummah/features/journey/domain/entities/weekly_trend.dart';

class JourneyUiState extends BaseUiState {
  final JourneyStats todayStats;
  final StreakInfo overallStreak;
  final StreakInfo prayerStreak;
  final WeeklyTrend quranTrend;
  final WeeklyTrend prayerTrend;
  final String? mostPrayedPrayer;
  final bool isAnimationComplete;

  const JourneyUiState({
    required super.isLoading,
    super.userMessage,
    required this.todayStats,
    required this.overallStreak,
    required this.prayerStreak,
    required this.quranTrend,
    required this.prayerTrend,
    this.mostPrayedPrayer,
    this.isAnimationComplete = false,
  });

  factory JourneyUiState.initial() {
    return JourneyUiState(
      isLoading: true,
      todayStats: JourneyStats.empty(),
      overallStreak: StreakInfo.empty(StreakType.overall),
      prayerStreak: StreakInfo.empty(StreakType.prayer),
      quranTrend: WeeklyTrend.empty(TrendType.quranReading),
      prayerTrend: WeeklyTrend.empty(TrendType.prayerTracking),
      mostPrayedPrayer: null,
      isAnimationComplete: false,
    );
  }

  @override
  JourneyUiState copyWith({
    bool? isLoading,
    String? userMessage,
    JourneyStats? todayStats,
    StreakInfo? overallStreak,
    StreakInfo? prayerStreak,
    WeeklyTrend? quranTrend,
    WeeklyTrend? prayerTrend,
    String? mostPrayedPrayer,
    bool? isAnimationComplete,
  }) {
    return JourneyUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      todayStats: todayStats ?? this.todayStats,
      overallStreak: overallStreak ?? this.overallStreak,
      prayerStreak: prayerStreak ?? this.prayerStreak,
      quranTrend: quranTrend ?? this.quranTrend,
      prayerTrend: prayerTrend ?? this.prayerTrend,
      mostPrayedPrayer: mostPrayedPrayer ?? this.mostPrayedPrayer,
      isAnimationComplete: isAnimationComplete ?? this.isAnimationComplete,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    todayStats,
    overallStreak,
    prayerStreak,
    quranTrend,
    prayerTrend,
    mostPrayedPrayer,
    isAnimationComplete,
  ];
}
