import 'package:one_ummah/features/dua/schedule/domain/repositories/schedule_repository.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/create_schedule_plan_usecase.dart';

class RemoveDuaFromPlanUseCase {
  final ScheduleRepository _repository;

  RemoveDuaFromPlanUseCase(this._repository);

  Future<void> execute({
    required int duaId,
    required int planId,
  }) async {
    try {
      await _repository.removeDuaFromPlan(duaId, planId);
    } catch (e) {
      if (e is SchedulePlanException) rethrow;
      throw SchedulePlanException('Failed to remove dua from plan: $e');
    }
  }
}
