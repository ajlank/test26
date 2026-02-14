import 'package:one_ummah/features/dua/schedule/domain/repositories/schedule_repository.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/create_schedule_plan_usecase.dart';

class DeleteSchedulePlanUseCase {
  final ScheduleRepository _repository;

  DeleteSchedulePlanUseCase(this._repository);

  Future<void> execute({required int planId}) async {
    try {
      await _repository.deleteSchedulePlan(planId);
    } catch (e) {
      if (e is SchedulePlanException) rethrow;
      throw SchedulePlanException('Failed to delete schedule plan: $e');
    }
  }
}
