import 'dart:io';
import 'package:archive/archive.dart';
import 'package:dio/dio.dart';
import 'package:one_ummah/core/constants/language_constants.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class HadithDownloadService {
  // Use the configured Dio instance from service locator.
  Dio get _dio => locate<Dio>();

  static const Map<String, String> bookDownloadBaseUrl = {
    LanguageConstants.bengali:
        'https://download.quranmazid.com/one-ummah/hadith-dbs/bangla/',
    LanguageConstants.english: 'https://download.quranmazid.com/hadith_dbs/en/',
    'id': 'https://download.quranmazid.com/hadith_dbs/indo/',
    'ur': 'https://download.quranmazid.com/hadith_dbs/ur/',
  };

  static const Map<String, String> languageFilePrefix = {
    LanguageConstants.bengali: 'bn',
    LanguageConstants.english: 'en',
    'id': 'indo',
    'ur': 'ur',
  };

  Future<String> getDownloadUrl(String bookName, String languageCode) async {
    final baseUrl =
        bookDownloadBaseUrl[languageCode] ??
        bookDownloadBaseUrl[LanguageConstants.english]!;
    final prefix =
        languageFilePrefix[languageCode] ?? LanguageConstants.english;
    return '$baseUrl${prefix}_$bookName.zip';
  }

  Future<void> downloadAndExtractBook({
    required String bookName,
    required String languageCode,
    required void Function(double progress) onProgress,
    CancelToken? cancelToken,
  }) async {
    final downloadUrl = await getDownloadUrl(bookName, languageCode);
    final docDir = await getApplicationDocumentsDirectory();
    final hadithBooksFolder = Directory(p.join(docDir.path, 'hadith-books'));

    if (!await hadithBooksFolder.exists()) {
      await hadithBooksFolder.create(recursive: true);
    }

    final prefix =
        languageFilePrefix[languageCode] ?? LanguageConstants.english;
    final zipFileName = '${prefix}_$bookName.zip';
    final zipPath = p.join(hadithBooksFolder.path, zipFileName);

    try {
      // 1. Download ZIP
      await _dio.download(
        downloadUrl,
        zipPath,
        cancelToken: cancelToken,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            onProgress(received / total * 0.8); // 80% for download
          }
        },
      );

      // 2. Extract ZIP
      onProgress(0.85);
      final bytes = await File(zipPath).readAsBytes();
      final archive = ZipDecoder().decodeBytes(bytes);

      for (final file in archive) {
        if (file.isFile) {
          final fileName = file.name;

          // Skip MacOS metadata and hidden files
          if (fileName.contains('__MACOSX') ||
              p.basename(fileName).startsWith('.')) {
            continue;
          }

          final data = file.content as List<int>;
          // The extracted file should be named appropriately, e.g., en_bukhari.sqlite
          // In IRD databases, sometimes the file inside zip has a fixed name or the name we want.
          // Based on al-hadith-flutter, they just extract it to the dbDir.
          // Let's ensure it has the .sqlite extension if it doesn't.

          String outFileName = fileName;
          final expectedName = '${prefix}_$bookName.sqlite';

          // If it's a database file, ensure it follows our naming convention
          if (outFileName.endsWith('.sqlite') || outFileName.endsWith('.db')) {
            outFileName = expectedName;
          } else if (!outFileName.contains('.')) {
            // Some databases come without extension
            outFileName = expectedName;
          }

          final outFile = File(p.join(hadithBooksFolder.path, outFileName));
          await outFile.writeAsBytes(data);
        }
      }

      // 3. Cleanup
      if (await File(zipPath).exists()) {
        await File(zipPath).delete();
      }
      onProgress(1.0);
    } catch (e) {
      // Cleanup on failure
      if (await File(zipPath).exists()) {
        await File(zipPath).delete();
      }
      rethrow;
    }
  }

  Future<bool> isBookDownloaded(String bookName, String languageCode) async {
    final docDir = await getApplicationDocumentsDirectory();
    final prefix =
        languageFilePrefix[languageCode] ?? LanguageConstants.english;
    final fileName = '${prefix}_$bookName.sqlite';
    final file = File(p.join(docDir.path, 'hadith-books', fileName));

    if (!await file.exists()) return false;

    // Validate the file is a valid SQLite database by checking the header
    // SQLite files start with "SQLite format 3\000" (16 bytes)
    try {
      final raf = await file.open(mode: FileMode.read);
      try {
        final header = await raf.read(16);
        if (header.length < 16) return false;

        // Check for SQLite magic header
        const sqliteHeader = [
          0x53, 0x51, 0x4c, 0x69, 0x74, 0x65, 0x20, 0x66, // "SQLite f"
          0x6f, 0x72, 0x6d, 0x61, 0x74, 0x20, 0x33, 0x00, // "ormat 3\0"
        ];

        for (int i = 0; i < 16; i++) {
          if (header[i] != sqliteHeader[i]) {
            // File exists but is not a valid SQLite database - delete it
            await raf.close();
            await file.delete();
            return false;
          }
        }
        return true;
      } finally {
        await raf.close();
      }
    } catch (e) {
      // If we can't read the file, consider it not downloaded
      return false;
    }
  }
}
