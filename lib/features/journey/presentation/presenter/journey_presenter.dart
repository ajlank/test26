import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/features/journey/domain/entities/journey_stats.dart';
import 'package:one_ummah/features/journey/domain/entities/streak_info.dart';
import 'package:one_ummah/features/journey/domain/entities/weekly_trend.dart';
import 'package:one_ummah/features/journey/presentation/presenter/journey_ui_state.dart';
import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/get_daily_tracker_usecase.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/get_tracker_statistics_usecase.dart';

class JourneyPresenter extends BasePresenter<JourneyUiState>
    with CommonPresenterMixin<JourneyUiState> {
  final GetDailyTrackerUseCase _getDailyTrackerUseCase;
  final GetTrackerStatisticsUseCase _getTrackerStatisticsUseCase;

  JourneyPresenter({
    required GetDailyTrackerUseCase getDailyTrackerUseCase,
    required GetTrackerStatisticsUseCase getTrackerStatisticsUseCase,
  }) : _getDailyTrackerUseCase = getDailyTrackerUseCase,
       _getTrackerStatisticsUseCase = getTrackerStatisticsUseCase;

  @override
  final Obs<JourneyUiState> uiState = Obs<JourneyUiState>(
    JourneyUiState.initial(),
  );

  @override
  JourneyUiState get currentUiState => uiState.value;

  @override
  void onInit() {
    super.onInit();
    _loadJourneyData();
  }

  Future<void> _loadJourneyData() async {
    await toggleLoading(loading: true);
    try {
      final today = DateTime.now();

      // Load today's tracker data
      final todayTracker = await _getDailyTrackerUseCase(today);

      // Load weekly data for trends
      final weekStart = _getWeekStart(today);
      final weekEnd = weekStart.add(const Duration(days: 6));
      final weeklyTrackers = await _getTrackerStatisticsUseCase
          .getDateRangeStats(weekStart, weekEnd);
      final weeklyStats = await _getTrackerStatisticsUseCase.getWeeklyStats(
        weekStart,
      );

      // Calculate streaks
      final overallStreak = await _calculateOverallStreak();
      final prayerStreak = await _calculatePrayerStreak();

      // Build today's stats
      final todayStats = JourneyStats(
        prayersCompleted: todayTracker.completedCount,
        totalPrayers: todayTracker.totalMainPrayers,
        quranMinutesRead:
            0, // TODO: Integrate with Quran reading tracker when available
        quranMinutesGoal: 5,
        dailyCheckInDone: todayTracker.completedCount > 0,
        date: today,
      );

      // Build weekly trends
      final quranTrend = _buildQuranTrend(weekStart);
      final prayerTrend = _buildPrayerTrend(
        weeklyTrackers,
        weekStart,
        weeklyStats,
      );

      // Find most prayed prayer
      final mostPrayed = _findMostPrayedPrayer(weeklyStats);

      uiState.value = currentUiState.copyWith(
        todayStats: todayStats,
        overallStreak: overallStreak,
        prayerStreak: prayerStreak,
        quranTrend: quranTrend,
        prayerTrend: prayerTrend,
        mostPrayedPrayer: mostPrayed,
        isLoading: false,
      );

      // Trigger animation after data loads
      Future.delayed(const Duration(milliseconds: 100), () {
        if (!isClosed) {
          uiState.value = currentUiState.copyWith(isAnimationComplete: true);
        }
      });
    } catch (e) {
      await addUserMessage('Failed to load journey data');
      await toggleLoading(loading: false);
    }
  }

  DateTime _getWeekStart(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    final weekday = normalized.weekday;
    return normalized.subtract(Duration(days: weekday - 1));
  }

  Future<StreakInfo> _calculateOverallStreak() async {
    // Calculate streak based on days with at least one prayer completed
    int currentStreak = 0;
    int longestStreak = 0;
    DateTime? lastActiveDate;

    DateTime checkDate = DateTime.now();
    bool streakBroken = false;

    // Check up to 365 days back
    for (int i = 0; i < 365 && !streakBroken; i++) {
      final tracker = await _getDailyTrackerUseCase(checkDate);
      if (tracker.completedCount > 0) {
        lastActiveDate ??= checkDate;
        currentStreak++;
        if (currentStreak > longestStreak) {
          longestStreak = currentStreak;
        }
      } else if (i > 0) {
        // Allow today to be incomplete, but break streak if previous day is empty
        streakBroken = true;
      }
      checkDate = checkDate.subtract(const Duration(days: 1));
    }

    return StreakInfo(
      currentStreak: currentStreak,
      longestStreak: longestStreak,
      lastActiveDate: lastActiveDate,
      type: StreakType.overall,
    );
  }

  Future<StreakInfo> _calculatePrayerStreak() async {
    // Calculate streak based on days with all 5 prayers completed
    int currentStreak = 0;
    int longestStreak = 0;
    DateTime? lastActiveDate;

    DateTime checkDate = DateTime.now();
    bool streakBroken = false;

    // Check up to 365 days back
    for (int i = 0; i < 365 && !streakBroken; i++) {
      final tracker = await _getDailyTrackerUseCase(checkDate);
      // Full day completion for prayer journey
      if (tracker.completedCount == tracker.totalMainPrayers) {
        lastActiveDate ??= checkDate;
        currentStreak++;
        if (currentStreak > longestStreak) {
          longestStreak = currentStreak;
        }
      } else if (i > 0) {
        streakBroken = true;
      }
      checkDate = checkDate.subtract(const Duration(days: 1));
    }

    return StreakInfo(
      currentStreak: currentStreak,
      longestStreak: longestStreak,
      lastActiveDate: lastActiveDate,
      type: StreakType.prayer,
    );
  }

  WeeklyTrend _buildQuranTrend(DateTime weekStart) {
    // TODO: Integrate with actual Quran reading data when available
    final dailyData = List.generate(7, (index) {
      return DailyTrendData(
        date: weekStart.add(Duration(days: index)),
        value: 0,
        isCompleted: false,
      );
    });

    return WeeklyTrend(
      type: TrendType.quranReading,
      dailyData: dailyData,
      summaryText: '0 mins read this week',
      motivationalMessage: null,
    );
  }

  WeeklyTrend _buildPrayerTrend(
    List<DailyTrackerSummary> weeklyTrackers,
    DateTime weekStart,
    Map<PrayerType, int> weeklyStats,
  ) {
    final totalPrayers = weeklyStats.values.fold(
      0,
      (sum, count) => sum + count,
    );

    final dailyData = List.generate(7, (index) {
      final date = weekStart.add(Duration(days: index));
      final tracker = weeklyTrackers.firstWhere(
        (t) =>
            t.date.year == date.year &&
            t.date.month == date.month &&
            t.date.day == date.day,
        orElse: () => DailyTrackerSummary.empty(date),
      );
      return DailyTrendData(
        date: date,
        value: tracker.completedCount,
        isCompleted: tracker.completedCount == tracker.totalMainPrayers,
      );
    });

    return WeeklyTrend(
      type: TrendType.prayerTracking,
      dailyData: dailyData,
      summaryText:
          '$totalPrayers ${totalPrayers == 1 ? 'prayer' : 'prayers'} tracked this week',
      motivationalMessage: _findMostPrayedPrayer(weeklyStats) != null
          ? 'You have been praying ${_findMostPrayedPrayer(weeklyStats)} the most. Keep up the wonderful effort!'
          : null,
    );
  }

  String? _findMostPrayedPrayer(Map<PrayerType, int> weeklyStats) {
    if (weeklyStats.isEmpty) return null;

    PrayerType? mostPrayed;
    int maxCount = 0;

    for (final entry in weeklyStats.entries) {
      if (entry.value > maxCount) {
        maxCount = entry.value;
        mostPrayed = entry.key;
      }
    }

    if (mostPrayed == null || maxCount == 0) return null;

    return mostPrayed.name[0].toUpperCase() + mostPrayed.name.substring(1);
  }

  Future<void> refreshData() async {
    await _loadJourneyData();
  }
}
