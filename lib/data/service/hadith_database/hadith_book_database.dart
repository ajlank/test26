import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'hadith_book_database.g.dart';

/// Table for Chapters within a book
@DataClassName('ChapterData')
class Chapter extends Table {
  IntColumn get chapterId => integer().named('chapter_id').autoIncrement()();
  TextColumn get title => text().nullable()();
  TextColumn get hadisRange => text().named('hadis_range').nullable()();
}

/// Table for Sections within a chapter
@DataClassName('SectionData')
class Section extends Table {
  IntColumn get chapterId => integer().named('chapter_id')();
  IntColumn get sectionId => integer().named('section_id')();
  TextColumn get title => text().nullable()();
  TextColumn get preface => text().nullable()();
  TextColumn get number => text().nullable()();

  @override
  Set<Column> get primaryKey => {chapterId, sectionId};
}

/// Table for Hadiths
@DataClassName('HadithData')
class Hadith extends Table {
  IntColumn get chapterId => integer().named('chapter_id')();
  IntColumn get sectionId => integer().named('section_id').nullable()();
  IntColumn get hadithId => integer().named('hadith_id').nullable()();
  TextColumn get narrator => text().nullable()();
  TextColumn get content => text().nullable()();
  TextColumn get ar => text().nullable()();
  TextColumn get arDiacless => text().named('ar_diacless').nullable()();
  TextColumn get note => text().nullable()();
  IntColumn get gradeId => integer().named('grade_id').nullable()();
}

@DriftDatabase(tables: [Chapter, Section, Hadith])
class HadithBookDatabase extends _$HadithBookDatabase {
  final String bookName;
  final String languageCode;
  String? _contentColumnName;
  List<String>? _hadithColumnNames;
  List<String>? _sectionColumnNames;

  HadithBookDatabase(this.bookName, {this.languageCode = 'bn'})
    : super(_openConnection(bookName, languageCode));

  HadithBookDatabase.forTesting(
    super.e,
    this.bookName, {
    this.languageCode = 'bn',
  });

  @override
  int get schemaVersion => 1;

