import 'package:equatable/equatable.dart';

/// Represents weekly trend data for a specific metric
class WeeklyTrend extends Equatable {
  final TrendType type;
  final List<DailyTrendData> dailyData;
  final String summaryText;
  final String? motivationalMessage;

  const WeeklyTrend({
    required this.type,
    required this.dailyData,
    required this.summaryText,
    this.motivationalMessage,
  });

  factory WeeklyTrend.empty(TrendType type) {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));

    return WeeklyTrend(
      type: type,
      dailyData: List.generate(7, (index) {
        return DailyTrendData(
          date: weekStart.add(Duration(days: index)),
          value: 0,
          isCompleted: false,
        );
      }),
      summaryText: type == TrendType.quranReading
          ? '0 mins read this week'
          : '0 prayers tracked this week',
      motivationalMessage: null,
    );
  }

  /// Total value for the week
  int get totalValue => dailyData.fold(0, (sum, data) => sum + data.value);

  /// Number of active days
  int get activeDays => dailyData.where((d) => d.value > 0).length;

  WeeklyTrend copyWith({
    TrendType? type,
    List<DailyTrendData>? dailyData,
    String? summaryText,
    String? motivationalMessage,
  }) {
    return WeeklyTrend(
      type: type ?? this.type,
      dailyData: dailyData ?? this.dailyData,
      summaryText: summaryText ?? this.summaryText,
      motivationalMessage: motivationalMessage ?? this.motivationalMessage,
    );
  }

  @override
  List<Object?> get props => [type, dailyData, summaryText, motivationalMessage];
}

/// Represents data for a single day in the trend
class DailyTrendData extends Equatable {
  final DateTime date;
  final int value;
  final bool isCompleted;

  const DailyTrendData({
    required this.date,
    required this.value,
    required this.isCompleted,
  });

  @override
  List<Object?> get props => [date, value, isCompleted];
}

enum TrendType {
  quranReading,
  prayerTracking,
}
