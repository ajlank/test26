import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_database.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_database_service.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_grade_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_sub_category_ui_state.dart';
import 'package:one_ummah/features/hadith/daily_hadith/domain/repositories/daily_hadith_repository.dart'
    as domain;

/// Implementation of DailyHadithRepository
class DailyHadithRepositoryImpl implements domain.DailyHadithRepository {
  final HadithDatabaseService _databaseService;

  DailyHadithRepositoryImpl({HadithDatabaseService? databaseService})
    : _databaseService = databaseService ?? locate<HadithDatabaseService>();

  @override
  Future<HadithDetailEntity?> getRandomHadith() async {
    final database = await _databaseService.getDatabaseAsync();
    final hadithData = await database.getRandomHadith();
    if (hadithData == null) return null;

    return _mapToEntity(hadithData, database);
  }

  @override
  Future<domain.DailyHadithNavigationData?> getNavigationData({
    required int categoryId,
    required int subcategoryId,
    required int hadithId,
  }) async {
    final database = await _databaseService.getDatabaseAsync();

    final categoryData = await database.getSubjectwiseCategoryById(categoryId);
    if (categoryData == null) return null;

    final subcategoryData = await database.getSubjectwiseSubcategoryById(
      subcategoryId,
    );
    if (subcategoryData == null) return null;

    final hadithCount = await database.getSubjectwiseHadithCountBySubcategoryId(
      subcategoryId,
    );

    final category = CategoryEntity(
      id: categoryData['id'] as int,
      name: categoryData['title'] as String? ?? '',
    );

    final subCategory = SubCategoryModel(
      id: subcategoryData['id'] as int,
      name: subcategoryData['title'] as String? ?? '',
      hadithCount: hadithCount,
      hadithDetailsSubCategoryId: subcategoryId,
    );

    return domain.DailyHadithNavigationData(
      category: category,
      subCategory: subCategory,
      hadithId: hadithId,
    );
  }

  Future<HadithDetailEntity> _mapToEntity(
    Map<String, dynamic> data,
    HadithDatabase database,
  ) async {
    HadithGradeEntity? grade;
    HadithBookEntity? book;

    final gradeId = data['grade_id'] as int?;
    if (gradeId != null) {
      final gradeData = await database.getGradeById(
        gradeId,
        languageCode: 'en',
      );
      if (gradeData != null) {
        grade = HadithGradeEntity(
          id: gradeData['id'] as int,
          nameBn: gradeData['name'] as String? ?? '',
          nameEn: gradeData['name'] as String? ?? '',
          descriptionBn: gradeData['description'] as String?,
          descriptionEn: gradeData['description'] as String?,
          colorHex: gradeData['color'] as String?,
        );
      }
    }

    final bookId = data['book_id'] as int?;
    if (bookId != null) {
      final bookData = await database.getBookById(bookId, languageCode: 'en');
      if (bookData != null) {
        book = HadithBookEntity(
          id: bookData['id'] as int,
          titleBn: bookData['title'] as String? ?? '',
          titleEn:
              bookData['title_en'] as String? ??
              bookData['title'] as String? ??
              '',
          titleAr: bookData['title_ar'] as String? ?? '',
          numberOfHadisBn: bookData['hadis_count'] as int? ?? 0,
          numberOfHadisEn: bookData['hadis_count'] as int? ?? 0,
          numberOfChapters: bookData['chapter_count'] as int? ?? 0,
          abvrCode: bookData['abvr_code'] as String? ?? '',
          bookName: bookData['book_name'] as String? ?? '',
          colorCode: bookData['color_code'] as String?,
        );
      }
    }

    final bookNameEn = (book?.abvrCode.isNotEmpty == true)
        ? book?.abvrCode
        : book?.titleEn;
    final colorCode = book?.colorCode;

    return HadithDetailEntity(
      chapterId: data['cat_id'] as int? ?? 0,
      sectionId: data['subcat_id'] as int? ?? 0,
      hadithId: data['hadith_id'] as int? ?? 0,
      narrator: data['narrator'] as String?,
      content: data['content'] as String?,
      arabicText: data['ar'] as String?,
      arabicTextWithoutDiacritics: data['ar_diacless'] as String?,
      note: data['note'] as String?,
      gradeId: gradeId,
      grade: grade,
      bookName: book?.titleEn,
      bookNameEn: bookNameEn,
      colorCode: colorCode,
    );
  }
}
