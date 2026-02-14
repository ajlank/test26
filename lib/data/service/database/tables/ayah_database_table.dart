import 'package:drift/drift.dart';

@DataClassName('AyahDatabaseTableData')
class AyahDatabaseTable extends Table {
  @override
  String get tableName => 'ayah_database_table';

  IntColumn get id => integer()();
  IntColumn get surahId => integer()();
  IntColumn get ayahId => integer()();
  IntColumn get juz => integer()();
  TextColumn get hijb => text()();
  IntColumn get page => integer()();
  TextColumn get clean => text()();
  TextColumn get trEn => text()();
  TextColumn get trBn => text()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {surahId, ayahId},
  ];
}
