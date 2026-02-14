import 'package:one_ummah/features/journal/domain/entities/monthly_goal.dart';

/// Model class for MonthlyGoal with JSON serialization support
class MonthlyGoalModel {
  final String id;
  final String goal;
  final int month;
  final int year;
  final DateTime createdAt;

  const MonthlyGoalModel({
    required this.id,
    required this.goal,
    required this.month,
    required this.year,
    required this.createdAt,
  });

  /// Creates a MonthlyGoalModel from JSON map
  factory MonthlyGoalModel.fromJson(Map<String, dynamic> json) {
    return MonthlyGoalModel(
      id: json['id'] as String,
      goal: json['goal'] as String,
      month: json['month'] as int,
      year: json['year'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  /// Converts this model to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'goal': goal,
      'month': month,
      'year': year,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Creates a MonthlyGoalModel from a MonthlyGoal entity
  factory MonthlyGoalModel.fromEntity(MonthlyGoal entity) {
    return MonthlyGoalModel(
      id: entity.id,
      goal: entity.goal,
      month: entity.month,
      year: entity.year,
      createdAt: entity.createdAt,
    );
  }

  /// Converts this model to a MonthlyGoal entity
  MonthlyGoal toEntity() {
    return MonthlyGoal(
      id: id,
      goal: goal,
      month: month,
      year: year,
      createdAt: createdAt,
    );
  }

  /// Creates a storage key for this goal (YYYYMM format)
  String get storageKey => '$year${month.toString().padLeft(2, '0')}';

  /// Creates a storage key from month and year
  static String createStorageKey(int month, int year) {
    return '$year${month.toString().padLeft(2, '0')}';
  }
}
