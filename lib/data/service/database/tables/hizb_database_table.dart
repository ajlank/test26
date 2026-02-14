import 'package:drift/drift.dart';

@DataClassName('HizbDatabaseTableData')
class HizbDatabaseTable extends Table {
  @override
  String get tableName => 'hizb';

  TextColumn get hizbQuarter => text()();
  IntColumn get startSurahId => integer()();
  IntColumn get endSurahId => integer()();
  IntColumn get startAyahId => integer()();
  IntColumn get endAyahId => integer()();
  TextColumn get arabicInitial => text()();
}
