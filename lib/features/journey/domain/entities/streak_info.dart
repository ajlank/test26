import 'package:equatable/equatable.dart';

/// Represents streak information for achievements
class StreakInfo extends Equatable {
  final int currentStreak;
  final int longestStreak;
  final DateTime? lastActiveDate;
  final StreakType type;

  const StreakInfo({
    required this.currentStreak,
    required this.longestStreak,
    this.lastActiveDate,
    required this.type,
  });

  factory StreakInfo.empty(StreakType type) {
    return StreakInfo(
      currentStreak: 0,
      longestStreak: 0,
      lastActiveDate: null,
      type: type,
    );
  }

  bool get hasStreak => currentStreak > 0;

  StreakInfo copyWith({
    int? currentStreak,
    int? longestStreak,
    DateTime? lastActiveDate,
    StreakType? type,
  }) {
    return StreakInfo(
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
      type: type ?? this.type,
    );
  }

  @override
  List<Object?> get props => [currentStreak, longestStreak, lastActiveDate, type];
}

enum StreakType {
  overall,
  prayer,
  quran,
}
