import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:one_ummah/core/constants/language_constants.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'dua_database.g.dart';

const String _duaDbFileName = 'dua.sqlite';

@DataClassName('CategoryData')
class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nameEn => text().named('name_en').nullable()();
  TextColumn get nameBn => text().named('name_bn').nullable()();
  TextColumn get icon => text().nullable()();
  IntColumn get duaCount =>
      integer().named('dua_count').withDefault(const Constant(0))();
  IntColumn get subcatCount =>
      integer().named('subcat_count').withDefault(const Constant(0))();
}

@DataClassName('SubcategoryData')
class Subcategories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nameEn => text().named('name_en').nullable()();
  TextColumn get nameBn => text().named('name_bn').nullable()();
  IntColumn get catId => integer().named('cat_id').nullable()();
}

@DataClassName('DuaData')
class Duas extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get groups => text().nullable()();
  TextColumn get nameEn => text().named('name_en').nullable()();
  TextColumn get nameBn => text().named('name_bn').nullable()();
  TextColumn get contentEn => text().named('content_en').nullable()();
  TextColumn get contentBn => text().named('content_bn').nullable()();
  TextColumn get uthmani => text().nullable()();
  TextColumn get indopak => text().nullable()();
  TextColumn get clean => text().nullable()();
  TextColumn get transliteration => text().nullable()();
  TextColumn get transliterationBn =>
      text().named('transliteration_bn').nullable()();
  TextColumn get translationEn => text().named('translation_en').nullable()();
  TextColumn get translationBn => text().named('translation_bn').nullable()();
  TextColumn get noteEn => text().named('note_en').nullable()();
  TextColumn get noteBn => text().named('note_bn').nullable()();
  TextColumn get referenceEn => text().named('reference_en').nullable()();
  TextColumn get referenceBn => text().named('reference_bn').nullable()();
  IntColumn get audio => integer().nullable()();
  IntColumn get catId => integer().named('cat_id').nullable()();
  IntColumn get subcatId => integer().named('subcat_id').nullable()();
}

@DataClassName('RuqyahCategoryData')
class RuqyahCategories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get type => text()();
  TextColumn get nameEn => text().named('name_en').nullable()();
  TextColumn get nameBn => text().named('name_bn').nullable()();
  TextColumn get icon => text().nullable()();
}

@DataClassName('RuqyahSubcategoryData')
class RuqyahSubcategories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get type => text()();
  TextColumn get nameEn => text().named('name_en').nullable()();
  TextColumn get nameBn => text().named('name_bn').nullable()();
  IntColumn get catId => integer().named('cat_id').nullable()();
}

@DataClassName('RuqyahDetailData')
class RuqyahDetails extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get topicId => integer().named('topic_id').nullable()();
  TextColumn get topicNameEn => text().named('topic_name_en').nullable()();
  TextColumn get topicNameBn => text().named('topic_name_bn').nullable()();
  TextColumn get textEn => text().named('text_en').nullable()();
  TextColumn get textBn => text().named('text_bn').nullable()();
  IntColumn get catId => integer().named('cat_id').nullable()();
  IntColumn get subcatId => integer().named('subcat_id').nullable()();
}

@DataClassName('RuqyahInstantData')
class RuqyahInstants extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get topicId => integer().named('topic_id').nullable()();
  TextColumn get topicNameEn => text().named('topic_name_en').nullable()();
  TextColumn get topicNameBn => text().named('topic_name_bn').nullable()();
  TextColumn get nameEn => text().named('name_en').nullable()();
  TextColumn get nameBn => text().named('name_bn').nullable()();
  TextColumn get content => text().nullable()();
  TextColumn get uthmani => text().nullable()();
  TextColumn get transliteration => text().nullable()();
  TextColumn get transliterationBn =>
      text().named('transliteration_bn').nullable()();
  TextColumn get translationEn => text().named('translation_en').nullable()();
  TextColumn get translationBn => text().named('translation_bn').nullable()();
  TextColumn get referenceEn => text().named('reference_en').nullable()();
  TextColumn get referenceBn => text().named('reference_bn').nullable()();
  IntColumn get catId => integer().named('cat_id').nullable()();
  IntColumn get subcatId => integer().named('subcat_id').nullable()();
  TextColumn get audio => text().nullable()();
}

