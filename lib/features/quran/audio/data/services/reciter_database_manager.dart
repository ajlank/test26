import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/audio_file_entity.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/verse_timing_entity.dart';

/// Manages reciter-specific databases downloaded from quranmazid.com
/// Each reciter has their own database containing audio URLs and verse timings
class ReciterDatabaseManager {
  static final Map<int, Database> _databaseCache = {};

  /// Base URL for downloading reciter databases
  static const String _baseUrl =
      'https://download.quranmazid.com/audio/reciter-dbs';

  /// Get or open database for a specific reciter
  static Future<Database> getDatabaseForReciter(int reciterId) async {
    if (_databaseCache.containsKey(reciterId)) {
      return _databaseCache[reciterId]!;
    }

    final dbFile = await _getReciterDatabaseFile(reciterId);

    if (!await dbFile.exists()) {
      final success = await downloadReciterDatabase(reciterId);
      if (!success) {
        throw Exception(
          'Failed to download reciter database for reciter $reciterId',
        );
      }
    }

    final db = await openDatabase(dbFile.path, readOnly: true);
    _databaseCache[reciterId] = db;
    return db;
  }

  /// Get the file path for a reciter's database
  static Future<File> _getReciterDatabaseFile(int reciterId) async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(
      p.join(dbFolder.path, 'reciter_dbs', 'reciter_$reciterId.db'),
    );

    // Create directory if it doesn't exist
    if (!await file.parent.exists()) {
      await file.parent.create(recursive: true);
    }

    return file;
  }

  /// Check if a reciter database exists locally
  static Future<bool> doesReciterDatabaseExist(int reciterId) async {
    final dbFile = await _getReciterDatabaseFile(reciterId);
    return await dbFile.exists();
  }

  /// Download a reciter database from the server
  static Future<bool> downloadReciterDatabase(int reciterId) async {
    try {
      final dbFile = await _getReciterDatabaseFile(reciterId);

      // Download the database from the server
      final url = '$_baseUrl/reciter_$reciterId.db';

      // Use the configured Dio instance from service locator
      final dio = locate<Dio>();
      await dio.download(url, dbFile.path);

      // Validate the downloaded database
      try {
        final db = await openDatabase(dbFile.path, readOnly: true);

        // Check if the required tables exist
        final tables = await db.query(
          'sqlite_master',
          where:
              "type = 'table' AND (name = 'audio_files' OR name = 'verse_timings')",
        );

        final hasAudioFilesTable = tables.any(
          (row) => row['name'] == 'audio_files',
        );
        final hasVerseTimingsTable = tables.any(
          (row) => row['name'] == 'verse_timings',
        );

        await db.close();

        if (!hasAudioFilesTable || !hasVerseTimingsTable) {
          await dbFile.delete();
          return false;
        }

        return true;
      } catch (e) {
        await dbFile.delete();
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  /// Get audio file for a specific surah from a reciter database
  static Future<AudioFileEntity?> getAudioFileBySurahId(
    int reciterId,
    int surahId,
  ) async {
    try {
      final db = await getDatabaseForReciter(reciterId);

      final result = await db.query(
        'audio_files',
        where: 'surah_id = ?',
        whereArgs: [surahId],
      );

      if (result.isEmpty) {
        return null;
      }

      final row = result.first;
      final extractedSurahId = row['surah_id'];
      final extractedAudioLink = row['audio_link'];

      if (extractedSurahId == null || extractedAudioLink == null) {
        return null;
      }

      return AudioFileEntity(
        reciterId: reciterId,
        surahId: extractedSurahId as int,
        audioLink: extractedAudioLink as String,
      );
    } catch (e) {
      return null;
    }
  }

  /// Get verse timings for a specific surah from a reciter database
  static Future<List<VerseTimingEntity>> getVerseTimingsBySurahId(
    int reciterId,
    int surahId,
  ) async {
    try {
      final db = await getDatabaseForReciter(reciterId);

      final List<Map<String, dynamic>> result = await db.query(
        'verse_timings',
        where: 'surah_id = ?',
        whereArgs: [surahId],
        orderBy: 'ayah',
      );

      return result
          .map((row) {
            final extractedSurahId = row['surah_id'];
            final extractedAyah = row['ayah'];
            final extractedTime = row['time'];

            if (extractedSurahId == null ||
                extractedAyah == null ||
                extractedTime == null) {
              return null;
            }

            return VerseTimingEntity(
              reciterId: reciterId,
              surahId: extractedSurahId as int,
              ayah: extractedAyah as int,
              time: extractedTime as int,
              words: row['words'] as String?,
            );
          })
          .where((timing) => timing != null)
          .cast<VerseTimingEntity>()
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Close all database connections
  static Future<void> closeAll() async {
    for (final db in _databaseCache.values) {
      await db.close();
    }
    _databaseCache.clear();
  }

  /// Close a specific database connection
  static Future<void> closeDatabase(int reciterId) async {
    if (_databaseCache.containsKey(reciterId)) {
      await _databaseCache[reciterId]!.close();
      _databaseCache.remove(reciterId);
    }
  }
}
