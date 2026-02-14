import 'dart:async';

import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/services/prayer_times_service.dart';
import 'package:one_ummah/features/prayer_time/data/services/prayer_alarm_scheduler_service.dart';
import 'package:one_ummah/features/prayer_time/data/services/prayer_alarm_storage_service.dart';
import 'package:one_ummah/features/prayer_time/domain/entities/prayer_alarm_settings.dart';
import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/get_daily_tracker_usecase.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/get_tracker_statistics_usecase.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/toggle_prayer_completion_usecase.dart';

import 'prayer_time_ui_state.dart';

class PrayerTimePresenter extends BasePresenter<PrayerTimeUiState>
    with CommonPresenterMixin<PrayerTimeUiState> {
  final PrayerTimesService _prayerTimesService;
  final GetDailyTrackerUseCase _getDailyTrackerUseCase;
  final TogglePrayerCompletionUseCase _togglePrayerCompletionUseCase;
  final GetTrackerStatisticsUseCase _getTrackerStatisticsUseCase;
  final PrayerAlarmStorageService _alarmStorageService;
  final PrayerAlarmSchedulerService _alarmSchedulerService;

  StreamSubscription<DailyTrackerSummary>? _trackerSubscription;

  PrayerTimePresenter({
    required PrayerTimesService prayerTimesService,
    required GetDailyTrackerUseCase getDailyTrackerUseCase,
    required TogglePrayerCompletionUseCase togglePrayerCompletionUseCase,
    required GetTrackerStatisticsUseCase getTrackerStatisticsUseCase,
    required PrayerAlarmStorageService alarmStorageService,
    required PrayerAlarmSchedulerService alarmSchedulerService,
  }) : _prayerTimesService = prayerTimesService,
       _getDailyTrackerUseCase = getDailyTrackerUseCase,
       _togglePrayerCompletionUseCase = togglePrayerCompletionUseCase,
       _getTrackerStatisticsUseCase = getTrackerStatisticsUseCase,
       _alarmStorageService = alarmStorageService,
       _alarmSchedulerService = alarmSchedulerService;

  @override
  final Obs<PrayerTimeUiState> uiState = Obs<PrayerTimeUiState>(
    PrayerTimeUiState.initial(),
  );

  @override
  PrayerTimeUiState get currentUiState => uiState.value;

  /// Returns the current time in the selected location's timezone.
  /// Use this for accurate comparison with prayer times.
  DateTime get currentLocationTime => _prayerTimesService.currentLocationTime;

  @override
  void onInit() {
    super.onInit();
    _initialize();
  }

  Future<void> _initialize() async {
    await _prayerTimesService.initialize();

    _prayerTimesService.prayerTimesNotifier.addListener(_onPrayerTimesUpdated);
    _prayerTimesService.remainingTimeNotifier.addListener(
      _onRemainingTimeUpdated,
    );

    _loadDataForSelectedDate();
    _loadWeeklyProgress();
    _loadMonthlyProgress();
    _loadAlarmSettings();
  }

  void _onPrayerTimesUpdated() {
    // Only update from the notifier if viewing today's date
    // This ensures home page and prayer time page show the same data for today
    if (_isToday(currentUiState.selectedDate)) {
      final times = _prayerTimesService.currentPrayerTimes;
      if (times != null) {
        uiState.value = currentUiState.copyWith(
          prayerTimes: times,
          isLoading: false,
          locationName: _prayerTimesService.locationName,
          countryIso: _prayerTimesService.countryIso,
          calculationMethod: _prayerTimesService.calculationMethodName,
        );
      }
    } else {
      // If viewing a different date, recalculate for that date
      // This handles settings changes (location, calculation method, etc.)
      _loadPrayerTimesForSelectedDate();
    }
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  void _loadPrayerTimesForSelectedDate() {
    final selectedDate = currentUiState.selectedDate;
    final times = _isToday(selectedDate)
        ? _prayerTimesService.currentPrayerTimes
        : _prayerTimesService.getPrayerTimesForDate(selectedDate);

    if (times != null) {
      uiState.value = currentUiState.copyWith(
        prayerTimes: times,
        isLoading: false,
        locationName: _prayerTimesService.locationName,
        countryIso: _prayerTimesService.countryIso,
        calculationMethod: _prayerTimesService.calculationMethodName,
      );
    }
  }

  void _onRemainingTimeUpdated() {
    uiState.value = currentUiState.copyWith(
      remainingTime: _prayerTimesService.remainingTime,
    );
  }

  Future<void> _loadDataForSelectedDate() async {
    final selectedDate = currentUiState.selectedDate;

    _trackerSubscription?.cancel();
    _trackerSubscription = _getDailyTrackerUseCase.watch(selectedDate).listen((
      summary,
    ) {
      uiState.value = currentUiState.copyWith(trackerSummary: summary);
    });

    // Load prayer times for the selected date
    // For today, use currentPrayerTimes to match home page
    // For other dates, calculate prayer times for that specific date
    _loadPrayerTimesForSelectedDate();
  }

  Future<void> _loadWeeklyProgress() async {
    final selectedDate = currentUiState.selectedDate;
    final weekStart = _getWeekStart(selectedDate);
    final weekEnd = weekStart.add(const Duration(days: 6));

    final summaries = await _getTrackerStatisticsUseCase.getDateRangeStats(
      weekStart,
      weekEnd,
    );

    final weeklyProgress = <WeekDayProgress>[];
    for (int i = 0; i < 7; i++) {
      final day = weekStart.add(Duration(days: i));
      final summary = summaries.firstWhere(
        (s) => _isSameDay(s.date, day),
        orElse: () => DailyTrackerSummary.empty(day),
      );
      weeklyProgress.add(
        WeekDayProgress(date: day, completedPrayers: summary.completedCount),
      );
    }

    uiState.value = currentUiState.copyWith(weeklyProgress: weeklyProgress);
  }

  Future<void> _loadMonthlyProgress() async {
    final selectedDate = currentUiState.selectedDate;
    final monthlyData = await _getTrackerStatisticsUseCase.getMonthlyStats(
      selectedDate.year,
      selectedDate.month,
    );
    uiState.value = currentUiState.copyWith(monthlyProgress: monthlyData);
  }

  DateTime _getWeekStart(DateTime date) {
    final weekday = date.weekday;
    return DateTime(date.year, date.month, date.day - (weekday % 7));
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// Resets the selected date to today when entering the page
  void resetToToday() {
    final today = DateTime.now();
    if (!_isToday(currentUiState.selectedDate)) {
      _changeSelectedDate(today);
    }
  }

  void goToPreviousDay() {
    final newDate = currentUiState.selectedDate.subtract(
      const Duration(days: 1),
    );
    _changeSelectedDate(newDate);
  }

  void goToNextDay() {
    final newDate = currentUiState.selectedDate.add(const Duration(days: 1));
    _changeSelectedDate(newDate);
  }

  void _changeSelectedDate(DateTime newDate) {
    uiState.value = currentUiState.copyWith(selectedDate: newDate);
    _loadDataForSelectedDate();
    _loadWeeklyProgress();
    _loadMonthlyProgress();
  }

  Future<void> togglePrayerCompletion(PrayerType prayerType) async {
    await _togglePrayerCompletionUseCase.call(
      date: currentUiState.selectedDate,
      prayerType: prayerType,
    );
    _loadWeeklyProgress();
    _loadMonthlyProgress();
  }

  Future<void> markAllAsPrayed() async {
    final mainPrayers = DailyTrackerSummary.mainPrayers;
    final currentSummary = currentUiState.trackerSummary;
    final prayerTimes = currentUiState.prayerTimes;
    final selectedDate = currentUiState.selectedDate;
    // Use location time for accurate comparison with prayer times
    final now = currentLocationTime;

    final isToday = _isToday(selectedDate);
    final isPastDate = selectedDate.isBefore(DateTime(now.year, now.month, now.day));

    for (final prayerType in mainPrayers) {
      final isCompleted = currentSummary?.isCompleted(prayerType) ?? false;
      if (!isCompleted) {
        // Check if this prayer can be marked
        bool canMark = isPastDate;
        if (isToday && prayerTimes != null) {
          final prayerTime = _getPrayerTimeForType(prayerTimes, prayerType);
          canMark = prayerTime != null && now.isAfter(prayerTime);
        }

        if (canMark) {
          await _togglePrayerCompletionUseCase.call(
            date: selectedDate,
            prayerType: prayerType,
          );
        }
      }
    }
    _loadWeeklyProgress();
    _loadMonthlyProgress();
  }

  Future<void> unmarkAllAsPrayed() async {
    final mainPrayers = DailyTrackerSummary.mainPrayers;
    final currentSummary = currentUiState.trackerSummary;
    final selectedDate = currentUiState.selectedDate;

    for (final prayerType in mainPrayers) {
      final isCompleted = currentSummary?.isCompleted(prayerType) ?? false;
      if (isCompleted) {
        await _togglePrayerCompletionUseCase.call(
          date: selectedDate,
          prayerType: prayerType,
        );
      }
    }
    _loadWeeklyProgress();
    _loadMonthlyProgress();
  }

  /// Check if all markable prayers are completed for the selected date
  bool areAllMarkablePrayersCompleted() {
    final mainPrayers = DailyTrackerSummary.mainPrayers;
    final currentSummary = currentUiState.trackerSummary;
    final prayerTimes = currentUiState.prayerTimes;
    final selectedDate = currentUiState.selectedDate;
    // Use location time for accurate comparison with prayer times
    final now = currentLocationTime;

    final isToday = _isToday(selectedDate);
    final isPastDate = selectedDate.isBefore(DateTime(now.year, now.month, now.day));

    int markableCount = 0;
    int completedMarkableCount = 0;

    for (final prayerType in mainPrayers) {
      bool canMark = isPastDate;
      if (isToday && prayerTimes != null) {
        final prayerTime = _getPrayerTimeForType(prayerTimes, prayerType);
        canMark = prayerTime != null && now.isAfter(prayerTime);
      }

      if (canMark) {
        markableCount++;
        final isCompleted = currentSummary?.isCompleted(prayerType) ?? false;
        if (isCompleted) {
          completedMarkableCount++;
        }
      }
    }

    return markableCount > 0 && markableCount == completedMarkableCount;
  }

  Future<void> updateLocation({
    required double latitude,
    required double longitude,
    required String name,
    required String countryIso,
  }) async {
    await _prayerTimesService.updateLocation(
      latitude,
      longitude,
      name,
      countryIso: countryIso,
    );

    // Explicitly reload prayer times to ensure UI updates after location change
    _loadPrayerTimesForSelectedDate();
  }

  void setProgressTabIndex(int index) {
    uiState.value = currentUiState.copyWith(progressTabIndex: index);
  }

  void goToPreviousWeek() {
    final newDate = currentUiState.selectedDate.subtract(
      const Duration(days: 7),
    );
    _changeSelectedDate(newDate);
  }

  void goToNextWeek() {
    final newDate = currentUiState.selectedDate.add(const Duration(days: 7));
    _changeSelectedDate(newDate);
  }

  void goToPreviousMonth() {
    final current = currentUiState.selectedDate;
    final newDate = DateTime(current.year, current.month - 1, 1);
    _changeSelectedDate(newDate);
  }

  void goToNextMonth() {
    final current = currentUiState.selectedDate;
    final newDate = DateTime(current.year, current.month + 1, 1);
    _changeSelectedDate(newDate);
  }

  // ==================== Alarm Methods ====================

  /// Load alarm settings from storage
  void _loadAlarmSettings() {
    final settings = _alarmStorageService.getAllAlarmSettings();
    uiState.value = currentUiState.copyWith(alarmSettings: settings);
  }

  /// Check if notification permission is granted
  Future<bool> isNotificationAllowed() async {
    return await _alarmSchedulerService.isNotificationAllowed();
  }

  /// Request notification permission
  Future<bool> requestNotificationPermission() async {
    return await _alarmSchedulerService.requestNotificationPermission();
  }

  /// Get alarm settings for a specific prayer
  PrayerAlarmSettings getAlarmSettings(PrayerType prayerType) {
    return _alarmStorageService.getAlarmSettings(prayerType);
  }

  /// Save alarm settings and schedule/cancel the alarm
  Future<void> saveAlarmSettings(PrayerAlarmSettings settings) async {
    // Save to storage
    await _alarmStorageService.saveAlarmSettings(settings);

    // Update UI state
    final updatedSettings =
        Map<PrayerType, PrayerAlarmSettings>.from(currentUiState.alarmSettings);
    updatedSettings[settings.prayerType] = settings;
    uiState.value = currentUiState.copyWith(alarmSettings: updatedSettings);

    // Schedule or cancel the alarm
    final prayerTimes = currentUiState.prayerTimes;
    if (prayerTimes != null) {
      final prayerTime = _getPrayerTimeForType(prayerTimes, settings.prayerType);
      if (prayerTime != null) {
        await _alarmSchedulerService.scheduleAlarm(
          settings: settings,
          prayerTime: prayerTime,
        );
      }
    }
  }

  /// Get prayer time from current prayer times for a specific type
  DateTime? _getPrayerTimeForType(
    dynamic prayerTimes,
    PrayerType type,
  ) {
    switch (type) {
      case PrayerType.fajr:
        return prayerTimes.fajr.time;
      case PrayerType.dhuhr:
        return prayerTimes.dhuhr.time;
      case PrayerType.asr:
        return prayerTimes.asr.time;
      case PrayerType.maghrib:
        return prayerTimes.maghrib.time;
      case PrayerType.isha:
        return prayerTimes.isha.time;
      default:
        return null;
    }
  }

  /// Schedule all enabled alarms (call after prayer times are updated)
  Future<void> rescheduleAllAlarms() async {
    final prayerTimes = currentUiState.prayerTimes;
    if (prayerTimes != null) {
      await _alarmSchedulerService.scheduleAllAlarms(prayerTimes);
    }
  }

  @override
  void onClose() {
    _trackerSubscription?.cancel();
    _prayerTimesService.prayerTimesNotifier.removeListener(
      _onPrayerTimesUpdated,
    );
    _prayerTimesService.remainingTimeNotifier.removeListener(
      _onRemainingTimeUpdated,
    );
    super.onClose();
  }
}
