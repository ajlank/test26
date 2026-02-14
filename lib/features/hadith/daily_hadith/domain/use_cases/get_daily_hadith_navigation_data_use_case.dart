import 'package:one_ummah/features/hadith/daily_hadith/domain/repositories/daily_hadith_repository.dart';

/// Use case to get navigation data for navigating to a specific hadith
class GetDailyHadithNavigationDataUseCase {
  final DailyHadithRepository _repository;

  GetDailyHadithNavigationDataUseCase({
    required DailyHadithRepository repository,
  }) : _repository = repository;

  /// Returns navigation data (category, subcategory, hadith ID) for navigating
  /// to the full hadith details view
  Future<DailyHadithNavigationData?> call({
    required int categoryId,
    required int subcategoryId,
    required int hadithId,
  }) {
    return _repository.getNavigationData(
      categoryId: categoryId,
      subcategoryId: subcategoryId,
      hadithId: hadithId,
    );
  }
}
