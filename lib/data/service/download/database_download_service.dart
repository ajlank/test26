import 'dart:async';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:dio/dio.dart';
import 'package:one_ummah/core/constants/download_constants.dart';
import 'package:one_ummah/data/service/download/file_downloader.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Represents a database download task
class DatabaseDownloadTask {
  final String url;
  final String zipFileName;
  final String dbFileName;
  final String? subDirectory;
  final String displayName;
  final bool isZipped;

  const DatabaseDownloadTask({
    required this.url,
    required this.zipFileName,
    required this.dbFileName,
    this.subDirectory,
    required this.displayName,
    this.isZipped = true,
  });
}

/// Language-based download configuration
class LanguageBasedDownloads {
  /// Map of language code to default tafseer file name
  static const Map<String, String> languageToTafseer = {
    'bn': 'bn_fmazid', // Tafsir Fathul Mazid for Bengali
    'en': 'en_kathir', // Ibn Kathir for English
  };

  /// Map of language code to default translation file name
  static const Map<String, String> languageToTranslation = {
    'bn': 'bn_bayaan', // Bayaan Foundation for Bengali
    'en': 'en_sahih', // Sahih International for English
  };

  /// Get tafseer download URL for a file name
  static String getTafseerUrl(String fileName) {
    return 'https://download.quranmazid.com/qurandbs/tafsir/$fileName.db';
  }

  /// Get translation download URL for a file name
  static String getTranslationUrl(String fileName) {
    return 'https://download.quranmazid.com/qurandbs/translation/$fileName.db';
  }

  /// Get default tafseer for a language
  static String getDefaultTafseer(String languageCode) {
    return languageToTafseer[languageCode] ?? 'en_kathir';
  }

  /// Get default translation for a language
  static String getDefaultTranslation(String languageCode) {
    return languageToTranslation[languageCode] ?? 'en_sahih';
  }
}

/// Progress information for database download
class DatabaseDownloadProgress {
  final double overallProgress;
  final String currentTask;
  final String message;
  final bool isComplete;
  final bool hasError;
  final String? errorMessage;

  const DatabaseDownloadProgress({
    required this.overallProgress,
    required this.currentTask,
    required this.message,
    this.isComplete = false,
    this.hasError = false,
    this.errorMessage,
  });

  factory DatabaseDownloadProgress.initial() {
    return const DatabaseDownloadProgress(
      overallProgress: 0.0,
      currentTask: '',
      message: 'Initializing...',
    );
  }

  factory DatabaseDownloadProgress.complete() {
    return const DatabaseDownloadProgress(
      overallProgress: 1.0,
      currentTask: '',
      message: 'Downloads complete!',
      isComplete: true,
    );
  }

  factory DatabaseDownloadProgress.error(String message) {
    return DatabaseDownloadProgress(
      overallProgress: 0.0,
      currentTask: '',
      message: message,
      hasError: true,
      errorMessage: message,
    );
  }
}

/// Service for downloading and extracting database files
class DatabaseDownloadService {
  DatabaseDownloadService({Dio? dio})
    : _fileDownloader = FileDownloader(dio: dio);

  final FileDownloader _fileDownloader;
  CancelToken? _cancelToken;

  /// Stream controller for progress updates
  final StreamController<DatabaseDownloadProgress> _progressController =
      StreamController<DatabaseDownloadProgress>.broadcast();

  /// Stream of progress updates
  Stream<DatabaseDownloadProgress> get progressStream =>
      _progressController.stream;

  List<DatabaseDownloadTask> _buildTasks(String languageCode) {
    // Determine which databases to download
    final List<DatabaseDownloadTask> tasks = [..._mainDatabases];

    // Add hadith books based on selected language
    if (languageCode == 'bn') {
      tasks.addAll(_banglaHadithBooks);
    } else if (languageCode == 'en') {
      tasks.addAll(_englishHadithBooks);
    }

    // Add language-based tafseer download task
    final String tafseerFileName = LanguageBasedDownloads.getDefaultTafseer(
      languageCode,
    );
    tasks.add(
      DatabaseDownloadTask(
        url: LanguageBasedDownloads.getTafseerUrl(tafseerFileName),
        zipFileName:
            '$tafseerFileName.db', // Not actually a zip, but used for consistency
        dbFileName: '$tafseerFileName.db',
        subDirectory: 'tafsir',
        displayName: languageCode == 'bn'
            ? 'Tafsir Fathul Mazid'
            : 'Tafsir Ibn Kathir',
        isZipped: false, // Direct .db download
      ),
    );

    // Add language-based translation download task
    final String translationFileName =
        LanguageBasedDownloads.getDefaultTranslation(languageCode);
    tasks.add(
      DatabaseDownloadTask(
        url: LanguageBasedDownloads.getTranslationUrl(translationFileName),
        zipFileName: '$translationFileName.db', // Not actually a zip
        dbFileName: '$translationFileName.db',
        subDirectory: 'translations',
        displayName: languageCode == 'bn'
            ? 'Bayaan Foundation Translation'
            : 'Sahih International',
        isZipped: false, // Direct .db download
      ),
    );

    return tasks;
  }

