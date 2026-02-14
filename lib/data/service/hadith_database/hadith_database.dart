import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'hadith_database.g.dart';

const String _hadithDbFileName = 'hadith.sqlite';

/// Table for Hadith Books metadata
@DataClassName('BookData')
class Books extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get titleBn => text().named('title_bn').nullable()();
  TextColumn get titleEn => text().named('title_en').nullable()();
  TextColumn get titleUr => text().named('title_ur').nullable()();
  TextColumn get titleIndo => text().named('title_indo').nullable()();
  TextColumn get titleAr => text().named('title_ar').nullable()();
  IntColumn get numberOfHadisBn =>
      integer().named('number_of_hadis_bn').withDefault(const Constant(0))();
  IntColumn get numberOfHadisEn =>
      integer().named('number_of_hadis_en').withDefault(const Constant(0))();
  IntColumn get numberOfHadisUr =>
      integer().named('number_of_hadis_ur').withDefault(const Constant(0))();
  IntColumn get numberOfHadisIndo =>
      integer().named('number_of_hadis_indo').withDefault(const Constant(0))();
  IntColumn get numberOfChapters =>
      integer().named('number_of_chapters').withDefault(const Constant(0))();
  TextColumn get abvrCode => text().named('abvr_code').nullable()();
  TextColumn get bookName => text().named('book_name').nullable()();
  TextColumn get bookDescrBn => text().named('book_descr_bn').nullable()();
  TextColumn get bookDescrEn => text().named('book_descr_en').nullable()();
  TextColumn get bookDescrUr => text().named('book_descr_ur').nullable()();
  TextColumn get bookDescrIndo => text().named('book_descr_indo').nullable()();
  TextColumn get colorCode => text().named('color_code').nullable()();
  IntColumn get writerId => integer().named('writer_id').nullable()();
}

/// Table for Hadith Grades
@DataClassName('GradeData')
class Grades extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nameBn => text().named('name_bn').nullable()();
  TextColumn get descriptionBn => text().named('description_bn').nullable()();
  TextColumn get nameEn => text().named('name_en').nullable()();
  TextColumn get descriptionEn => text().named('description_en').nullable()();
  TextColumn get nameUr => text().named('name_ur').nullable()();
  TextColumn get descriptionUr => text().named('description_ur').nullable()();
  TextColumn get nameIndo => text().named('name_indo').nullable()();
  TextColumn get descriptionIndo =>
      text().named('description_indo').nullable()();
  TextColumn get color => text().nullable()();
}

/// Table for Subjectwise Categories
@DataClassName('SubjectwiseCategoryData')
class SubjectwiseCategories extends Table {
  IntColumn get id => integer()();
  TextColumn get title => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Table for Subjectwise Subcategories
@DataClassName('SubjectwiseSubcategoryData')
class SubjectwiseSubcategories extends Table {
  IntColumn get id => integer()();
  IntColumn get catId => integer().named('cat_id').nullable()();
  TextColumn get title => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Table for Subjectwise Hadiths
@DataClassName('SubjectwiseHadithData')
class SubjectwiseHadiths extends Table {
  IntColumn get id => integer()();
  IntColumn get catId => integer().named('cat_id').nullable()();
  IntColumn get subcatId => integer().named('subcat_id').nullable()();
  IntColumn get bookId => integer().named('book_id').nullable()();
  IntColumn get hadithId => integer().named('hadith_id').nullable()();
  TextColumn get narrator => text().nullable()();
  TextColumn get content => text().nullable()();
  TextColumn get ar => text().nullable()();
  TextColumn get arDiacless => text().named('ar_diacless').nullable()();
  TextColumn get note => text().nullable()();
  IntColumn get gradeId => integer().named('grade_id').nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Table for Writers
@DataClassName('WriterData')
class Writers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nameBn => text().named('name_bn').nullable()();
  TextColumn get desBn => text().named('des_bn').nullable()();
  TextColumn get nameEn => text().named('name_en').nullable()();
  TextColumn get desEn => text().named('des_en').nullable()();
  TextColumn get nameUr => text().named('name_ur').nullable()();
  TextColumn get desUr => text().named('des_ur').nullable()();
  TextColumn get nameIndo => text().named('name_indo').nullable()();
  TextColumn get desIndo => text().named('des_indo').nullable()();
}

@DriftDatabase(
  tables: [
    Books,
    Grades,
    SubjectwiseCategories,
    SubjectwiseSubcategories,
    SubjectwiseHadiths,
    Writers,
  ],
)
class HadithDatabase extends _$HadithDatabase {
  HadithDatabase() : super(_openConnection());

  HadithDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  static LazyDatabase _openConnection() {
    return LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(p.join(dbFolder.path, _hadithDbFileName));

      if (!await file.exists()) {
        throw StateError(
          'Hadith database not found. Please complete the onboarding process first.',
        );
      }

      // Validate file size to ensure it's a valid database
      final fileSize = await file.length();
      if (fileSize < 100) {
        throw StateError(
          'Hadith database file appears to be corrupted (size: $fileSize bytes).',
        );
      }

      // Use regular NativeDatabase instead of createInBackground to avoid
      // isolate communication issues on emulators
      return NativeDatabase(
        file,
        setup: (database) {
          database.execute('PRAGMA cache_size = -8000');
          database.execute('PRAGMA journal_mode = WAL');
          database.execute('PRAGMA synchronous = NORMAL');
        },
      );
    });
  }

  /// Get all hadith books with bilingual support
  Future<List<Map<String, dynamic>>> getAllBooks({
    required String languageCode,
  }) async {
    final titleCol = languageCode == 'bn' ? 'title_bn' : 'title_en';
    final hadisCountCol = languageCode == 'bn'
        ? 'number_of_hadis_bn'
        : 'number_of_hadis_en';
    final descrCol = languageCode == 'bn' ? 'book_descr_bn' : 'book_descr_en';
    final writerNameCol = languageCode == 'bn' ? 'name_bn' : 'name_en';

    // Always include title_en for language-independent icon display
    // Join with writers table to get writer name
    final result = await customSelect(
      '''SELECT b.id, b.$titleCol as title, b.title_en, b.title_ar, b.$hadisCountCol as hadis_count,
         b.number_of_chapters, b.abvr_code, b.book_name, b.$descrCol as book_descr,
         b.color_code, b.writer_id, w.$writerNameCol as writer_name
         FROM books b
         LEFT JOIN writers w ON b.writer_id = w.id
         ORDER BY b.id''',
    ).get();

    return result.map((row) => _mapBookRow(row)).toList();
  }

  /// Get a single book by ID
  Future<Map<String, dynamic>?> getBookById(
    int bookId, {
    required String languageCode,
  }) async {
    final titleCol = languageCode == 'bn' ? 'title_bn' : 'title_en';
    final hadisCountCol = languageCode == 'bn'
        ? 'number_of_hadis_bn'
        : 'number_of_hadis_en';
    final descrCol = languageCode == 'bn' ? 'book_descr_bn' : 'book_descr_en';
    final writerNameCol = languageCode == 'bn' ? 'name_bn' : 'name_en';

    // Always include title_en for language-independent icon display
    // Join with writers table to get writer name
    final result = await customSelect(
      '''SELECT b.id, b.$titleCol as title, b.title_en, b.title_ar, b.$hadisCountCol as hadis_count,
         b.number_of_chapters, b.abvr_code, b.book_name, b.$descrCol as book_descr,
         b.color_code, b.writer_id, w.$writerNameCol as writer_name
         FROM books b
         LEFT JOIN writers w ON b.writer_id = w.id
         WHERE b.id = ?''',
      variables: [Variable<int>(bookId)],
    ).getSingleOrNull();

    if (result == null) return null;
    return _mapBookRow(result);
  }

  /// Get a single book by internal name (e.g., "bukhari")
  Future<Map<String, dynamic>?> getBookByName(
    String bookName, {
    required String languageCode,
  }) async {
    final titleCol = languageCode == 'bn' ? 'title_bn' : 'title_en';
    final hadisCountCol = languageCode == 'bn'
        ? 'number_of_hadis_bn'
        : 'number_of_hadis_en';
    final descrCol = languageCode == 'bn' ? 'book_descr_bn' : 'book_descr_en';
    final writerNameCol = languageCode == 'bn' ? 'name_bn' : 'name_en';

    // Always include title_en for language-independent icon display
    // Join with writers table to get writer name
    final result = await customSelect(
      '''SELECT b.id, b.$titleCol as title, b.title_en, b.title_ar, b.$hadisCountCol as hadis_count,
         b.number_of_chapters, b.abvr_code, b.book_name, b.$descrCol as book_descr,
         b.color_code, b.writer_id, w.$writerNameCol as writer_name
         FROM books b
         LEFT JOIN writers w ON b.writer_id = w.id
         WHERE b.book_name = ?''',
      variables: [Variable<String>(bookName)],
    ).getSingleOrNull();

    if (result == null) return null;
    return _mapBookRow(result);
  }

