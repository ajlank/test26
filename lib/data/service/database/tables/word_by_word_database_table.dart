import 'package:drift/drift.dart';

@DataClassName('WordByWordDatabaseTableData')
class WordByWordDatabaseTable extends Table {
  @override
  String get tableName => 'word_by_word_database_table';

  IntColumn get surah => integer().nullable()();
  IntColumn get ayah => integer().nullable()();
  IntColumn get word => integer().nullable()();
  IntColumn get page => integer().nullable()();
  TextColumn get hijb => text().nullable()();
  IntColumn get juz => integer().nullable()();
  TextColumn get en => text().nullable()();
  TextColumn get bn => text().nullable()();
  TextColumn get indopakAnnotation =>
      text().nullable().named('indopak_annotation')();
  TextColumn get uthmaniAnnotation =>
      text().nullable().named('uthmani_annotation')();

  @override
  List<Set<Column>> get uniqueKeys => [
    {surah, ayah, word},
  ];
}
