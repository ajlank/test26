import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_section_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_grade_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/subjectwise_category_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/subjectwise_subcategory_entity.dart';

/// Abstract repository interface for Hadith data
abstract class HadithRepository {
  /// Get all hadith books
  Future<List<HadithBookEntity>> getAllBooks({required String languageCode});

  /// Get a specific book by ID
  Future<HadithBookEntity?> getBookById(
    int bookId, {
    required String languageCode,
  });

  /// Check if a book is downloaded
  Future<bool> isBookDownloaded(String bookName, String languageCode);

  /// Get all grades
  Future<List<HadithGradeEntity>> getAllGrades({required String languageCode});

  /// Get grade by ID
  Future<HadithGradeEntity?> getGradeById(
    int gradeId, {
    required String languageCode,
  });

  /// Get all chapters for a book
  Future<List<HadithChapterEntity>> getChaptersByBookName(
    String bookName, {
    String languageCode = 'bn',
  });

  /// Get chapter by ID for a book
  Future<HadithChapterEntity?> getChapterById(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  });

  /// Get sections for a chapter
  Future<List<HadithSectionEntity>> getSectionsByChapterId(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  });

  /// Check if chapter has sections
  Future<bool> chapterHasSections(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  });

  /// Get hadiths for a chapter
  Future<List<HadithDetailEntity>> getHadithsByChapterId(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  });

  /// Get hadiths for a specific section
  Future<List<HadithDetailEntity>> getHadithsByChapterAndSectionId(
    String bookName,
    int chapterId,
    int sectionId, {
    String languageCode = 'bn',
  });

  /// Get a specific hadith by number
  Future<HadithDetailEntity?> getHadithByNumber(
    String bookName,
    int hadithNumber, {
    String languageCode = 'bn',
  });

  /// Search hadiths in a book
  Future<List<HadithDetailEntity>> searchHadiths(
    String bookName,
    String query, {
    String languageCode = 'bn',
  });

  /// Search hadiths in a book by search type
  /// [searchType] can be: 'normal', 'full', 'partial', 'number'
  Future<List<HadithDetailEntity>> searchHadithsByType(
    String bookName,
    String query,
    String searchType, {
    String languageCode = 'bn',
    int limit = 200,
  });

  /// Get hadith count for a book
  Future<int> getHadithCount(String bookName, {String languageCode = 'bn'});

  /// Get chapter count for a book
  Future<int> getChapterCount(String bookName, {String languageCode = 'bn'});

  /// Get hadiths with their section data for a chapter
  /// Returns a list of (HadithSectionEntity, HadithDetailEntity) pairs
  Future<List<(HadithSectionEntity, HadithDetailEntity)>>
  getHadithsWithSectionsByChapterId(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  });

  /// Get all subjectwise categories
  Future<List<SubjectwiseCategoryEntity>> getAllSubjectwiseCategories({
    String languageCode = 'bn',
  });

  /// Get subjectwise subcategories by category ID
  Future<List<SubjectwiseSubcategoryEntity>>
  getSubjectwiseSubcategoriesByCategoryId(
    int categoryId, {
    String languageCode = 'bn',
  });
}
