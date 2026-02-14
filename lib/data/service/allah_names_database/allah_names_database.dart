import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'allah_names_database.g.dart';

const String _dbFileName = 'allah_names.sqlite';

@DataClassName('AllahNameData')
class AllahNames extends Table {
  IntColumn get id => integer()();
  TextColumn get arabic => text()();
  TextColumn get transliteration => text()();
  TextColumn get meaningEn => text().named('meaning_en')();
  TextColumn get meaningBn => text().named('meaning_bn').nullable()();
  TextColumn get explanationEn => text().named('explanation_en')();
  TextColumn get explanationBn => text().named('explanation_bn').nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [AllahNames])
class AllahNamesDatabase extends _$AllahNamesDatabase {
  AllahNamesDatabase() : super(_openConnection());

  AllahNamesDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  static LazyDatabase _openConnection() {
    return LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(p.join(dbFolder.path, _dbFileName));

      if (!await file.exists()) {
        throw StateError(
          'Allah names database not found. Please complete the onboarding process first.',
        );
      }

      // Use regular NativeDatabase instead of createInBackground to avoid
      // isolate communication issues on emulators
      return NativeDatabase(
        file,
        setup: (database) {
          database.execute('PRAGMA cache_size = -2000');
          database.execute('PRAGMA journal_mode = WAL');
          database.execute('PRAGMA synchronous = NORMAL');
        },
      );
    });
  }

  /// Get all 99 names with bilingual support
  Future<List<Map<String, dynamic>>> getAllNames({
    required String languageCode,
  }) async {
    final meaningCol = languageCode == 'bn' ? 'meaning_bn' : 'meaning_en';
    final explanationCol = languageCode == 'bn'
        ? 'explanation_bn'
        : 'explanation_en';

    final result = await customSelect('''SELECT id, arabic, transliteration,
         COALESCE($meaningCol, meaning_en) as meaning,
         COALESCE($explanationCol, explanation_en) as explanation
         FROM allah_names ORDER BY id''').get();

    return result
        .map(
          (row) => {
            'id': row.read<int>('id'),
            'arabic': row.read<String>('arabic'),
            'transliteration': row.read<String>('transliteration'),
            'meaning': row.read<String>('meaning'),
            'explanation': row.read<String>('explanation'),
          },
        )
        .toList();
  }

  /// Get a single name by ID
  Future<Map<String, dynamic>?> getNameById(
    int id, {
    required String languageCode,
  }) async {
    final meaningCol = languageCode == 'bn' ? 'meaning_bn' : 'meaning_en';
    final explanationCol = languageCode == 'bn'
        ? 'explanation_bn'
        : 'explanation_en';

    final result = await customSelect(
      '''SELECT id, arabic, transliteration,
         COALESCE($meaningCol, meaning_en) as meaning,
         COALESCE($explanationCol, explanation_en) as explanation
         FROM allah_names WHERE id = ?''',
      variables: [Variable<int>(id)],
    ).getSingleOrNull();

    if (result == null) return null;
    return {
      'id': result.read<int>('id'),
      'arabic': result.read<String>('arabic'),
      'transliteration': result.read<String>('transliteration'),
      'meaning': result.read<String>('meaning'),
      'explanation': result.read<String>('explanation'),
    };
  }

  /// Get total count of names
  Future<int> getNamesCount() async {
    final result = await customSelect(
      'SELECT COUNT(*) as count FROM allah_names',
    ).getSingle();
    return result.read<int>('count');
  }
}