  static LazyDatabase _openConnection(String bookName, String languageCode) {
    return LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final hadithBooksFolder = Directory(
        p.join(dbFolder.path, 'hadith-books'),
      );

      // Check for language specific file
      // Common prefixes: bn_, en_, indo_, ur_
      final prefix = languageCode == 'id' ? 'indo' : languageCode;
      final fileName = '${prefix}_$bookName.sqlite';
      final file = File(p.join(hadithBooksFolder.path, fileName));

      if (!await file.exists()) {
        throw const FileSystemException('Hadith book database not found');
      }

      // Use regular NativeDatabase instead of createInBackground to avoid
      // isolate communication issues on emulators
      return NativeDatabase(
        file,
        setup: (database) {
          database.execute('PRAGMA cache_size = -4000');
          database.execute('PRAGMA journal_mode = WAL');
          database.execute('PRAGMA synchronous = NORMAL');
        },
      );
    });
  }

  Future<List<String>> _getColumnNames(String tableName) async {
    try {
      final tableInfo = await customSelect(
        'PRAGMA table_info($tableName)',
      ).get();
      return tableInfo.map((row) => row.read<String>('name')).toList();
    } catch (_) {
      return const [];
    }
  }

  Future<List<String>> _getHadithColumnNames() async {
    _hadithColumnNames ??= await _getColumnNames('hadith');
    return _hadithColumnNames!;
  }

  Future<List<String>> _getSectionColumnNames() async {
    _sectionColumnNames ??= await _getColumnNames('section');
    return _sectionColumnNames!;
  }

  /// Detect which column name to use for hadith content.
  ///
  /// Different hadith databases use different column names for translation/content.
  /// This attempts to pick a compatible column.
  Future<String> _getContentColumn() async {
    if (_contentColumnName != null) return _contentColumnName!;

    try {
      final columnNames = await _getHadithColumnNames();

      const preferred = <String>[
        'content',
        'translation',
        'text',
        'hadith_text',
        'hadith',
        'body',
      ];

      for (final candidate in preferred) {
        if (columnNames.contains(candidate)) {
          _contentColumnName = candidate;
          break;
        }
      }

      _contentColumnName ??= 'content';
    } catch (_) {
      _contentColumnName = 'content';
    }

    return _contentColumnName!;
  }

  Future<(String select, String ref)> _resolveIntColumn({
    required String tableAlias,
    required String aliasName,
    required List<String> candidates,
    String? fallbackLiteral,
  }) async {
    final cols = await _getHadithColumnNames();
    for (final name in candidates) {
      if (cols.contains(name)) {
        final ref = '$tableAlias.$name';
        return ('$ref as $aliasName', ref);
      }
    }
    final lit = fallbackLiteral ?? 'NULL';
    return ('$lit as $aliasName', lit);
  }

  Future<(String select, String? ref)> _resolveTextColumn({
    required String tableAlias,
    required String aliasName,
    required List<String> candidates,
  }) async {
    final cols = await _getHadithColumnNames();
    for (final name in candidates) {
      if (cols.contains(name)) {
        final ref = '$tableAlias.$name';
        return ('$ref as $aliasName', ref);
      }
    }
    return ('NULL as $aliasName', null);
  }

  Future<
    (String arSelect, String? arRef, String diaclessSelect, String? diaclessRef)
  >
  _resolveArabicColumns({required String tableAlias}) async {
    final cols = await _getHadithColumnNames();

    String arSelect = 'NULL as ar';
    String? arRef;
    if (cols.contains('ar')) {
      arRef = '$tableAlias.ar';
      arSelect = arRef;
    } else if (cols.contains('arabic')) {
      arRef = '$tableAlias.arabic';
      arSelect = '$arRef as ar';
    } else if (cols.contains('arabic_text')) {
      arRef = '$tableAlias.arabic_text';
      arSelect = '$arRef as ar';
    }

    String diaclessSelect = 'NULL as ar_diacless';
    String? diaclessRef;
    if (cols.contains('ar_diacless')) {
      diaclessRef = '$tableAlias.ar_diacless';
      diaclessSelect = diaclessRef;
    } else if (cols.contains('ar_diacriticless')) {
      diaclessRef = '$tableAlias.ar_diacriticless';
      diaclessSelect = '$diaclessRef as ar_diacless';
    }

    return (arSelect, arRef, diaclessSelect, diaclessRef);
  }

  /// Get all chapters
  Future<List<Map<String, dynamic>>> getAllChapters() async {
    final result = await customSelect(
      'SELECT chapter_id, title, hadis_range FROM chapter ORDER BY chapter_id',
    ).get();

    return result
        .map(
          (row) => {
            'chapter_id': row.read<int>('chapter_id'),
            'title': row.readNullable<String>('title') ?? '',
            'hadis_range': row.readNullable<String>('hadis_range'),
          },
        )
        .toList();
  }

  /// Get chapter by ID
  Future<Map<String, dynamic>?> getChapterById(int chapterId) async {
    final result = await customSelect(
      'SELECT chapter_id, title, hadis_range FROM chapter WHERE chapter_id = ?',
      variables: [Variable<int>(chapterId)],
    ).getSingleOrNull();

    if (result == null) return null;
    return {
      'chapter_id': result.read<int>('chapter_id'),
      'title': result.readNullable<String>('title') ?? '',
      'hadis_range': result.readNullable<String>('hadis_range'),
    };
  }

  /// Get all sections for a chapter
  Future<List<Map<String, dynamic>>> getSectionsByChapterId(
    int chapterId,
  ) async {
    try {
      final tableInfo = await customSelect("PRAGMA table_info(section)").get();
      final columns = tableInfo.map((r) => r.read<String>('name')).toList();

      final hasPreface = columns.contains('preface');
      final hasNumber = columns.contains('number');

      final prefaceCol = hasPreface ? 'preface' : 'NULL as preface';
      final numberCol = hasNumber ? 'number' : 'NULL as number';

      final result = await customSelect(
        '''SELECT chapter_id, section_id, title, $prefaceCol, $numberCol
           FROM section WHERE chapter_id = ? ORDER BY section_id''',
        variables: [Variable<int>(chapterId)],
      ).get();

      return result
          .map(
            (row) => {
              'chapter_id': row.read<int>('chapter_id'),
              'section_id':
                  row.readNullable<int>('section_id') ??
                  0, // Handle possible nulls
              'title': row.readNullable<String>('title') ?? '',
              'preface': row.readNullable<String>('preface'),
              'number': row.readNullable<String>('number'),
            },
          )
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Check if chapter has sections
  Future<bool> chapterHasSections(int chapterId) async {
    try {
      final result = await customSelect(
        'SELECT COUNT(*) as count FROM section WHERE chapter_id = ?',
        variables: [Variable<int>(chapterId)],
      ).getSingle();
      final count = result.read<int>('count');
      return count > 0;
    } catch (e) {
      return false;
    }
  }

  /// Get all hadiths for a chapter
  Future<List<Map<String, dynamic>>> getHadithsByChapterId(
    int chapterId,
  ) async {
    final contentCol = await _getContentColumn();
    final (hadithIdSelect, hadithIdRef) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'hadith_id',
      candidates: const ['hadith_id', 'hadis_id', 'id', 'hadith_no'],
    );
    final (sectionIdSelect, _) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'section_id',
      candidates: const ['section_id', 'section'],
      fallbackLiteral: '0',
    );
    final (narratorSelect, _) = await _resolveTextColumn(
      tableAlias: 'h',
      aliasName: 'narrator',
      candidates: const ['narrator', 'rawi'],
    );
    final (noteSelect, _) = await _resolveTextColumn(
      tableAlias: 'h',
      aliasName: 'note',
      candidates: const ['note', 'comment', 'remarks'],
    );
    final (gradeIdSelect, _) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'grade_id',
      candidates: const ['grade_id', 'grade'],
    );
    final (arSelect, _, diaclessSelect, _) = await _resolveArabicColumns(
      tableAlias: 'h',
    );

    final result = await customSelect(
      '''SELECT h.chapter_id as chapter_id, $sectionIdSelect, $hadithIdSelect, $narratorSelect,
         h.$contentCol as content, $arSelect, $diaclessSelect, $noteSelect, $gradeIdSelect
         FROM hadith h
         WHERE h.chapter_id = ?
         ORDER BY $hadithIdRef''',
      variables: [Variable<int>(chapterId)],
    ).get();

    return result.map((row) => _mapHadithRow(row)).toList();
  }

  /// Get all hadiths for a specific section within a chapter
  Future<List<Map<String, dynamic>>> getHadithsByChapterAndSectionId(
    int chapterId,
    int sectionId,
  ) async {
    final contentCol = await _getContentColumn();
    final cols = await _getHadithColumnNames();
    if (!cols.contains('section_id') && !cols.contains('section')) {
      return [];
    }

    final (hadithIdSelect, hadithIdRef) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'hadith_id',
      candidates: const ['hadith_id', 'hadis_id', 'id', 'hadith_no'],
    );
    final (sectionIdSelect, sectionIdRef) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'section_id',
      candidates: const ['section_id', 'section'],
      fallbackLiteral: '0',
    );
    final (narratorSelect, _) = await _resolveTextColumn(
      tableAlias: 'h',
      aliasName: 'narrator',
      candidates: const ['narrator', 'rawi'],
    );
    final (noteSelect, _) = await _resolveTextColumn(
      tableAlias: 'h',
      aliasName: 'note',
      candidates: const ['note', 'comment', 'remarks'],
    );
    final (gradeIdSelect, _) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'grade_id',
      candidates: const ['grade_id', 'grade'],
    );
    final (arSelect, _, diaclessSelect, _) = await _resolveArabicColumns(
      tableAlias: 'h',
    );

    final result = await customSelect(
      '''SELECT h.chapter_id as chapter_id, $sectionIdSelect, $hadithIdSelect, $narratorSelect,
         h.$contentCol as content, $arSelect, $diaclessSelect, $noteSelect, $gradeIdSelect
         FROM hadith h
         WHERE h.chapter_id = ? AND $sectionIdRef = ?
         ORDER BY $hadithIdRef''',
      variables: [Variable<int>(chapterId), Variable<int>(sectionId)],
    ).get();

    return result.map((row) => _mapHadithRow(row)).toList();
  }

  /// Get a specific hadith by its number
  Future<Map<String, dynamic>?> getHadithByNumber(int hadithNumber) async {
    final contentCol = await _getContentColumn();
    final (hadithIdSelect, hadithIdRef) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'hadith_id',
      candidates: const ['hadith_id', 'hadis_id', 'id', 'hadith_no'],
    );
    final (sectionIdSelect, _) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'section_id',
      candidates: const ['section_id', 'section'],
      fallbackLiteral: '0',
    );
    final (narratorSelect, _) = await _resolveTextColumn(
      tableAlias: 'h',
      aliasName: 'narrator',
      candidates: const ['narrator', 'rawi'],
    );
    final (noteSelect, _) = await _resolveTextColumn(
      tableAlias: 'h',
      aliasName: 'note',
      candidates: const ['note', 'comment', 'remarks'],
    );
    final (gradeIdSelect, _) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'grade_id',
      candidates: const ['grade_id', 'grade'],
    );
    final (arSelect, _, diaclessSelect, _) = await _resolveArabicColumns(
      tableAlias: 'h',
    );

    final result = await customSelect(
      '''SELECT h.chapter_id as chapter_id, $sectionIdSelect, $hadithIdSelect, $narratorSelect,
         h.$contentCol as content, $arSelect, $diaclessSelect, $noteSelect, $gradeIdSelect
         FROM hadith h
         WHERE $hadithIdRef = ?''',
      variables: [Variable<int>(hadithNumber)],
    ).getSingleOrNull();

    if (result == null) return null;
    return _mapHadithRow(result);
  }

  /// Search hadiths by content
  Future<List<Map<String, dynamic>>> searchHadiths(String query) async {
    final contentCol = await _getContentColumn();
    final (hadithIdSelect, hadithIdRef) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'hadith_id',
      candidates: const ['hadith_id', 'hadis_id', 'id', 'hadith_no'],
    );
    final (sectionIdSelect, _) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'section_id',
      candidates: const ['section_id', 'section'],
      fallbackLiteral: '0',
    );
    final (narratorSelect, narratorRef) = await _resolveTextColumn(
      tableAlias: 'h',
      aliasName: 'narrator',
      candidates: const ['narrator', 'rawi'],
    );
    final (noteSelect, _) = await _resolveTextColumn(
      tableAlias: 'h',
      aliasName: 'note',
      candidates: const ['note', 'comment', 'remarks'],
    );
    final (gradeIdSelect, _) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'grade_id',
      candidates: const ['grade_id', 'grade'],
    );
    final (arSelect, arRef, diaclessSelect, _) = await _resolveArabicColumns(
      tableAlias: 'h',
    );

    final searchTerm = '%$query%';
    final where = <String>['h.$contentCol LIKE ?'];
    final vars = <Variable<String>>[Variable<String>(searchTerm)];

    if (arRef != null) {
      where.add('$arRef LIKE ?');
      vars.add(Variable<String>(searchTerm));
    }
    if (narratorRef != null) {
      where.add('$narratorRef LIKE ?');
      vars.add(Variable<String>(searchTerm));
    }

    final result = await customSelect(
      '''SELECT h.chapter_id as chapter_id, $sectionIdSelect, $hadithIdSelect, $narratorSelect,
         h.$contentCol as content, $arSelect, $diaclessSelect, $noteSelect, $gradeIdSelect
         FROM hadith h
         WHERE ${where.join(' OR ')}
         ORDER BY $hadithIdRef LIMIT 100''',
      variables: vars,
    ).get();

    return result.map((row) => _mapHadithRow(row)).toList();
  }

  /// Search hadiths by content with different search types
  /// [searchType] can be:
  /// - 'normal': All words must be present (AND logic)
  /// - 'full': Exact phrase match
  /// - 'partial': Any word can be present (OR logic)
  /// - 'number': Search by hadith number
  Future<List<Map<String, dynamic>>> searchHadithsByType(
    String query,
    String searchType, {
    int limit = 200,
  }) async {
    final contentCol = await _getContentColumn();
    final (hadithIdSelect, hadithIdRef) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'hadith_id',
      candidates: const ['hadith_id', 'hadis_id', 'id', 'hadith_no'],
    );
    final (sectionIdSelect, _) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'section_id',
      candidates: const ['section_id', 'section'],
      fallbackLiteral: '0',
    );
    final (narratorSelect, narratorRef) = await _resolveTextColumn(
      tableAlias: 'h',
      aliasName: 'narrator',
      candidates: const ['narrator', 'rawi'],
    );
    final (noteSelect, _) = await _resolveTextColumn(
      tableAlias: 'h',
      aliasName: 'note',
      candidates: const ['note', 'comment', 'remarks'],
    );
    final (gradeIdSelect, _) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'grade_id',
      candidates: const ['grade_id', 'grade'],
    );
    final (arSelect, arRef, diaclessSelect, _) = await _resolveArabicColumns(
      tableAlias: 'h',
    );

    // Handle number search type
    if (searchType == 'number') {
      final hadithNumber = int.tryParse(query.trim());
      if (hadithNumber == null) {
        return [];
      }
      final result = await customSelect(
        '''SELECT h.chapter_id as chapter_id, $sectionIdSelect, $hadithIdSelect, $narratorSelect,
           h.$contentCol as content, $arSelect, $diaclessSelect, $noteSelect, $gradeIdSelect
           FROM hadith h
           WHERE $hadithIdRef = ?
           ORDER BY $hadithIdRef LIMIT ?''',
        variables: [Variable<int>(hadithNumber), Variable<int>(limit)],
      ).get();
      return result.map((row) => _mapHadithRow(row)).toList();
    }

    // Build WHERE clause based on search type
    final String whereClause;
    final List<Variable<String>> variables;

    switch (searchType) {
      case 'full':
        // Exact phrase match
        final searchTerm = '%$query%';
        final clauses = <String>['h.$contentCol LIKE ?'];
        variables = <Variable<String>>[Variable<String>(searchTerm)];
        if (arRef != null) {
          clauses.add('$arRef LIKE ?');
          variables.add(Variable<String>(searchTerm));
        }
        if (narratorRef != null) {
          clauses.add('$narratorRef LIKE ?');
          variables.add(Variable<String>(searchTerm));
        }
        whereClause = '(${clauses.join(' OR ')})';
        break;

      case 'partial':
        // Any word can be present (OR logic)
        final words = query.trim().split(RegExp(r'\s+'));
        if (words.isEmpty || (words.length == 1 && words[0].isEmpty)) {
          return [];
        }
        final conditions = <String>[];
        variables = <Variable<String>>[];
        for (final word in words) {
          if (word.isNotEmpty) {
            final searchTerm = '%$word%';
            variables.add(Variable<String>(searchTerm));
            final localClauses = <String>['h.$contentCol LIKE ?'];
            if (arRef != null) {
              localClauses.add('$arRef LIKE ?');
              variables.add(Variable<String>(searchTerm));
            }
            if (narratorRef != null) {
              localClauses.add('$narratorRef LIKE ?');
              variables.add(Variable<String>(searchTerm));
            }
            conditions.add('(${localClauses.join(' OR ')})');
          }
        }
        whereClause = conditions.join(' OR ');
        break;

      case 'normal':
      default:
        // All words must be present (AND logic)
        final words = query.trim().split(RegExp(r'\s+'));
        if (words.isEmpty || (words.length == 1 && words[0].isEmpty)) {
          return [];
        }
        final conditions = <String>[];
        variables = <Variable<String>>[];
        for (final word in words) {
          if (word.isNotEmpty) {
            final searchTerm = '%$word%';
            variables.add(Variable<String>(searchTerm));
            final localClauses = <String>['h.$contentCol LIKE ?'];
            if (arRef != null) {
              localClauses.add('$arRef LIKE ?');
              variables.add(Variable<String>(searchTerm));
            }
            if (narratorRef != null) {
              localClauses.add('$narratorRef LIKE ?');
              variables.add(Variable<String>(searchTerm));
            }
            conditions.add('(${localClauses.join(' OR ')})');
          }
        }
        whereClause = conditions.join(' AND ');
        break;
    }

    final result = await customSelect(
      '''SELECT h.chapter_id as chapter_id, $sectionIdSelect, $hadithIdSelect, $narratorSelect,
         h.$contentCol as content, $arSelect, $diaclessSelect, $noteSelect, $gradeIdSelect
         FROM hadith h
         WHERE $whereClause
         ORDER BY $hadithIdRef LIMIT ?''',
      variables: [...variables, Variable<int>(limit)],
    ).get();

    return result.map((row) => _mapHadithRow(row)).toList();
  }

  /// Get total hadith count
  Future<int> getHadithCount() async {
    final result = await customSelect(
      'SELECT COUNT(*) as count FROM hadith',
    ).getSingle();
    return result.read<int>('count');
  }

  /// Get chapter count
  Future<int> getChapterCount() async {
    final result = await customSelect(
      'SELECT COUNT(*) as count FROM chapter',
    ).getSingle();
    return result.read<int>('count');
  }

  /// Get all hadiths for a chapter with their section data joined
  /// Returns a list of maps containing both hadith and section information
  Future<List<Map<String, dynamic>>> getHadithsWithSectionsByChapterId(
    int chapterId,
  ) async {
    final contentCol = await _getContentColumn();

    final sectionColumns = await _getSectionColumnNames();
    final hasPreface = sectionColumns.contains('preface');
    final hasNumber = sectionColumns.contains('number');

    final prefaceCol = hasPreface ? 's.preface' : 'NULL';
    final numberCol = hasNumber ? 's.number' : 'NULL';

    final (hadithIdSelect, hadithIdRef) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'hadith_id',
      candidates: const ['hadith_id', 'hadis_id', 'id', 'hadith_no'],
    );
    final (sectionIdSelect, sectionIdRef) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'section_id',
      candidates: const ['section_id', 'section'],
      fallbackLiteral: '0',
    );
    final (narratorSelect, _) = await _resolveTextColumn(
      tableAlias: 'h',
      aliasName: 'narrator',
      candidates: const ['narrator', 'rawi'],
    );
    final (noteSelect, _) = await _resolveTextColumn(
      tableAlias: 'h',
      aliasName: 'note',
      candidates: const ['note', 'comment', 'remarks'],
    );
    final (gradeIdSelect, _) = await _resolveIntColumn(
      tableAlias: 'h',
      aliasName: 'grade_id',
      candidates: const ['grade_id', 'grade'],
    );
    final (arSelect, _, diaclessSelect, _) = await _resolveArabicColumns(
      tableAlias: 'h',
    );

    try {
      final result = await customSelect(
        '''SELECT h.chapter_id as chapter_id, $sectionIdSelect, $hadithIdSelect, $narratorSelect,
           h.$contentCol as content, $arSelect, $diaclessSelect, $noteSelect, $gradeIdSelect,
           s.title as section_title, $prefaceCol as section_preface, $numberCol as section_number
           FROM hadith h
           LEFT JOIN section s ON h.chapter_id = s.chapter_id AND $sectionIdRef = s.section_id
           WHERE h.chapter_id = ?
           ORDER BY $sectionIdRef, $hadithIdRef''',
        variables: [Variable<int>(chapterId)],
      ).get();

      return result.map((row) => _mapHadithWithSectionRow(row)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Map<String, dynamic> _mapHadithWithSectionRow(QueryRow row) {
    return {
      'chapter_id': row.read<int>('chapter_id'),
      'section_id': row.readNullable<int>('section_id') ?? 0,
      'hadith_id': row.readNullable<int>('hadith_id'),
      'narrator': row.readNullable<String>('narrator'),
      'content': row.readNullable<String>('content'),
      'ar': row.readNullable<String>('ar'),
      'ar_diacless': row.readNullable<String>('ar_diacless'),
      'note': row.readNullable<String>('note'),
      'grade_id': row.readNullable<int>('grade_id'),
      'section_title': row.readNullable<String>('section_title'),
      'section_preface': row.readNullable<String>('section_preface'),
      'section_number': row.readNullable<String>('section_number'),
    };
  }

  Map<String, dynamic> _mapHadithRow(QueryRow row) {
    return {
      'chapter_id': row.read<int>('chapter_id'),
      'section_id': row.readNullable<int>('section_id') ?? 0,
      'hadith_id': row.readNullable<int>('hadith_id'),
      'narrator': row.readNullable<String>('narrator'),
      'content': row.readNullable<String>('content'),
      'ar': row.readNullable<String>('ar'),
      'ar_diacless': row.readNullable<String>('ar_diacless'),
      'note': row.readNullable<String>('note'),
      'grade_id': row.readNullable<int>('grade_id'),
    };
  }
}
