import 'package:one_ummah/features/hadith/daily_hadith/domain/repositories/daily_hadith_repository.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';

/// Use case to get a random hadith for the daily hadith feature
class GetDailyHadithUseCase {
  final DailyHadithRepository _repository;

  GetDailyHadithUseCase({required DailyHadithRepository repository})
    : _repository = repository;

  /// Returns a random hadith for display as the daily hadith
  Future<HadithDetailEntity?> call() {
    return _repository.getRandomHadith();
  }
}
