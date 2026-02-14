import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/aamal/domain/entities/daily_aamal_summary.dart';

/// UI state for the Aamal Home (Checklist) screen
class AamalHomeUiState extends BaseUiState {
  final DateTime selectedDate;
  final int selectedDateKey;
  final List<DateTime> weekDates;
  final int currentWeekOffset;
  final DailyAamalSummary? dailySummary;
  final int activeChallengesCount;

  const AamalHomeUiState({
    required super.isLoading,
    super.userMessage,
    required this.selectedDate,
    required this.selectedDateKey,
    required this.weekDates,
    this.currentWeekOffset = 0,
    this.dailySummary,
    this.activeChallengesCount = 0,
  });

  /// Factory constructor for initial state with today's date
  factory AamalHomeUiState.initial() {
    final today = DateTime.now();
    final normalizedToday = DateTime(today.year, today.month, today.day);
    return AamalHomeUiState(
      isLoading: true,
      selectedDate: normalizedToday,
      selectedDateKey: _dateToKey(normalizedToday),
      weekDates: _getWeekDates(normalizedToday, 0),
      currentWeekOffset: 0,
      dailySummary: null,
      activeChallengesCount: 0,
    );
  }

  /// Get the count of completed tasks
  int get completedCount => dailySummary?.completedTasks ?? 0;

  /// Get the total count of tasks
  int get totalCount => dailySummary?.totalTasks ?? 0;

  /// Check if user can navigate to next week (cannot go beyond current week)
  bool get canGoNextWeek => currentWeekOffset < 0;

  /// Convert a DateTime to a date key (YYYYMMDD format)
  static int _dateToKey(DateTime date) {
    return date.year * 10000 + date.month * 100 + date.day;
  }

  /// Get the list of dates for a week based on offset
  /// Week starts on Monday
  static List<DateTime> _getWeekDates(DateTime referenceDate, int weekOffset) {
    final normalized = DateTime(
      referenceDate.year,
      referenceDate.month,
      referenceDate.day,
    );

    // Get the start of the current week (Monday)
    final weekday = normalized.weekday; // Monday = 1, Sunday = 7
    final monday = normalized.subtract(Duration(days: weekday - 1));

    // Apply week offset
    final targetMonday = monday.add(Duration(days: weekOffset * 7));

    // Generate 7 days starting from Monday
    return List.generate(
      7,
      (index) => targetMonday.add(Duration(days: index)),
    );
  }

  @override
  AamalHomeUiState copyWith({
    bool? isLoading,
    String? userMessage,
    DateTime? selectedDate,
    int? selectedDateKey,
    List<DateTime>? weekDates,
    int? currentWeekOffset,
    DailyAamalSummary? dailySummary,
    int? activeChallengesCount,
  }) {
    return AamalHomeUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedDateKey: selectedDateKey ?? this.selectedDateKey,
      weekDates: weekDates ?? this.weekDates,
      currentWeekOffset: currentWeekOffset ?? this.currentWeekOffset,
      dailySummary: dailySummary ?? this.dailySummary,
      activeChallengesCount: activeChallengesCount ?? this.activeChallengesCount,
    );
  }

  /// Public helper to convert date to key
  static int dateToKey(DateTime date) => _dateToKey(date);

  /// Public helper to get week dates
  static List<DateTime> getWeekDates(DateTime referenceDate, int weekOffset) =>
      _getWeekDates(referenceDate, weekOffset);

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    selectedDate,
    selectedDateKey,
    weekDates,
    currentWeekOffset,
    dailySummary,
    activeChallengesCount,
  ];
}