@DataClassName('RuqyahVideoData')
class RuqyahVideos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nameEn => text().named('name_en').nullable()();
  TextColumn get nameBn => text().named('name_bn').nullable()();
  TextColumn get author => text().nullable()();
  IntColumn get linkId => integer().named('link_id').nullable()();
  TextColumn get link => text().nullable()();
  IntColumn get catId => integer().named('cat_id').nullable()();
  IntColumn get subcatId => integer().named('subcat_id').nullable()();
}

@DriftDatabase(
  tables: [
    Categories,
    Subcategories,
    Duas,
    RuqyahCategories,
    RuqyahSubcategories,
    RuqyahDetails,
    RuqyahInstants,
    RuqyahVideos,
  ],
)
class DuaDatabase extends _$DuaDatabase {
  DuaDatabase() : super(_openConnection());

  DuaDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  static LazyDatabase _openConnection() {
    return LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(p.join(dbFolder.path, _duaDbFileName));

      if (!await file.exists()) {
        throw StateError(
          'Dua database not found. Please complete the onboarding process first.',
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

  /// Get all dua categories with bilingual support
  Future<List<Map<String, dynamic>>> getAllDuaCategories({
    required String languageCode,
  }) async {
    final nameColumn = languageCode == LanguageConstants.bengali
        ? 'name_bn'
        : 'name_en';
    final result = await customSelect(
      "SELECT id, $nameColumn as name, icon, dua_count, subcat_count FROM categories WHERE $nameColumn IS NOT NULL AND $nameColumn != '' ORDER BY id",
    ).get();

    return result
        .map(
          (row) => {
            'id': row.read<int>('id'),
            'name': row.readNullable<String>('name') ?? '',
            'icon': row.readNullable<String>('icon'),
            'dua_count': row.read<int>('dua_count'),
            'subcat_count': row.read<int>('subcat_count'),
          },
        )
        .toList();
  }

  /// Get a single category by ID with bilingual support
  Future<Map<String, dynamic>?> getCategoryById(
    int categoryId, {
    required String languageCode,
  }) async {
    final nameColumn = languageCode == LanguageConstants.bengali
        ? 'name_bn'
        : 'name_en';
    final result = await customSelect(
      "SELECT id, $nameColumn as name, icon, dua_count, subcat_count FROM categories WHERE id = ? AND $nameColumn IS NOT NULL AND $nameColumn != ''",
      variables: [Variable<int>(categoryId)],
    ).getSingleOrNull();

    if (result == null) return null;
    return {
      'id': result.read<int>('id'),
      'name': result.readNullable<String>('name') ?? '',
      'icon': result.readNullable<String>('icon'),
      'dua_count': result.read<int>('dua_count'),
      'subcat_count': result.read<int>('subcat_count'),
    };
  }

  /// Get a single subcategory by ID with bilingual support
  Future<Map<String, dynamic>?> getSubcategoryById(
    int subcategoryId, {
    required String languageCode,
  }) async {
    final nameColumn = languageCode == LanguageConstants.bengali
        ? 'name_bn'
        : 'name_en';
    final result = await customSelect(
      "SELECT id, $nameColumn as name, cat_id FROM subcategories WHERE id = ? AND $nameColumn IS NOT NULL AND $nameColumn != ''",
      variables: [Variable<int>(subcategoryId)],
    ).getSingleOrNull();

    if (result == null) return null;
    return {
      'id': result.read<int>('id'),
      'name': result.readNullable<String>('name') ?? '',
      'cat_id': result.readNullable<int>('cat_id'),
    };
  }

  /// Get subcategories by category ID with bilingual support
  Future<List<Map<String, dynamic>>> getSubcategoriesByCategoryId(
    int categoryId, {
    required String languageCode,
  }) async {
    final nameColumn = languageCode == LanguageConstants.bengali
        ? 'name_bn'
        : 'name_en';
    final result = await customSelect(
      "SELECT id, $nameColumn as name, cat_id FROM subcategories WHERE cat_id = ? AND $nameColumn IS NOT NULL AND $nameColumn != '' ORDER BY id",
      variables: [Variable<int>(categoryId)],
    ).get();

    return result
        .map(
          (row) => {
            'id': row.read<int>('id'),
            'name': row.readNullable<String>('name') ?? '',
            'cat_id': row.read<int>('cat_id'),
          },
        )
        .toList();
  }

  /// Get subcategories with dua counts
  Future<List<Map<String, dynamic>>> getSubcategoriesWithCountsByCategoryId(
    int categoryId, {
    required String languageCode,
  }) async {
    final nameColumn = languageCode == LanguageConstants.bengali
        ? 'name_bn'
        : 'name_en';
    final result = await customSelect(
      '''
      SELECT s.id, s.$nameColumn as name, s.cat_id, COALESCE(d.dua_count, 0) AS dua_count
      FROM subcategories s
      LEFT JOIN (
        SELECT subcat_id, COUNT(*) AS dua_count
        FROM duas
        WHERE $nameColumn IS NOT NULL AND $nameColumn != ''
        GROUP BY subcat_id
      ) d ON s.id = d.subcat_id
      WHERE s.cat_id = ? AND s.$nameColumn IS NOT NULL AND s.$nameColumn != ''
      ORDER BY s.id
      ''',
      variables: [Variable<int>(categoryId)],
    ).get();

    return result
        .map(
          (row) => {
            'id': row.read<int>('id'),
            'name': row.readNullable<String>('name') ?? '',
            'cat_id': row.read<int>('cat_id'),
            'dua_count': row.read<int>('dua_count'),
          },
        )
        .toList();
  }

  /// Get all duas by category ID with bilingual support
  Future<List<Map<String, dynamic>>> getDuasByCategoryId(
    int categoryId, {
    required String languageCode,
  }) async {
    final isBengali = languageCode == LanguageConstants.bengali;
    final nameCol = isBengali ? 'name_bn' : 'name_en';
    final transliterationCol = isBengali
        ? 'transliteration_bn'
        : 'transliteration';
    final translationCol = isBengali ? 'translation_bn' : 'translation_en';
    final noteCol = isBengali ? 'note_bn' : 'note_en';
    final referenceCol = isBengali ? 'reference_bn' : 'reference_en';
    final contentCol = isBengali ? 'content_bn' : 'content_en';

    final result = await customSelect(
      '''SELECT id, groups, $nameCol as name, $contentCol as content, uthmani, indopak, clean,
         $transliterationCol as transliteration, $translationCol as translation, $noteCol as note,
         $referenceCol as reference, audio, cat_id, subcat_id
         FROM duas WHERE cat_id = ? AND $nameCol IS NOT NULL AND $nameCol != '' ORDER BY id''',
      variables: [Variable<int>(categoryId)],
    ).get();

    return result.map((row) => _mapDuaRow(row)).toList();
  }

  /// Get all duas by subcategory ID with bilingual support
  Future<List<Map<String, dynamic>>> getDuasBySubcategoryId(
    int subcategoryId, {
    required String languageCode,
  }) async {
    final isBengali = languageCode == LanguageConstants.bengali;
    final nameCol = isBengali ? 'name_bn' : 'name_en';
    final transliterationCol = isBengali
        ? 'transliteration_bn'
        : 'transliteration';
    final translationCol = isBengali ? 'translation_bn' : 'translation_en';
    final noteCol = isBengali ? 'note_bn' : 'note_en';
    final referenceCol = isBengali ? 'reference_bn' : 'reference_en';
    final contentCol = isBengali ? 'content_bn' : 'content_en';

    final result = await customSelect(
      '''SELECT id, groups, $nameCol as name, $contentCol as content, uthmani, indopak, clean,
         $transliterationCol as transliteration,
         $translationCol as translation,
         $noteCol as note,
         $referenceCol as reference, audio, cat_id, subcat_id
         FROM duas WHERE subcat_id = ? AND $nameCol IS NOT NULL AND $nameCol != '' ORDER BY id''',
      variables: [Variable<int>(subcategoryId)],
    ).get();

    return result.map((row) => _mapDuaRow(row)).toList();
  }

  /// Get a specific dua by ID with bilingual support
  Future<Map<String, dynamic>?> getDuaById(
    int duaId, {
    required String languageCode,
  }) async {
    final isBengali = languageCode == LanguageConstants.bengali;
    final nameCol = isBengali ? 'name_bn' : 'name_en';
    final transliterationCol = isBengali
        ? 'transliteration_bn'
        : 'transliteration';
    final translationCol = isBengali ? 'translation_bn' : 'translation_en';
    final noteCol = isBengali ? 'note_bn' : 'note_en';
    final referenceCol = isBengali ? 'reference_bn' : 'reference_en';
    final contentCol = isBengali ? 'content_bn' : 'content_en';

    final result = await customSelect(
      "SELECT id, groups, $nameCol as name, $contentCol as content, uthmani, indopak, clean, "
      "$transliterationCol as transliteration, "
      "$translationCol as translation, $noteCol as note, "
      "$referenceCol as reference, audio, cat_id, subcat_id "
      "FROM duas WHERE id = ? AND $nameCol IS NOT NULL AND $nameCol != ''",
      variables: [Variable<int>(duaId)],
    ).getSingleOrNull();

    if (result == null) return null;
    return _mapDuaRow(result);
  }

  Map<String, dynamic> _mapDuaRow(QueryRow row) {
    return {
      'id': row.read<int>('id'),
      'groups': row.readNullable<String>('groups'),
      'name': row.readNullable<String>('name'),
      'content': row.readNullable<String>('content'),
      'uthmani': row.readNullable<String>('uthmani'),
      'indopak': row.readNullable<String>('indopak'),
      'clean': row.readNullable<String>('clean'),
      'transliteration': row.readNullable<String>('transliteration'),
      'translation': row.readNullable<String>('translation'),
      'note': row.readNullable<String>('note'),
      'reference': row.readNullable<String>('reference'),
      'audio': row.readNullable<int>('audio'),
      'cat_id': row.readNullable<int>('cat_id'),
      'subcat_id': row.readNullable<int>('subcat_id'),
    };
  }

  /// Get all ruqyah categories with language-specific tables
  Future<List<Map<String, dynamic>>> getAllRuqyahCategories({
    required String languageCode,
  }) async {
    final suffix = languageCode == LanguageConstants.bengali ? 'bn' : 'en';
    final catTable = 'ruqyah_categories_$suffix';
    final subcatTable = 'ruqyah_subcategories_$suffix';
    final detailsTable = 'ruqyah_details_$suffix';
    final instantsTable = 'ruqyah_instants_$suffix';

    final result = await customSelect('''
      SELECT rc.id, rc.type, rc.name, rc.icon,
             COALESCE(sc.subcat_count, 0) AS subcat_count,
             COALESCE(dc.dua_count, 0) AS dua_count
      FROM $catTable rc
      LEFT JOIN (
        SELECT cat_id, COUNT(*) AS subcat_count
        FROM $subcatTable rs
        WHERE (rs.name IS NOT NULL AND rs.name != '')
           OR (EXISTS (SELECT 1 FROM $detailsTable WHERE subcat_id = rs.id AND topic_name IS NOT NULL AND topic_name != ''))
           OR (EXISTS (SELECT 1 FROM $instantsTable WHERE subcat_id = rs.id AND topic_name IS NOT NULL AND topic_name != ''))
        GROUP BY cat_id
      ) sc ON rc.id = sc.cat_id
      LEFT JOIN (
        SELECT cat_id, COUNT(*) AS dua_count
        FROM $instantsTable
        WHERE topic_name IS NOT NULL AND topic_name != ''
        GROUP BY cat_id
      ) dc ON rc.id = dc.cat_id
      WHERE rc.name IS NOT NULL AND rc.name != ''
      ORDER BY rc.id
      ''').get();

    return result
        .map(
          (row) => {
            'id': row.read<int>('id'),
            'type': row.read<String>('type'),
            'name': row.readNullable<String>('name') ?? '',
            'icon': row.readNullable<String>('icon'),
            'subcat_count': row.read<int>('subcat_count'),
            'dua_count': row.read<int>('dua_count'),
          },
        )
        .toList();
  }

  /// Get ruqyah subcategories by category ID
  Future<List<Map<String, dynamic>>> getRuqyahSubcategoriesByCategoryId(
    int categoryId, {
    required String languageCode,
  }) async {
    final suffix = languageCode == LanguageConstants.bengali ? 'bn' : 'en';
    final subcatTable = 'ruqyah_subcategories_$suffix';
    final detailsTable = 'ruqyah_details_$suffix';
    final instantsTable = 'ruqyah_instants_$suffix';

    final result = await customSelect(
      '''
      SELECT rs.id, rs.type,
             CASE
               WHEN rs.name IS NOT NULL AND rs.name != '' THEN rs.name
               WHEN EXISTS (SELECT 1 FROM $detailsTable WHERE subcat_id = rs.id AND topic_name IS NOT NULL AND topic_name != '') THEN
                 (SELECT topic_name FROM $detailsTable WHERE subcat_id = rs.id AND topic_name IS NOT NULL AND topic_name != '' LIMIT 1)
               ELSE (
                 SELECT topic_name FROM $instantsTable WHERE subcat_id = rs.id AND topic_name IS NOT NULL AND topic_name != '' LIMIT 1
               )
             END as name,
             rs.cat_id
      FROM $subcatTable rs
      WHERE rs.cat_id = ?
      AND (
        (rs.name IS NOT NULL AND rs.name != '')
        OR
        (EXISTS (SELECT 1 FROM $detailsTable WHERE subcat_id = rs.id AND topic_name IS NOT NULL AND topic_name != ''))
        OR
        (EXISTS (SELECT 1 FROM $instantsTable WHERE subcat_id = rs.id AND topic_name IS NOT NULL AND topic_name != ''))
      )
      ORDER BY rs.id
      ''',
      variables: [Variable<int>(categoryId)],
    ).get();

    return result
        .map(
          (row) => {
            'id': row.read<int>('id'),
            'type': row.read<String>('type'),
            'name': row.readNullable<String>('name') ?? '',
            'cat_id': row.read<int>('cat_id'),
          },
        )
        .toList();
  }

  /// Get ruqyah subcategories with topic counts by category ID
  /// Counts DISTINCT topic_id from both ruqyah_details and ruqyah_instants (topic_id > 0)
  Future<List<Map<String, dynamic>>>
  getRuqyahSubcategoriesWithCountsByCategoryId(
    int categoryId, {
    required String languageCode,
  }) async {
    final suffix = languageCode == LanguageConstants.bengali ? 'bn' : 'en';
    final subcatTable = 'ruqyah_subcategories_$suffix';
    final detailsTable = 'ruqyah_details_$suffix';
    final instantsTable = 'ruqyah_instants_$suffix';

    final result = await customSelect(
      '''
      SELECT rs.id, rs.type,
             COALESCE(
               NULLIF(rs.name, ''),
               (SELECT topic_name FROM $detailsTable WHERE subcat_id = rs.id AND topic_name IS NOT NULL AND topic_name != '' LIMIT 1),
               (SELECT topic_name FROM $instantsTable WHERE subcat_id = rs.id AND topic_name IS NOT NULL AND topic_name != '' LIMIT 1)
             ) as name,
             rs.cat_id,
             COALESCE(tc.topic_count, 0) AS topic_count
      FROM $subcatTable rs
      LEFT JOIN (
        SELECT subcat_id, COUNT(DISTINCT topic_id) as topic_count FROM (
          SELECT subcat_id, topic_id FROM $detailsTable
            WHERE topic_id IS NOT NULL AND topic_id > 0 AND (topic_name IS NOT NULL AND topic_name != '' OR text IS NOT NULL AND text != '')
          UNION
          SELECT subcat_id, topic_id FROM $instantsTable
            WHERE topic_id IS NOT NULL AND topic_id > 0 AND (topic_name IS NOT NULL AND topic_name != '' OR name IS NOT NULL AND name != '' OR content IS NOT NULL AND content != '')
        ) GROUP BY subcat_id
      ) tc ON rs.id = tc.subcat_id
      WHERE rs.cat_id = ?
      AND (
        (rs.name IS NOT NULL AND rs.name != '')
        OR
        (EXISTS (SELECT 1 FROM $detailsTable WHERE subcat_id = rs.id AND (topic_name IS NOT NULL AND topic_name != '' OR text IS NOT NULL AND text != '')))
        OR
        (EXISTS (SELECT 1 FROM $instantsTable WHERE subcat_id = rs.id AND (topic_name IS NOT NULL AND topic_name != '' OR name IS NOT NULL AND name != '' OR content IS NOT NULL AND content != '')))
      )
      ORDER BY rs.id
      ''',
      variables: [Variable<int>(categoryId)],
    ).get();

    return result
        .map(
          (row) => {
            'id': row.read<int>('id'),
            'type': row.read<String>('type'),
            'name': row.readNullable<String>('name') ?? '',
            'cat_id': row.read<int>('cat_id'),
            'topic_count': row.read<int>('topic_count'),
          },
        )
        .toList();
  }

  /// Get ruqyah instants by subcategory ID
  Future<List<Map<String, dynamic>>> getRuqyahInstantsBySubcategoryId(
    int subcategoryId, {
    required String languageCode,
  }) async {
    final suffix = languageCode == LanguageConstants.bengali ? 'bn' : 'en';
    final instantsTable = 'ruqyah_instants_$suffix';

    final result = await customSelect(
      '''SELECT id, topic_id, topic_name, name, content, uthmani,
         transliteration, translation, reference, audio, cat_id, subcat_id
         FROM $instantsTable WHERE subcat_id = ? AND (name IS NOT NULL AND name != '' OR topic_name IS NOT NULL AND topic_name != '' OR content IS NOT NULL AND content != '') ORDER BY id''',
      variables: [Variable<int>(subcategoryId)],
    ).get();

    return result.map((row) => _mapRuqyahInstantRow(row)).toList();
  }

  Map<String, dynamic> _mapRuqyahInstantRow(QueryRow row) {
    return {
      'id': row.read<int>('id'),
      'topic_id': row.readNullable<int>('topic_id'),
      'topic_name': row.readNullable<String>('topic_name'),
      'name': row.readNullable<String>('name'),
      'content': row.readNullable<String>('content'),
      'uthmani': row.readNullable<String>('uthmani'),
      'transliteration': row.readNullable<String>('transliteration'),
      'translation': row.readNullable<String>('translation'),
      'reference': row.readNullable<String>('reference'),
      'audio': row.readNullable<String>('audio'),
      'cat_id': row.readNullable<int>('cat_id'),
      'subcat_id': row.readNullable<int>('subcat_id'),
    };
  }

  /// Get ruqyah details (topics) by subcategory ID
  Future<List<Map<String, dynamic>>> getRuqyahDetailsBySubcategoryId(
    int subcategoryId, {
    required String languageCode,
  }) async {
    final suffix = languageCode == LanguageConstants.bengali ? 'bn' : 'en';
    final detailsTable = 'ruqyah_details_$suffix';

    final result = await customSelect(
      '''SELECT id, topic_id, topic_name, text, cat_id, subcat_id
         FROM $detailsTable
         WHERE subcat_id = ? AND (topic_name IS NOT NULL AND topic_name != '' OR text IS NOT NULL AND text != '')
         ORDER BY
           CASE
             WHEN topic_name LIKE '%Introduction%' OR topic_name LIKE '%ভূমিকা%' THEN 0
             ELSE 1
           END,
           id''',
      variables: [Variable<int>(subcategoryId)],
    ).get();

    return result
        .map(
          (row) => {
            'id': row.read<int>('id'),
            'topic_id': row.readNullable<int>('topic_id'),
            'topic_name': row.readNullable<String>('topic_name'),
            'text': row.readNullable<String>('text'),
            'cat_id': row.readNullable<int>('cat_id'),
            'subcat_id': row.readNullable<int>('subcat_id'),
          },
        )
        .toList();
  }

  /// Get total dua count
  Future<int> getDuasCount() async {
    final result = await customSelect(
      'SELECT COUNT(*) as count FROM duas',
    ).getSingle();
    return result.read<int>('count');
  }

  /// Get random dua
  Future<Map<String, dynamic>?> getRandomDua({
    required String languageCode,
  }) async {
    final isBengali = languageCode == LanguageConstants.bengali;
    final nameCol = isBengali ? 'name_bn' : 'name_en';
    final transliterationCol = isBengali
        ? 'transliteration_bn'
        : 'transliteration';
    final translationCol = isBengali ? 'translation_bn' : 'translation_en';
    final noteCol = isBengali ? 'note_bn' : 'note_en';
    final referenceCol = isBengali ? 'reference_bn' : 'reference_en';
    final contentCol = isBengali ? 'content_bn' : 'content_en';

    final result = await customSelect(
      '''SELECT id, groups, $nameCol as name,
         $contentCol as content, uthmani, indopak, clean,
         $transliterationCol as transliteration, $translationCol as translation,
         $noteCol as note,
         $referenceCol as reference, audio, cat_id, subcat_id
         FROM duas WHERE $nameCol IS NOT NULL AND $nameCol != '' ORDER BY RANDOM() LIMIT 1''',
    ).getSingleOrNull();

    if (result == null) return null;
    return _mapDuaRow(result);
  }

  /// Get multiple random duas for daily dua carousel
  Future<List<Map<String, dynamic>>> getDailyDuas({
    required String languageCode,
    int limit = 10,
  }) async {
    final isBengali = languageCode == LanguageConstants.bengali;
    final nameCol = isBengali ? 'name_bn' : 'name_en';
    final transliterationCol = isBengali
        ? 'transliteration_bn'
        : 'transliteration';
    final translationCol = isBengali ? 'translation_bn' : 'translation_en';
    final noteCol = isBengali ? 'note_bn' : 'note_en';
    final referenceCol = isBengali ? 'reference_bn' : 'reference_en';
    final contentCol = isBengali ? 'content_bn' : 'content_en';

    final results = await customSelect(
      '''SELECT id, groups, $nameCol as name,
         $contentCol as content, uthmani, indopak, clean,
         $transliterationCol as transliteration, $translationCol as translation,
         $noteCol as note,
         $referenceCol as reference, audio, cat_id, subcat_id
         FROM duas
         WHERE uthmani IS NOT NULL AND uthmani != ''
         AND ($translationCol IS NOT NULL AND $translationCol != '')
         AND ($nameCol IS NOT NULL AND $nameCol != '')
         ORDER BY RANDOM() LIMIT ?''',
      variables: [Variable.withInt(limit)],
    ).get();

    return results.map((row) => _mapDuaRow(row)).toList();
  }

  /// Get random dua with translation length filter
  Future<Map<String, dynamic>?> getRandomDuaWithMaxLength({
    required String languageCode,
    int maxTranslationLength = 150,
  }) async {
    final isBengali = languageCode == LanguageConstants.bengali;
    final nameCol = isBengali ? 'name_bn' : 'name_en';
    final transliterationCol = isBengali
        ? 'transliteration_bn'
        : 'transliteration';
    final translationCol = isBengali ? 'translation_bn' : 'translation_en';
    final noteCol = isBengali ? 'note_bn' : 'note_en';
    final referenceCol = isBengali ? 'reference_bn' : 'reference_en';
    final contentCol = isBengali ? 'content_bn' : 'content_en';

    final result = await customSelect(
      '''SELECT id, groups, $nameCol as name,
         $contentCol as content, uthmani, indopak, clean,
         $transliterationCol as transliteration, $translationCol as translation,
         $noteCol as note,
         $referenceCol as reference, audio, cat_id, subcat_id
         FROM duas
         WHERE $nameCol IS NOT NULL AND $nameCol != ''
         AND $translationCol IS NOT NULL AND $translationCol != ''
         AND uthmani IS NOT NULL AND uthmani != ''
         AND LENGTH($translationCol) <= ?
         ORDER BY RANDOM() LIMIT 1''',
      variables: [Variable.withInt(maxTranslationLength)],
    ).getSingleOrNull();

    if (result == null) return null;
    return _mapDuaRow(result);
  }
}
