import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

part 'translation_database_service.g.dart';

@DataClassName('Verse')
class Verses extends Table {
  IntColumn get id => integer().nullable()();
  IntColumn get suraId => integer().named('sura_id').nullable()();
  IntColumn get ayahId => integer().named('ayah_id').nullable()();
  TextColumn get verseText => text().named('text').nullable()();
}

@DriftDatabase(tables: [Verses])
class TranslationDatabase extends _$TranslationDatabase {
  final String fileName;

  TranslationDatabase(this.fileName) : super(_openConnection(fileName));

  @override
  int get schemaVersion => 1;

  static LazyDatabase _openConnection(String fileName) {
    return LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(path.join(dbFolder.path, '$fileName.db'));
      return NativeDatabase(file);
    });
  }

  Future<String?> getTranslation({
    required int surahId,
    required int ayahId,
  }) async {
    try {
      final result =
          await (select(verses)..where(
                (t) => t.suraId.equals(surahId) & t.ayahId.equals(ayahId),
              ))
              .getSingleOrNull();
      return result?.verseText;
    } catch (e) {
      return null;
    }
  }

  Future<Map<int, String?>> getTranslationsForSurah(int surahId) async {
    try {
      final results =
          await (select(verses)
                ..where((t) => t.suraId.equals(surahId))
                ..orderBy([(t) => OrderingTerm(expression: t.ayahId)]))
              .get();

      return Map.fromEntries(
        results
            .where((r) => r.ayahId != null)
            .map((r) => MapEntry(r.ayahId!, r.verseText)),
      );
    } catch (e) {
      return {};
    }
  }

  Future<Map<String, String?>> getTranslationsForAyahsBatch(
    List<({int surahId, int ayahId})> ayahs,
  ) async {
    if (ayahs.isEmpty) return {};

    try {
      final surahIds = ayahs.map((a) => a.surahId).toSet().toList();
      final Map<String, String?> result = {};

      for (final surahId in surahIds) {
        final ayahIds = ayahs
            .where((a) => a.surahId == surahId)
            .map((a) => a.ayahId)
            .toList();

        final results =
            await (select(verses)..where(
                  (t) => t.suraId.equals(surahId) & t.ayahId.isIn(ayahIds),
                ))
                .get();

        for (final r in results) {
          if (r.suraId != null && r.ayahId != null) {
            result['${r.suraId}_${r.ayahId}'] = r.verseText;
          }
        }
      }

      return result;
    } catch (e) {
      return {};
    }
  }

  static Future<String> getDatabaseFilePath(String fileName) async {
    final dbFolder = await getApplicationDocumentsDirectory();
    return path.join(dbFolder.path, '$fileName.db');
  }

  static Future<bool> translationExists(String fileName) async {
    final filePath = await getDatabaseFilePath(fileName);
    return File(filePath).exists();
  }

  static Future<void> deleteTranslation(String fileName) async {
    final filePath = await getDatabaseFilePath(fileName);
    final file = File(filePath);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
