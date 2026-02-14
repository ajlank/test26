import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';
import 'package:one_ummah/features/tracker/domain/repositories/salah_tracker_repository.dart';

/// Use case to get daily tracker summary for a specific date
class GetDailyTrackerUseCase {
  final SalahTrackerRepository _repository;

  GetDailyTrackerUseCase({required SalahTrackerRepository repository})
    : _repository = repository;

  Future<DailyTrackerSummary> call(DateTime date) {
    return _repository.getTrackerForDate(date);
  }

  Stream<DailyTrackerSummary> watch(DateTime date) {
    return _repository.watchTrackerForDate(date);
  }
}