  Map<String, dynamic> _mapBookRow(QueryRow row) {
    return {
      'id': row.read<int>('id'),
      'title': row.readNullable<String>('title') ?? '',
      'title_en': row.readNullable<String>('title_en') ?? '',
      'title_ar': row.readNullable<String>('title_ar') ?? '',
      'hadis_count': row.read<int>('hadis_count'),
      'chapter_count': row.read<int>('number_of_chapters'),
      'abvr_code': row.readNullable<String>('abvr_code') ?? '',
      'book_name': row.readNullable<String>('book_name') ?? '',
      'book_descr': row.readNullable<String>('book_descr'),
      'color_code': row.readNullable<String>('color_code'),
      'writer_id': row.readNullable<int>('writer_id'),
      'writer_name': row.readNullable<String>('writer_name'),
    };
  }

  /// Get all grades with bilingual support
  Future<List<Map<String, dynamic>>> getAllGrades({
    required String languageCode,
  }) async {
    final nameCol = languageCode == 'bn' ? 'name_bn' : 'name_en';
    final descrCol = languageCode == 'bn' ? 'description_bn' : 'description_en';

    final result = await customSelect(
      '''SELECT id, $nameCol as name, $descrCol as description, color
         FROM grades ORDER BY id''',
    ).get();

    return result
        .map(
          (row) => {
            'id': row.read<int>('id'),
            'name': row.readNullable<String>('name') ?? '',
            'description': row.readNullable<String>('description'),
            'color': row.readNullable<String>('color'),
          },
        )
        .toList();
  }

  /// Get grade by ID
  Future<Map<String, dynamic>?> getGradeById(
    int gradeId, {
    required String languageCode,
  }) async {
    final nameCol = languageCode == 'bn' ? 'name_bn' : 'name_en';
    final descrCol = languageCode == 'bn' ? 'description_bn' : 'description_en';

    final result = await customSelect(
      '''SELECT id, $nameCol as name, $descrCol as description, color
         FROM grades WHERE id = ?''',
      variables: [Variable<int>(gradeId)],
    ).getSingleOrNull();

    if (result == null) return null;
    return {
      'id': result.read<int>('id'),
      'name': result.readNullable<String>('name') ?? '',
      'description': result.readNullable<String>('description'),
      'color': result.readNullable<String>('color'),
    };
  }

  /// Get all subjectwise categories
  Future<List<Map<String, dynamic>>> getAllSubjectwiseCategories() async {
    final result = await customSelect(
      'SELECT id, title FROM subjectwise_categories ORDER BY id',
    ).get();

    return result
        .map(
          (row) => {
            'id': row.read<int>('id'),
            'title': row.readNullable<String>('title') ?? '',
          },
        )
        .toList();
  }

  /// Get subjectwise subcategories by category ID
  Future<List<Map<String, dynamic>>> getSubjectwiseSubcategoriesByCategoryId(
    int categoryId,
  ) async {
    final result = await customSelect(
      '''SELECT id, cat_id, title FROM subjectwise_subcategories
         WHERE cat_id = ? ORDER BY id''',
      variables: [Variable<int>(categoryId)],
    ).get();

    return result
        .map(
          (row) => {
            'id': row.read<int>('id'),
            'cat_id': row.readNullable<int>('cat_id'),
            'title': row.readNullable<String>('title') ?? '',
          },
        )
        .toList();
  }

  /// Get subjectwise hadiths by subcategory ID
  Future<List<Map<String, dynamic>>> getSubjectwiseHadithsBySubcategoryId(
    int subcategoryId,
  ) async {
    final result = await customSelect(
      '''SELECT id, cat_id, subcat_id, book_id, hadith_id, narrator,
         content, ar, ar_diacless, note, grade_id
         FROM subjectwise_hadiths WHERE subcat_id = ? ORDER BY id''',
      variables: [Variable<int>(subcategoryId)],
    ).get();

    return result.map((row) => _mapSubjectwiseHadithRow(row)).toList();
  }

  Map<String, dynamic> _mapSubjectwiseHadithRow(QueryRow row) {
    return {
      'id': row.read<int>('id'),
      'cat_id': row.readNullable<int>('cat_id'),
      'subcat_id': row.readNullable<int>('subcat_id'),
      'book_id': row.readNullable<int>('book_id'),
      'hadith_id': row.readNullable<int>('hadith_id'),
      'narrator': row.readNullable<String>('narrator'),
      'content': row.readNullable<String>('content'),
      'ar': row.readNullable<String>('ar'),
      'ar_diacless': row.readNullable<String>('ar_diacless'),
      'note': row.readNullable<String>('note'),
      'grade_id': row.readNullable<int>('grade_id'),
    };
  }

