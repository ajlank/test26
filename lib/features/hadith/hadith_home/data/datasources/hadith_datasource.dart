import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_database.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_book_database.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_database_service.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_section_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_grade_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/subjectwise_category_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/subjectwise_subcategory_entity.dart';

/// Abstract interface for Hadith data source
abstract class HadithDataSource {
  /// Get all hadith books
  Future<List<HadithBookEntity>> getAllBooks({required String languageCode});

  /// Check if a book is downloaded
  Future<bool> isBookDownloaded(String bookName, String languageCode);

  /// Get a specific book by ID
  Future<HadithBookEntity?> getBookById(
    int bookId, {
    required String languageCode,
  });

  /// Get a specific book by internal name (e.g., "bukhari")
  Future<HadithBookEntity?> getBookByName(
    String bookName, {
    required String languageCode,
  });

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

/// Implementation of HadithDataSource that accesses the databases
class HadithDataSourceImpl implements HadithDataSource {
  final HadithDatabaseService _databaseService;

  /// Cache for grades to avoid repeated database queries
  final Map<int, HadithGradeEntity> _gradeCache = {};

  HadithDataSourceImpl(this._databaseService);

  Future<HadithDatabase> get _mainDatabase async {
    return await _databaseService.getDatabaseAsync();
  }

  Future<HadithBookDatabase> _getBookDatabase(
    String bookName, {
    String languageCode = 'bn',
  }) async {
    return await _databaseService.getBookDatabase(
      bookName,
      languageCode: languageCode,
    );
  }

  @override
  Future<bool> isBookDownloaded(String bookName, String languageCode) async {
    try {
      final docDir = await getApplicationDocumentsDirectory();
      final prefix = languageCode == 'id' ? 'indo' : languageCode;
      final fileName = '${prefix}_$bookName.sqlite';
      final file = File(p.join(docDir.path, 'hadith-books', fileName));

      if (!await file.exists()) return false;

      // Validate the file is a valid SQLite database by checking the header
      final raf = await file.open(mode: FileMode.read);
      try {
        final header = await raf.read(16);
        if (header.length < 16) return false;

        // SQLite files start with "SQLite format 3\0"
        const sqliteHeader = [
          0x53,
          0x51,
          0x4c,
          0x69,
          0x74,
          0x65,
          0x20,
          0x66,
          0x6f,
          0x72,
          0x6d,
          0x61,
          0x74,
          0x20,
          0x33,
          0x00,
        ];

        for (int i = 0; i < 16; i++) {
          if (header[i] != sqliteHeader[i]) {
            // File is corrupted - delete it
            await raf.close();
            await file.delete();
            return false;
          }
        }
        return true;
      } finally {
        await raf.close();
      }
    } catch (e) {
      return false;
    }
  }