  /// Returns display names of tasks whose final DB file is missing.
  /// Useful to validate downloads before proceeding to DB initialization.
  Future<List<String>> getMissingDatabaseNames({
    required String languageCode,
  }) async {
    final tasks = _buildTasks(languageCode);
    final List<String> missing = [];
    for (final task in tasks) {
      if (!await _databaseExists(task)) {
        missing.add(task.displayName);
      }
    }
    return missing;
  }

  /// Main databases are required for the app to start.
  Future<List<String>> getMissingRequiredDatabaseNames() async {
    final List<String> missing = [];
    for (final task in _mainDatabases) {
      if (!await _databaseExists(task)) {
        missing.add(task.displayName);
      }
    }
    return missing;
  }

  /// Main databases to download (always required)
  static const List<DatabaseDownloadTask> _mainDatabases = [
    DatabaseDownloadTask(
      url: DownloadConstants.quranDbUrl,
      zipFileName: 'quran.zip',
      dbFileName: DownloadConstants.quranDbFileName,
      displayName: 'Quran',
    ),
    DatabaseDownloadTask(
      url: DownloadConstants.duaDbUrl,
      zipFileName: 'dua.zip',
      dbFileName: DownloadConstants.duaDbFileName,
      displayName: 'Dua & Ruqyah',
    ),
    DatabaseDownloadTask(
      url: DownloadConstants.hadithDbUrl,
      zipFileName: 'hadith.zip',
      dbFileName: DownloadConstants.hadithDbFileName,
      displayName: 'Hadith',
    ),
    DatabaseDownloadTask(
      url: DownloadConstants.allahNamesDbUrl,
      zipFileName: 'allah_names.zip',
      dbFileName: DownloadConstants.allahNamesDbFileName,
      displayName: 'Names of Allah',
    ),
  ];

  /// Bangla hadith book databases (only if Bangla language selected)
  static const List<DatabaseDownloadTask> _banglaHadithBooks = [
    DatabaseDownloadTask(
      url: DownloadConstants.bnBukhariUrl,
      zipFileName: 'bn_bukhari.zip',
      dbFileName: 'bn_bukhari.sqlite',
      subDirectory: 'hadith-books',
      displayName: 'Sahih Bukhari',
    ),
    DatabaseDownloadTask(
      url: DownloadConstants.bnMuslimUrl,
      zipFileName: 'bn_muslim.zip',
      dbFileName: 'bn_muslim.sqlite',
      subDirectory: 'hadith-books',
      displayName: 'Sahih Muslim',
    ),
    DatabaseDownloadTask(
      url: DownloadConstants.bnNasaiUrl,
      zipFileName: 'bn_nasai.zip',
      dbFileName: 'bn_nasai.sqlite',
      subDirectory: 'hadith-books',
      displayName: 'Sunan Nasai',
    ),
    DatabaseDownloadTask(
      url: DownloadConstants.bnAbuDawudUrl,
      zipFileName: 'bn_abu-dawud.zip',
      dbFileName: 'bn_abu-dawud.sqlite',
      subDirectory: 'hadith-books',
      displayName: 'Sunan Abu Dawud',
    ),
    DatabaseDownloadTask(
      url: DownloadConstants.bnTirmidhiUrl,
      zipFileName: 'bn_tirmidhi.zip',
      dbFileName: 'bn_tirmidhi.sqlite',
      subDirectory: 'hadith-books',
      displayName: 'Jami at-Tirmidhi',
    ),
    DatabaseDownloadTask(
      url: DownloadConstants.bnIbnMajahUrl,
      zipFileName: 'bn_ibn-majah.zip',
      dbFileName: 'bn_ibn-majah.sqlite',
      subDirectory: 'hadith-books',
      displayName: 'Sunan Ibn Majah',
    ),
  ];

