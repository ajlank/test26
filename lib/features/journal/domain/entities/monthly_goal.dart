import 'package:equatable/equatable.dart';

/// Represents a monthly goal set by the user in their journal
class MonthlyGoal extends Equatable {
  /// Maximum character length for a goal
  static const int maxGoalLength = 50;

  final String id;
  final String goal;
  final int month;
  final int year;
  final DateTime createdAt;

  const MonthlyGoal({
    required this.id,
    required this.goal,
    required this.month,
    required this.year,
    required this.createdAt,
  });

  /// Creates a new MonthlyGoal for the current month
  factory MonthlyGoal.create({
    required String id,
    required String goal,
  }) {
    final now = DateTime.now();
    return MonthlyGoal(
      id: id,
      goal: goal.length > maxGoalLength
          ? goal.substring(0, maxGoalLength)
          : goal,
      month: now.month,
      year: now.year,
      createdAt: now,
    );
  }

  /// Checks if this goal is for the current month
  bool get isCurrentMonth {
    final now = DateTime.now();
    return month == now.month && year == now.year;
  }

  MonthlyGoal copyWith({
    String? id,
    String? goal,
    int? month,
    int? year,
    DateTime? createdAt,
  }) {
    return MonthlyGoal(
      id: id ?? this.id,
      goal: goal ?? this.goal,
      month: month ?? this.month,
      year: year ?? this.year,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, goal, month, year, createdAt];
}
