import 'package:one_ummah/features/aamal/domain/entities/daily_aamal_summary.dart';
import 'package:one_ummah/features/aamal/domain/repositories/aamal_repository.dart';

/// Use case to get daily aamal tasks summary for a specific date
class GetDailyTasksUseCase {
  final AamalRepository _repository;

  GetDailyTasksUseCase({required AamalRepository repository})
      : _repository = repository;

  Future<DailyAamalSummary> call(DateTime date) {
    return _repository.getDailySummary(date);
  }

  Stream<DailyAamalSummary> watch(DateTime date) {
    return _repository.watchDailySummary(date);
  }
}
