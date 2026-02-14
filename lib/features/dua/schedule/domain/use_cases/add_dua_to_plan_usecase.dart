import 'package:one_ummah/features/dua/schedule/domain/repositories/schedule_repository.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/create_schedule_plan_usecase.dart';

class AddDuaToPlanUseCase {
  final ScheduleRepository _repository;

  AddDuaToPlanUseCase(this._repository);

  Future<void> execute({
    required int duaId,
    required int planId,
  }) async {
    try {
      // Check if dua is already in plan
      final isInPlan = await _repository.isDuaInPlan(duaId, planId);
      if (isInPlan) {
        throw const SchedulePlanException('Dua is already in this plan');
      }

      await _repository.addDuaToPlan(duaId, planId);
    } catch (e) {
      if (e is SchedulePlanException) rethrow;
      throw SchedulePlanException('Failed to add dua to plan: $e');
    }
  }
}