  /// English hadith book databases (only if English language selected)
  static const List<DatabaseDownloadTask> _englishHadithBooks = [
    DatabaseDownloadTask(
      url: DownloadConstants.enBukhariUrl,
      zipFileName: 'en_bukhari.zip',
      dbFileName: 'en_bukhari.sqlite',
      subDirectory: 'hadith-books',
      displayName: 'Sahih Bukhari',
    ),
    DatabaseDownloadTask(
      url: DownloadConstants.enMuslimUrl,
      zipFileName: 'en_muslim.zip',
      dbFileName: 'en_muslim.sqlite',
      subDirectory: 'hadith-books',
      displayName: 'Sahih Muslim',
    ),
    DatabaseDownloadTask(
      url: DownloadConstants.enNasaiUrl,
      zipFileName: 'en_nasai.zip',
      dbFileName: 'en_nasai.sqlite',
      subDirectory: 'hadith-books',
      displayName: 'Sunan Nasai',
    ),
    DatabaseDownloadTask(
      url: DownloadConstants.enAbuDawudUrl,
      zipFileName: 'en_abu-dawud.zip',
      dbFileName: 'en_abu-dawud.sqlite',
      subDirectory: 'hadith-books',
      displayName: 'Sunan Abu Dawud',
    ),
    DatabaseDownloadTask(
      url: DownloadConstants.enTirmidhiUrl,
      zipFileName: 'en_tirmidhi.zip',
      dbFileName: 'en_tirmidhi.sqlite',
      subDirectory: 'hadith-books',
      displayName: 'Jami at-Tirmidhi',
    ),
    DatabaseDownloadTask(
      url: DownloadConstants.enIbnMajahUrl,
      zipFileName: 'en_ibn-majah.zip',
      dbFileName: 'en_ibn-majah.sqlite',
      subDirectory: 'hadith-books',
      displayName: 'Sunan Ibn Majah',
    ),
  ];

  /// Start downloading all required databases
  /// [languageCode] - 'bn' for Bangla, 'en' for English
  /// Returns a stream of progress updates
  Stream<DatabaseDownloadProgress> downloadAllDatabases({
    required String languageCode,
  }) async* {
    _cancelToken = CancelToken();

    final List<DatabaseDownloadTask> tasks = _buildTasks(languageCode);

    final int totalTasks = tasks.length;
    int completedTasks = 0;

    yield DatabaseDownloadProgress.initial();

    for (final task in tasks) {
      if (_cancelToken?.isCancelled == true) {
        yield DatabaseDownloadProgress.error('Download cancelled');
        return;
      }

      try {
        // Check if database already exists
        final bool exists = await _databaseExists(task);
        if (exists) {
          completedTasks++;
          final double progress = completedTasks / totalTasks;
          yield DatabaseDownloadProgress(
            overallProgress: progress,
            currentTask: task.displayName,
            message: '${task.displayName} already available',
          );
          continue;
        }

        // Download the file
        yield DatabaseDownloadProgress(
          overallProgress: completedTasks / totalTasks,
          currentTask: task.displayName,
          message: 'Downloading ${task.displayName}...',
        );

        if (task.isZipped) {
          // Download and extract zipped file
          final String zipPath = await _fileDownloader.downloadFile(
            url: task.url,
            fileName: task.zipFileName,
            subDirectory: task.subDirectory,
            cancelToken: _cancelToken,
            onProgress: (received, total) {
              if (total > 0) {
                final double downloadProgress = received / total;
                final double taskProgress =
                    (completedTasks + downloadProgress * 0.8) / totalTasks;
                _progressController.add(
                  DatabaseDownloadProgress(
                    overallProgress: taskProgress,
                    currentTask: task.displayName,
                    message:
                        'Downloading ${task.displayName}... ${(downloadProgress * 100).toInt()}%',
                  ),
                );
              }
            },
          );

          // Extract the zip file
          yield DatabaseDownloadProgress(
            overallProgress: (completedTasks + 0.8) / totalTasks,
            currentTask: task.displayName,
            message: 'Extracting ${task.displayName}...',
          );

          await _extractZipFile(zipPath, task);

          // Delete the zip file after extraction
          final File zipFile = File(zipPath);
          if (await zipFile.exists()) {
            await zipFile.delete();
          }

          // Verify expected DB file exists after extraction
          if (!await _databaseExists(task)) {
            throw FileSystemException(
              'Extraction completed but database file was not created',
              task.dbFileName,
            );
          }
        } else {
          // Direct download (no extraction needed)
          await _fileDownloader.downloadFile(
            url: task.url,
            fileName: task.dbFileName,
            subDirectory: task.subDirectory,
            cancelToken: _cancelToken,
            onProgress: (received, total) {
              if (total > 0) {
                final double downloadProgress = received / total;
                final double taskProgress =
                    (completedTasks + downloadProgress) / totalTasks;
                _progressController.add(
                  DatabaseDownloadProgress(
                    overallProgress: taskProgress,
                    currentTask: task.displayName,
                    message:
                        'Downloading ${task.displayName}... ${(downloadProgress * 100).toInt()}%',
                  ),
                );
              }
            },
          );
        }

        completedTasks++;
        final double progress = completedTasks / totalTasks;
        yield DatabaseDownloadProgress(
          overallProgress: progress,
          currentTask: task.displayName,
          message: '${task.displayName} ready',
        );
      } catch (e) {
        yield DatabaseDownloadProgress(
          overallProgress: completedTasks / totalTasks,
          currentTask: task.displayName,
          message: 'Failed to download ${task.displayName}: ${e.toString()}',
          hasError: true,
          errorMessage: e.toString(),
        );
        // Continue with next task instead of stopping completely
        completedTasks++;
      }
    }

    yield DatabaseDownloadProgress.complete();
  }

