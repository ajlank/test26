import 'package:drift/drift.dart';

class SurahDatabaseTable extends Table {
  IntColumn get serial => integer().nullable()();
  TextColumn get name => text().nullable()();
  TextColumn get nameEn => text().nullable()();
  TextColumn get nameBn => text().nullable()();
  TextColumn get meaning => text().nullable()();
  TextColumn get meaningBn => text().nullable()();
  IntColumn get totalAyah => integer().nullable()();
  TextColumn get type => text().nullable()();
}
