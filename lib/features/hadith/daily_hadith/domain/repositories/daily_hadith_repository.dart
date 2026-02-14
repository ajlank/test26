import 'package:one_ummah/features/hadith/hadith_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_sub_category_ui_state.dart';

/// Data class for navigation-related hadith information
class DailyHadithNavigationData {
  final CategoryEntity category;
  final SubCategoryModel subCategory;
  final int hadithId;

  const DailyHadithNavigationData({
    required this.category,
    required this.subCategory,
    required this.hadithId,
  });
}

/// Abstract repository interface for Daily Hadith data
abstract class DailyHadithRepository {
  /// Get a random hadith for the daily hadith feature
  Future<HadithDetailEntity?> getRandomHadith();

  /// Get navigation data for navigating to a specific hadith
  Future<DailyHadithNavigationData?> getNavigationData({
    required int categoryId,
    required int subcategoryId,
    required int hadithId,
  });
}
