import 'package:one_ummah/features/hadith/hadith_home/data/datasources/hadith_datasource.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_section_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_grade_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/subjectwise_category_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/subjectwise_subcategory_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart'
    as domain;

/// Implementation of HadithRepository
class HadithRepositoryImpl implements domain.HadithRepository {
  final HadithDataSource _dataSource;

  HadithRepositoryImpl(this._dataSource);

  @override
  Future<List<HadithBookEntity>> getAllBooks({
    required String languageCode,
  }) async {
    return await _dataSource.getAllBooks(languageCode: languageCode);
  }

  @override
  Future<HadithBookEntity?> getBookById(
    int bookId, {
    required String languageCode,
  }) async {
    return await _dataSource.getBookById(bookId, languageCode: languageCode);
  }

  @override
  Future<bool> isBookDownloaded(String bookName, String languageCode) async {
    return await _dataSource.isBookDownloaded(bookName, languageCode);
  }

  @override
  Future<List<HadithGradeEntity>> getAllGrades({
    required String languageCode,
  }) async {
    return await _dataSource.getAllGrades(languageCode: languageCode);
  }

  @override
  Future<HadithGradeEntity?> getGradeById(
    int gradeId, {
    required String languageCode,
  }) async {
    return await _dataSource.getGradeById(gradeId, languageCode: languageCode);
  }

  @override
  Future<List<HadithChapterEntity>> getChaptersByBookName(
    String bookName, {
    String languageCode = 'bn',
  }) async {
    return await _dataSource.getChaptersByBookName(
      bookName,
      languageCode: languageCode,
    );
  }

  @override
  Future<HadithChapterEntity?> getChapterById(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  }) async {
    return await _dataSource.getChapterById(
      bookName,
      chapterId,
      languageCode: languageCode,
    );
  }

  @override
  Future<List<HadithSectionEntity>> getSectionsByChapterId(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  }) async {
    return await _dataSource.getSectionsByChapterId(
      bookName,
      chapterId,
      languageCode: languageCode,
    );
  }

  @override
  Future<bool> chapterHasSections(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  }) async {
    return await _dataSource.chapterHasSections(
      bookName,
      chapterId,
      languageCode: languageCode,
    );
  }

  @override
  Future<List<HadithDetailEntity>> getHadithsByChapterId(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  }) async {
    return await _dataSource.getHadithsByChapterId(
      bookName,
      chapterId,
      languageCode: languageCode,
    );
  }

  @override
  Future<List<HadithDetailEntity>> getHadithsByChapterAndSectionId(
    String bookName,
    int chapterId,
    int sectionId, {
    String languageCode = 'bn',
  }) async {
    return await _dataSource.getHadithsByChapterAndSectionId(
      bookName,
      chapterId,
      sectionId,
      languageCode: languageCode,
    );
  }

  @override
  Future<HadithDetailEntity?> getHadithByNumber(
    String bookName,
    int hadithNumber, {
    String languageCode = 'bn',
  }) async {
    return await _dataSource.getHadithByNumber(
      bookName,
      hadithNumber,
      languageCode: languageCode,
    );
  }

  @override
  Future<List<HadithDetailEntity>> searchHadiths(
    String bookName,
    String query, {
    String languageCode = 'bn',
  }) async {
    return await _dataSource.searchHadiths(
      bookName,
      query,
      languageCode: languageCode,
    );
  }

  @override
  Future<List<HadithDetailEntity>> searchHadithsByType(
    String bookName,
    String query,
    String searchType, {
    String languageCode = 'bn',
    int limit = 200,
  }) async {
    return await _dataSource.searchHadithsByType(
      bookName,
      query,
      searchType,
      languageCode: languageCode,
      limit: limit,
    );
  }

  @override
  Future<int> getHadithCount(
    String bookName, {
    String languageCode = 'bn',
  }) async {
    return await _dataSource.getHadithCount(
      bookName,
      languageCode: languageCode,
    );
  }

  @override
  Future<int> getChapterCount(
    String bookName, {
    String languageCode = 'bn',
  }) async {
    return await _dataSource.getChapterCount(
      bookName,
      languageCode: languageCode,
    );
  }

  @override
  Future<List<(HadithSectionEntity, HadithDetailEntity)>>
  getHadithsWithSectionsByChapterId(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  }) async {
    return await _dataSource.getHadithsWithSectionsByChapterId(
      bookName,
      chapterId,
      languageCode: languageCode,
    );
  }

  @override
  Future<List<SubjectwiseCategoryEntity>> getAllSubjectwiseCategories({
    String languageCode = 'bn',
  }) async {
    return await _dataSource.getAllSubjectwiseCategories(
      languageCode: languageCode,
    );
  }

  @override
  Future<List<SubjectwiseSubcategoryEntity>>
  getSubjectwiseSubcategoriesByCategoryId(
    int categoryId, {
    String languageCode = 'bn',
  }) async {
    return await _dataSource.getSubjectwiseSubcategoriesByCategoryId(
      categoryId,
      languageCode: languageCode,
    );
  }
}
