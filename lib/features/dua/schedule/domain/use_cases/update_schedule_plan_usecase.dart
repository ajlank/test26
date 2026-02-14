import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/features/dua/schedule/domain/repositories/schedule_repository.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/create_schedule_plan_usecase.dart';

class UpdateSchedulePlanUseCase {
  final ScheduleRepository _repository;

  UpdateSchedulePlanUseCase(this._repository);

  Future<void> execute({required SchedulePlanEntity plan}) async {
    try {
      // Check if plan name already exists (excluding current plan)
      final existingPlan = await _repository.getSchedulePlanByName(plan.planName);
      if (existingPlan != null && existingPlan.id != plan.id) {
        throw const SchedulePlanException('A plan with this name already exists');
      }

      final updatedPlan = plan.copyWith(updatedAt: DateTime.now());
      await _repository.updateSchedulePlan(updatedPlan);
    } catch (e) {
      if (e is SchedulePlanException) rethrow;
      throw SchedulePlanException('Failed to update schedule plan: $e');
    }
  }
}
