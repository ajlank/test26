import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

const String _quranDbFileName = "quran.sqlite";

LazyDatabase loadDatabase() => LazyDatabase(() async {
  return await _databaseOpener;
});

Future<QueryExecutor> get _databaseOpener async {
  final File file = await getDatabaseFile(fileName: _quranDbFileName);

  if (!await file.exists()) {
    throw StateError(
      'Quran database not found. Please complete the onboarding process first.',
    );
  }

  // Use regular NativeDatabase instead of createInBackground to avoid
  // isolate communication issues on emulators
  return NativeDatabase(
    file,
    setup: (database) {
      database.execute('PRAGMA cache_size = -8000');
      database.execute('PRAGMA journal_mode = WAL');
      database.execute('PRAGMA synchronous = NORMAL');
    },
  );
}

Future<String> getApplicationDirectoryPath() async {
  final Directory directory = await getApplicationDocumentsDirectory();
  return directory.path;
}

Future<String> getDatabaseFilePath(String fileName) async {
  final String directoryPath = await getApplicationDirectoryPath();
  return join(directoryPath, fileName);
}

Future<File> getDatabaseFile({required String fileName}) async {
  final String dbPath = await getDatabaseFilePath(fileName);
  final File file = File(dbPath);
  return file;
}