  /// Check if a database file already exists and is valid
  Future<bool> _databaseExists(DatabaseDownloadTask task) async {
    final Directory appDocDir = await getApplicationDocumentsDirectory();
    String targetDir = appDocDir.path;

    if (task.subDirectory != null) {
      targetDir = p.join(targetDir, task.subDirectory);
    }

    final String dbPath = p.join(targetDir, task.dbFileName);
    final File file = File(dbPath);

    if (!await file.exists()) return false;

    // Validate the file is a valid SQLite database by checking the header
    // SQLite files start with "SQLite format 3\0" (16 bytes)
    try {
      final RandomAccessFile raf = await file.open(mode: FileMode.read);
      try {
        final List<int> header = await raf.read(16);
        if (header.length < 16) {
          // File is too small to be a valid database - delete it
          await raf.close();
          await file.delete();
          return false;
        }

        // Check for SQLite magic header
        const List<int> sqliteHeader = [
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
      // If we can't read/validate the file, consider it invalid and delete it
      try {
        await file.delete();
      } catch (_) {}
      return false;
    }
  }

  /// Extract a zip file to the target directory
  Future<void> _extractZipFile(
    String zipPath,
    DatabaseDownloadTask task,
  ) async {
    final File zipFile = File(zipPath);
    if (!await zipFile.exists()) {
      throw FileSystemException('Zip file not found', zipPath);
    }

    final Directory appDocDir = await getApplicationDocumentsDirectory();
    String targetDir = appDocDir.path;

    if (task.subDirectory != null) {
      targetDir = p.join(targetDir, task.subDirectory);
      final Directory dir = Directory(targetDir);
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
    }

    // Read and decode the zip file
    final List<int> bytes = await zipFile.readAsBytes();
    final Archive archive = ZipDecoder().decodeBytes(bytes);

    // Extract files
    for (final ArchiveFile file in archive) {
      if (file.isFile) {
        final String fileName = p.basename(file.name);

        // Skip MacOS metadata and hidden files
        if (fileName.contains('__MACOSX') || fileName.startsWith('.')) {
          continue;
        }

        // Extract .sqlite/.db files, or files without extension (some databases come without extension)
        if (fileName.endsWith('.sqlite') ||
            fileName.endsWith('.db') ||
            !fileName.contains('.')) {
          final String outputPath = p.join(targetDir, task.dbFileName);
          final File outputFile = File(outputPath);

          // Delete existing file if present
          if (await outputFile.exists()) {
            await outputFile.delete();
          }

          await outputFile.writeAsBytes(file.content as List<int>);
        }
      }
    }
  }

  /// Cancel any ongoing downloads
  void cancelDownloads() {
    _cancelToken?.cancel('User cancelled download');
  }

  /// Check if all main databases are downloaded
  Future<bool> areMainDatabasesDownloaded() async {
    for (final task in _mainDatabases) {
      if (!await _databaseExists(task)) {
        return false;
      }
    }
    return true;
  }

  /// Check if Bangla hadith books are downloaded
  Future<bool> areBanglaHadithBooksDownloaded() async {
    for (final task in _banglaHadithBooks) {
      if (!await _databaseExists(task)) {
        return false;
      }
    }
    return true;
  }

  /// Check if English hadith books are downloaded
  Future<bool> areEnglishHadithBooksDownloaded() async {
    for (final task in _englishHadithBooks) {
      if (!await _databaseExists(task)) {
        return false;
      }
    }
    return true;
  }

  /// Delete all downloaded databases (for reset/cleanup)
  Future<void> deleteAllDatabases() async {
    final Directory appDocDir = await getApplicationDocumentsDirectory();

    // Delete main databases
    for (final task in _mainDatabases) {
      final String dbPath = p.join(appDocDir.path, task.dbFileName);
      final File dbFile = File(dbPath);
      if (await dbFile.exists()) {
        await dbFile.delete();
      }
    }

    // Delete hadith-books directory
    final Directory hadithBooksDir = Directory(
      p.join(appDocDir.path, 'hadith-books'),
    );
    if (await hadithBooksDir.exists()) {
      await hadithBooksDir.delete(recursive: true);
    }
  }

  /// Dispose resources
  void dispose() {
    cancelDownloads();
    _progressController.close();
    _fileDownloader.dispose();
  }
}
