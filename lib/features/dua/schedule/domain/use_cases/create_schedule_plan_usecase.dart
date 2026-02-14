import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/features/dua/schedule/domain/repositories/schedule_repository.dart';

/// Exception thrown when a schedule plan operation fails
class SchedulePlanException implements Exception {
  final String message;
  const SchedulePlanException(this.message);

  @override
  String toString() => message;
}

class CreateSchedulePlanUseCase {
  final ScheduleRepository _repository;

  CreateSchedulePlanUseCase(this._repository);

  Future<SchedulePlanEntity> execute({
    required String planName,
    String? description,
    bool? notificationsEnabled,
    int? reminderHour,
    int? reminderMinute,
    bool? isRecurring,
    List<int>? recurringDays,
  }) async {
    try {
      // Check if plan name already exists
      final existingPlan = await _repository.getSchedulePlanByName(planName);
      if (existingPlan != null) {
        throw const SchedulePlanException('A plan with this name already exists');
      }

      final plan = SchedulePlanEntity(
        planName: planName,
        description: description,
        notificationsEnabled: notificationsEnabled ?? false,
        reminderHour: reminderHour ?? 9,
        reminderMinute: reminderMinute ?? 0,
        isRecurring: isRecurring ?? false,
        recurringDays: recurringDays ?? [],
        createdAt: DateTime.now(),
      );

      return await _repository.createSchedulePlan(plan);
    } catch (e) {
      if (e is SchedulePlanException) rethrow;
      throw SchedulePlanException('Failed to create schedule plan: $e');
    }
  }
}
