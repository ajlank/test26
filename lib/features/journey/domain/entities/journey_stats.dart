import 'package:equatable/equatable.dart';

/// Represents daily progress statistics for the journey feature
class JourneyStats extends Equatable {
  final int prayersCompleted;
  final int totalPrayers;
  final int quranMinutesRead;
  final int quranMinutesGoal;
  final bool dailyCheckInDone;
  final DateTime date;

  const JourneyStats({
    required this.prayersCompleted,
    required this.totalPrayers,
    required this.quranMinutesRead,
    required this.quranMinutesGoal,
    required this.dailyCheckInDone,
    required this.date,
  });

  factory JourneyStats.empty({DateTime? date}) {
    return JourneyStats(
      prayersCompleted: 0,
      totalPrayers: 5,
      quranMinutesRead: 0,
      quranMinutesGoal: 5,
      dailyCheckInDone: false,
      date: date ?? DateTime.now(),
    );
  }

  /// Overall progress percentage (0.0 to 1.0)
  double get overallProgress {
    final prayerProgress = totalPrayers > 0 ? prayersCompleted / totalPrayers : 0.0;
    final quranProgress = quranMinutesGoal > 0
        ? (quranMinutesRead / quranMinutesGoal).clamp(0.0, 1.0)
        : 0.0;
    final checkInProgress = dailyCheckInDone ? 1.0 : 0.0;

    // Weighted average: prayers 50%, quran 30%, check-in 20%
    return (prayerProgress * 0.5) + (quranProgress * 0.3) + (checkInProgress * 0.2);
  }

  /// Prayer completion progress (0.0 to 1.0)
  double get prayerProgress => totalPrayers > 0 ? prayersCompleted / totalPrayers : 0.0;

  /// Quran reading progress (0.0 to 1.0)
  double get quranProgress => quranMinutesGoal > 0
      ? (quranMinutesRead / quranMinutesGoal).clamp(0.0, 1.0)
      : 0.0;

  JourneyStats copyWith({
    int? prayersCompleted,
    int? totalPrayers,
    int? quranMinutesRead,
    int? quranMinutesGoal,
    bool? dailyCheckInDone,
    DateTime? date,
  }) {
    return JourneyStats(
      prayersCompleted: prayersCompleted ?? this.prayersCompleted,
      totalPrayers: totalPrayers ?? this.totalPrayers,
      quranMinutesRead: quranMinutesRead ?? this.quranMinutesRead,
      quranMinutesGoal: quranMinutesGoal ?? this.quranMinutesGoal,
      dailyCheckInDone: dailyCheckInDone ?? this.dailyCheckInDone,
      date: date ?? this.date,
    );
  }

  @override
  List<Object?> get props => [
    prayersCompleted,
    totalPrayers,
    quranMinutesRead,
    quranMinutesGoal,
    dailyCheckInDone,
    date,
  ];
}
