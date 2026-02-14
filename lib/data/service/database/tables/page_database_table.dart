import 'package:drift/drift.dart';

@DataClassName('PageDatabaseTableData')
class PageDatabaseTable extends Table {
  @override
  String get tableName => 'page';

  IntColumn get id => integer()();
  IntColumn get startSurahNo => integer()();
  IntColumn get endSurahNo => integer()();
  IntColumn get startAyatNo => integer()();
  IntColumn get endAyatNo => integer()();
  TextColumn get arabicInitial => text()();

  @override
  Set<Column> get primaryKey => {id};
}