  @override
  Future<List<HadithBookEntity>> getAllBooks({
    required String languageCode,
  }) async {
    try {
      final database = await _mainDatabase;
      final books = await database.getAllBooks(languageCode: languageCode);

      final List<HadithBookEntity> result = [];
      for (final book in books) {
        final bookName = book['book_name'] as String? ?? '';
        final isDownloaded = await isBookDownloaded(bookName, languageCode);
        result.add(
          _mapToBookEntity(book, languageCode, isDownloaded: isDownloaded),
        );
      }
      return result;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<HadithBookEntity?> getBookById(
    int bookId, {
    required String languageCode,
  }) async {
    try {
      final database = await _mainDatabase;
      final book = await database.getBookById(
        bookId,
        languageCode: languageCode,
      );
      if (book == null) return null;

      final bookName = book['book_name'] as String? ?? '';
      final isDownloaded = await isBookDownloaded(bookName, languageCode);
      return _mapToBookEntity(book, languageCode, isDownloaded: isDownloaded);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<HadithBookEntity?> getBookByName(
    String bookName, {
    required String languageCode,
  }) async {
    try {
      final database = await _mainDatabase;
      final book = await database.getBookByName(
        bookName,
        languageCode: languageCode,
      );
      if (book == null) return null;

      final isDownloaded = await isBookDownloaded(bookName, languageCode);
      return _mapToBookEntity(book, languageCode, isDownloaded: isDownloaded);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<HadithGradeEntity>> getAllGrades({
    required String languageCode,
  }) async {
    try {
      final database = await _mainDatabase;
      final grades = await database.getAllGrades(languageCode: languageCode);
      final entities = grades
          .map((grade) => _mapToGradeEntity(grade, languageCode))
          .toList();

      // Update cache
      for (final entity in entities) {
        _gradeCache[entity.id] = entity;
      }

      return entities;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<HadithGradeEntity?> getGradeById(
    int gradeId, {
    required String languageCode,
  }) async {
    // Check cache first (ignore cache if language doesn't match? For now stay simple)
    if (_gradeCache.containsKey(gradeId)) {
      return _gradeCache[gradeId];
    }

    try {
      final database = await _mainDatabase;
      final grade = await database.getGradeById(
        gradeId,
        languageCode: languageCode,
      );
      if (grade == null) return null;
      final entity = _mapToGradeEntity(grade, languageCode);
      _gradeCache[gradeId] = entity;
      return entity;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<HadithChapterEntity>> getChaptersByBookName(
    String bookName, {
    String languageCode = 'bn',
  }) async {
    try {
      final bookDb = await _getBookDatabase(
        bookName,
        languageCode: languageCode,
      );
      final chapters = await bookDb.getAllChapters();
      return chapters.map((ch) => _mapToChapterEntity(ch)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<HadithChapterEntity?> getChapterById(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  }) async {
    try {
      final bookDb = await _getBookDatabase(
        bookName,
        languageCode: languageCode,
      );
      final chapter = await bookDb.getChapterById(chapterId);
      if (chapter == null) return null;
      return _mapToChapterEntity(chapter);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<HadithSectionEntity>> getSectionsByChapterId(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  }) async {
    try {
      final bookDb = await _getBookDatabase(
        bookName,
        languageCode: languageCode,
      );
      final sections = await bookDb.getSectionsByChapterId(chapterId);
      return sections.map((s) => _mapToSectionEntity(s)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<bool> chapterHasSections(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  }) async {
    try {
      final bookDb = await _getBookDatabase(
        bookName,
        languageCode: languageCode,
      );
      return await bookDb.chapterHasSections(chapterId);
    } catch (e) {
      return false;
    }
  }

  @override
  Future<List<HadithDetailEntity>> getHadithsByChapterId(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  }) async {
    try {
      final bookDb = await _getBookDatabase(
        bookName,
        languageCode: languageCode,
      );
      final hadiths = await bookDb.getHadithsByChapterId(chapterId);

      // Fetch book metadata for localized name and color
      final bookEntity = await getBookByName(
        bookName,
        languageCode: languageCode,
      );
      final localizedBookName = bookEntity?.getTitle(languageCode) ?? bookName;
      final bookNameEn = bookEntity?.abvrCode.isNotEmpty == true
          ? bookEntity!.abvrCode
          : (bookEntity?.titleEn ?? bookName);
      final colorCode = bookEntity?.colorCode;

      // Map hadiths with book name and resolved grades
      final List<HadithDetailEntity> result = [];
      for (final h in hadiths) {
        final gradeId = h['grade_id'] as int?;
        HadithGradeEntity? grade;
        if (gradeId != null) {
          grade = await getGradeById(gradeId, languageCode: languageCode);
        }
        result.add(
          _mapToHadithEntity(
            h,
            bookName: localizedBookName,
            bookNameEn: bookNameEn,
            internalBookName: bookName,
            colorCode: colorCode,
            grade: grade,
          ),
        );
      }
      return result;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<HadithDetailEntity>> getHadithsByChapterAndSectionId(
    String bookName,
    int chapterId,
    int sectionId, {
    String languageCode = 'bn',
  }) async {
    try {
      final bookDb = await _getBookDatabase(
        bookName,
        languageCode: languageCode,
      );
      final hadiths = await bookDb.getHadithsByChapterAndSectionId(
        chapterId,
        sectionId,
      );

      // Fetch book metadata for localized name and color
      final bookEntity = await getBookByName(
        bookName,
        languageCode: languageCode,
      );
      final localizedBookName = bookEntity?.getTitle(languageCode) ?? bookName;
      final bookNameEn = bookEntity?.abvrCode.isNotEmpty == true
          ? bookEntity!.abvrCode
          : (bookEntity?.titleEn ?? bookName);
      final colorCode = bookEntity?.colorCode;

      // Map hadiths with book name and resolved grades
      final List<HadithDetailEntity> result = [];
      for (final h in hadiths) {
        final gradeId = h['grade_id'] as int?;
        HadithGradeEntity? grade;
        if (gradeId != null) {
          grade = await getGradeById(gradeId, languageCode: languageCode);
        }
        result.add(
          _mapToHadithEntity(
            h,
            bookName: localizedBookName,
            bookNameEn: bookNameEn,
            internalBookName: bookName,
            colorCode: colorCode,
            grade: grade,
          ),
        );
      }
      return result;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<HadithDetailEntity?> getHadithByNumber(
    String bookName,
    int hadithNumber, {
    String languageCode = 'bn',
  }) async {
    try {
      final bookDb = await _getBookDatabase(
        bookName,
        languageCode: languageCode,
      );
      final hadith = await bookDb.getHadithByNumber(hadithNumber);
      if (hadith == null) return null;

      // Resolve grade if available
      final gradeId = hadith['grade_id'] as int?;
      HadithGradeEntity? grade;
      if (gradeId != null) {
        grade = await getGradeById(gradeId, languageCode: languageCode);
      }

      // Fetch book metadata for localized name and color
      final bookEntity = await getBookByName(
        bookName,
        languageCode: languageCode,
      );
      final localizedBookName = bookEntity?.getTitle(languageCode) ?? bookName;
      final bookNameEn = bookEntity?.abvrCode.isNotEmpty == true
          ? bookEntity!.abvrCode
          : (bookEntity?.titleEn ?? bookName);
      final colorCode = bookEntity?.colorCode;

      return _mapToHadithEntity(
        hadith,
        bookName: localizedBookName,
        bookNameEn: bookNameEn,
        internalBookName: bookName,
        colorCode: colorCode,
        grade: grade,
      );
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<HadithDetailEntity>> searchHadiths(
    String bookName,
    String query, {
    String languageCode = 'bn',
  }) async {
    try {
      final bookDb = await _getBookDatabase(
        bookName,
        languageCode: languageCode,
      );
      final hadiths = await bookDb.searchHadiths(query);

      // Fetch book metadata for localized name and color
      final bookEntity = await getBookByName(
        bookName,
        languageCode: languageCode,
      );
      final localizedBookName = bookEntity?.getTitle(languageCode) ?? bookName;
      final bookNameEn = bookEntity?.abvrCode.isNotEmpty == true
          ? bookEntity!.abvrCode
          : (bookEntity?.titleEn ?? bookName);
      final colorCode = bookEntity?.colorCode;

      // Map hadiths with book name and resolved grades
      final List<HadithDetailEntity> result = [];
      for (final h in hadiths) {
        final gradeId = h['grade_id'] as int?;
        HadithGradeEntity? grade;
        if (gradeId != null) {
          grade = await getGradeById(gradeId, languageCode: languageCode);
        }
        result.add(
          _mapToHadithEntity(
            h,
            bookName: localizedBookName,
            bookNameEn: bookNameEn,
            internalBookName: bookName,
            colorCode: colorCode,
            grade: grade,
          ),
        );
      }
      return result;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<HadithDetailEntity>> searchHadithsByType(
    String bookName,
    String query,
    String searchType, {
    String languageCode = 'bn',
    int limit = 200,
  }) async {
    try {
      final bookDb = await _getBookDatabase(
        bookName,
        languageCode: languageCode,
      );
      final hadiths = await bookDb.searchHadithsByType(
        query,
        searchType,
        limit: limit,
      );

      // Fetch book metadata for localized name and color
      final bookEntity = await getBookByName(
        bookName,
        languageCode: languageCode,
      );
      final localizedBookName = bookEntity?.getTitle(languageCode) ?? bookName;
      final bookNameEn = bookEntity?.abvrCode.isNotEmpty == true
          ? bookEntity!.abvrCode
          : (bookEntity?.titleEn ?? bookName);
      final colorCode = bookEntity?.colorCode;

      // Map hadiths with book name and resolved grades
      final List<HadithDetailEntity> result = [];
      for (final h in hadiths) {
        final gradeId = h['grade_id'] as int?;
        HadithGradeEntity? grade;
        if (gradeId != null) {
          grade = await getGradeById(gradeId, languageCode: languageCode);
        }
        result.add(
          _mapToHadithEntity(
            h,
            bookName: localizedBookName,
            bookNameEn: bookNameEn,
            internalBookName: bookName,
            colorCode: colorCode,
            grade: grade,
          ),
        );
      }
      return result;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<int> getHadithCount(
    String bookName, {
    String languageCode = 'bn',
  }) async {
    try {
      final bookDb = await _getBookDatabase(
        bookName,
        languageCode: languageCode,
      );
      return await bookDb.getHadithCount();
    } catch (e) {
      return 0;
    }
  }

  @override
  Future<int> getChapterCount(
    String bookName, {
    String languageCode = 'bn',
  }) async {
    try {
      final bookDb = await _getBookDatabase(
        bookName,
        languageCode: languageCode,
      );
      return await bookDb.getChapterCount();
    } catch (e) {
      return 0;
    }
  }

  @override
  Future<List<(HadithSectionEntity, HadithDetailEntity)>>
  getHadithsWithSectionsByChapterId(
    String bookName,
    int chapterId, {
    String languageCode = 'bn',
  }) async {
    try {
      final bookDb = await _getBookDatabase(
        bookName,
        languageCode: languageCode,
      );
      final rows = await bookDb.getHadithsWithSectionsByChapterId(chapterId);

      // Fetch book metadata for localized name and color
      final bookEntity = await getBookByName(
        bookName,
        languageCode: languageCode,
      );
      final localizedBookName = bookEntity?.getTitle(languageCode) ?? bookName;
      final bookNameEn = bookEntity?.abvrCode.isNotEmpty == true
          ? bookEntity!.abvrCode
          : (bookEntity?.titleEn ?? bookName);
      final colorCode = bookEntity?.colorCode;

      final List<(HadithSectionEntity, HadithDetailEntity)> result = [];
      for (final row in rows) {
        // Get grade if available
        final gradeId = row['grade_id'] as int?;
        HadithGradeEntity? grade;
        if (gradeId != null) {
          grade = await getGradeById(gradeId, languageCode: languageCode);
        }

        // Create section entity from joined data
        final section = HadithSectionEntity(
          chapterId: row['chapter_id'] as int,
          sectionId: row['section_id'] as int,
          title: row['section_title'] as String? ?? '',
          preface: row['section_preface'] as String?,
          number: row['section_number'] as String?,
        );

        // Create hadith entity
        final hadith = _mapToHadithEntity(
          row,
          bookName: localizedBookName,
          bookNameEn: bookNameEn,
          internalBookName: bookName,
          colorCode: colorCode,
          grade: grade,
        );

        result.add((section, hadith));
      }
      return result;
    } catch (e) {
      return [];
    }
  }

  // Mapping functions
  HadithBookEntity _mapToBookEntity(
    Map<String, dynamic> data,
    String languageCode, {
    bool isDownloaded = false,
  }) {
    return HadithBookEntity(
      id: data['id'] as int,
      titleBn: data['title'] as String? ?? '',
      // Use title_en from database for English title (language-independent icon display)
      titleEn: data['title_en'] as String? ?? data['title'] as String? ?? '',
      titleAr: data['title_ar'] as String? ?? '',
      numberOfHadisBn: data['hadis_count'] as int? ?? 0,
      numberOfHadisEn: data['hadis_count'] as int? ?? 0,
      numberOfChapters: data['chapter_count'] as int? ?? 0,
      abvrCode: data['abvr_code'] as String? ?? '',
      bookName: data['book_name'] as String? ?? '',
      bookDescrBn: data['book_descr'] as String?,
      bookDescrEn: data['book_descr'] as String?,
      colorCode: data['color_code'] as String?,
      writerId: data['writer_id'] as int?,
      writerName: data['writer_name'] as String?,
      isDownloaded: isDownloaded,
    );
  }

  HadithGradeEntity _mapToGradeEntity(
    Map<String, dynamic> data,
    String languageCode,
  ) {
    return HadithGradeEntity(
      id: data['id'] as int,
      nameBn: data['name'] as String? ?? '',
      descriptionBn: data['description'] as String?,
      nameEn: data['name'] as String? ?? '',
      descriptionEn: data['description'] as String?,
      colorHex: data['color'] as String?,
    );
  }

  HadithChapterEntity _mapToChapterEntity(Map<String, dynamic> data) {
    return HadithChapterEntity(
      chapterId: data['chapter_id'] as int,
      title: data['title'] as String? ?? '',
      hadisRange: data['hadis_range'] as String?,
    );
  }

  HadithSectionEntity _mapToSectionEntity(Map<String, dynamic> data) {
    return HadithSectionEntity(
      chapterId: data['chapter_id'] as int,
      sectionId: data['section_id'] as int,
      title: data['title'] as String? ?? '',
      preface: data['preface'] as String?,
      number: data['number'] as String?,
    );
  }

  HadithDetailEntity _mapToHadithEntity(
    Map<String, dynamic> data, {
    String? bookName,
    String? bookNameEn,
    String? internalBookName,
    String? colorCode,
    HadithGradeEntity? grade,
  }) {
    return HadithDetailEntity(
      chapterId: data['chapter_id'] as int,
      sectionId: data['section_id'] as int,
      hadithId: data['hadith_id'] as int? ?? 0,
      narrator: data['narrator'] as String?,
      content: data['content'] as String?,
      arabicText: data['ar'] as String?,
      arabicTextWithoutDiacritics: data['ar_diacless'] as String?,
      note: data['note'] as String?,
      gradeId: data['grade_id'] as int?,
      bookName: bookName,
      // Use bookNameEn for language-independent icon letter (falls back to bookName if not provided)
      bookNameEn: bookNameEn ?? bookName,
      internalBookName: internalBookName,
      colorCode: colorCode,
      grade: grade,
    );
  }

  @override
  Future<List<SubjectwiseCategoryEntity>> getAllSubjectwiseCategories({
    String languageCode = 'bn',
  }) async {
    try {
      final database = await _mainDatabase;
      final categories = await database.getAllSubjectwiseCategories();

      final List<SubjectwiseCategoryEntity> result = [];
      for (final category in categories) {
        final categoryId = category['id'] as int;
        final subcategories = await database
            .getSubjectwiseSubcategoriesByCategoryId(categoryId);
        final hadithCount = await database
            .getSubjectwiseHadithCountByCategoryId(categoryId);

        result.add(
          SubjectwiseCategoryEntity(
            id: categoryId,
            title: category['title'] as String? ?? '',
            subcategoryCount: subcategories.length,
            hadithCount: hadithCount,
          ),
        );
      }
      return result;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<SubjectwiseSubcategoryEntity>>
  getSubjectwiseSubcategoriesByCategoryId(
    int categoryId, {
    String languageCode = 'bn',
  }) async {
    try {
      final database = await _mainDatabase;
      final subcategories = await database
          .getSubjectwiseSubcategoriesByCategoryId(categoryId);

      final List<SubjectwiseSubcategoryEntity> result = [];
      for (final subcategory in subcategories) {
        final subcategoryId = subcategory['id'] as int;
        final hadithCount = await database
            .getSubjectwiseHadithCountBySubcategoryId(subcategoryId);

        result.add(
          SubjectwiseSubcategoryEntity(
            id: subcategoryId,
            categoryId: subcategory['cat_id'] as int? ?? categoryId,
            title: subcategory['title'] as String? ?? '',
            hadithCount: hadithCount,
          ),
        );
      }
      return result;
    } catch (e) {
      return [];
    }
  }
}
