import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/features/tracker/domain/entities/salah_tracker_entry.dart';
import 'package:one_ummah/features/tracker/domain/repositories/salah_tracker_repository.dart';

/// Use case to toggle prayer completion status
class TogglePrayerCompletionUseCase {
  final SalahTrackerRepository _repository;

  TogglePrayerCompletionUseCase({required SalahTrackerRepository repository})
    : _repository = repository;

  Future<SalahTrackerEntry> call({
    required DateTime date,
    required PrayerType prayerType,
  }) {
    return _repository.togglePrayerCompletion(
      date: date,
      prayerType: prayerType,
    );
  }
}