  /// Get books count
  Future<int> getBooksCount() async {
    final result = await customSelect(
      'SELECT COUNT(*) as count FROM books',
    ).getSingle();
    return result.read<int>('count');
  }

  /// Get a random hadith from subjectwise_hadiths table
  Future<Map<String, dynamic>?> getRandomHadith() async {
    try {
      final result = await customSelect(
        '''SELECT id, cat_id, subcat_id, book_id, hadith_id, narrator,
           content, ar, ar_diacless, note, grade_id
           FROM subjectwise_hadiths
           WHERE content IS NOT NULL AND content != ''
           ORDER BY RANDOM() LIMIT 1''',
      ).getSingleOrNull();

      if (result == null) return null;
      return _mapSubjectwiseHadithRow(result);
    } catch (e) {
      return null;
    }
  }

  /// Get a random hadith with translation length filter
  Future<Map<String, dynamic>?> getRandomHadithWithMaxLength({
    int maxTranslationLength = 150,
  }) async {
    try {
      final result = await customSelect(
        '''SELECT h.id, h.cat_id, h.subcat_id, h.book_id, h.hadith_id, h.narrator,
           h.content, h.ar, h.ar_diacless, h.note, h.grade_id,
           c.title as category_title
           FROM subjectwise_hadiths h
           LEFT JOIN subjectwise_categories c ON h.cat_id = c.id
           WHERE h.content IS NOT NULL AND h.content != ''
           AND h.ar IS NOT NULL AND h.ar != ''
           AND LENGTH(h.content) <= ?
           ORDER BY RANDOM() LIMIT 1''',
        variables: [Variable.withInt(maxTranslationLength)],
      ).getSingleOrNull();

      if (result == null) return null;
      return {
        'id': result.read<int>('id'),
        'cat_id': result.readNullable<int>('cat_id'),
        'subcat_id': result.readNullable<int>('subcat_id'),
        'book_id': result.readNullable<int>('book_id'),
        'hadith_id': result.readNullable<int>('hadith_id'),
        'narrator': result.readNullable<String>('narrator'),
        'content': result.readNullable<String>('content'),
        'ar': result.readNullable<String>('ar'),
        'ar_diacless': result.readNullable<String>('ar_diacless'),
        'note': result.readNullable<String>('note'),
        'grade_id': result.readNullable<int>('grade_id'),
        'category_title': result.readNullable<String>('category_title'),
      };
    } catch (e) {
      return null;
    }
  }

  /// Get a subjectwise category by ID
  Future<Map<String, dynamic>?> getSubjectwiseCategoryById(
    int categoryId,
  ) async {
    try {
      final result = await customSelect(
        'SELECT id, title FROM subjectwise_categories WHERE id = ?',
        variables: [Variable<int>(categoryId)],
      ).getSingleOrNull();

      if (result == null) return null;
      return {
        'id': result.read<int>('id'),
        'title': result.readNullable<String>('title') ?? '',
      };
    } catch (e) {
      return null;
    }
  }

  /// Get a subjectwise subcategory by ID
  Future<Map<String, dynamic>?> getSubjectwiseSubcategoryById(
    int subcategoryId,
  ) async {
    try {
      final result = await customSelect(
        'SELECT id, cat_id, title FROM subjectwise_subcategories WHERE id = ?',
        variables: [Variable<int>(subcategoryId)],
      ).getSingleOrNull();

      if (result == null) return null;
      return {
        'id': result.read<int>('id'),
        'cat_id': result.readNullable<int>('cat_id'),
        'title': result.readNullable<String>('title') ?? '',
      };
    } catch (e) {
      return null;
    }
  }

  /// Get hadith count for a subcategory
  Future<int> getSubjectwiseHadithCountBySubcategoryId(
    int subcategoryId,
  ) async {
    try {
      final result = await customSelect(
        'SELECT COUNT(*) as count FROM subjectwise_hadiths WHERE subcat_id = ?',
        variables: [Variable<int>(subcategoryId)],
      ).getSingle();
      return result.read<int>('count');
    } catch (e) {
      return 0;
    }
  }

  /// Get total hadith count for a category (sum of all subcategories)
  Future<int> getSubjectwiseHadithCountByCategoryId(int categoryId) async {
    try {
      final result = await customSelect(
        'SELECT COUNT(*) as count FROM subjectwise_hadiths WHERE cat_id = ?',
        variables: [Variable<int>(categoryId)],
      ).getSingle();
      return result.read<int>('count');
    } catch (e) {
      return 0;
    }
  }
}
