import 'dart:async';
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_database.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_book_database.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Service class to manage Hadith databases connections.
/// Manages both the main hadith.sqlite and individual book databases.
class HadithDatabaseService {
  HadithDatabaseService() {
    if (kDebugMode) {
      driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    }
  }

  HadithDatabase? _mainDatabase;
  bool _isInitializing = false;

  /// Cache of book databases by book name and language code
  final Map<String, HadithBookDatabase> _bookDatabases = {};

  /// Track which book databases are currently being initialized
  /// Maps 'bookName|languageCode' to a Completer
  final Map<String, Completer<HadithBookDatabase>> _initializingBooks = {};

  final List<Function()> _onDatabaseChangedCallbacks = [];

  /// Check if main database is initialized
  bool get isInitialized => _mainDatabase != null;

  /// Register a callback to be called when database changes
  void registerOnDatabaseChanged(Function() callback) {
    _onDatabaseChangedCallbacks.add(callback);
  }

  /// Unregister a callback
  void unregisterOnDatabaseChanged(Function() callback) {
    _onDatabaseChangedCallbacks.remove(callback);
  }

  /// Notify all listeners that database has changed
  void notifyDatabaseChanged() {
    for (final callback in _onDatabaseChangedCallbacks) {
      try {
        callback();
      } catch (_) {}
    }
  }

  /// Get main database instance synchronously (may throw if not initialized)
  HadithDatabase get database {
    if (_mainDatabase == null) {
      throw StateError(
        'HadithDatabase not initialized. Call initialize() first.',
      );
    }
    return _mainDatabase!;
  }

  /// Get main database instance asynchronously (waits for initialization if needed)
  Future<HadithDatabase> getDatabaseAsync() async {
    if (_isInitializing) {
      await _waitForInitialization();
    }
    if (_mainDatabase == null) {
      await initialize();
    }
    return _mainDatabase!;
  }

  /// Initialize the main database
  Future<void> initialize() async {
    if (_mainDatabase != null) return;
    if (_isInitializing) {
      await _waitForInitialization();
      return;
    }

    _isInitializing = true;
    try {
      // Verify database file exists before attempting to open
      final dbFolder = await getApplicationDocumentsDirectory();
      final dbFile = File(p.join(dbFolder.path, 'hadith.sqlite'));

      if (!await dbFile.exists()) {
        throw StateError('Hadith database file not found at ${dbFile.path}');
      }

      _mainDatabase = HadithDatabase();

      // Warm up the connection by running a simple query
      await _mainDatabase!.getBooksCount();
    } catch (e) {
      _mainDatabase = null;
      rethrow;
    } finally {
      _isInitializing = false;
    }
  }

  /// Wait for ongoing initialization to complete
  Future<void> _waitForInitialization() async {
    while (_isInitializing) {
      await Future.delayed(const Duration(milliseconds: 50));
    }
  }

  /// Get a book database by book name and language
  /// Book names are: bukhari, muslim, nasai, abu-dawud, tirmidhi, ibn-majah
  Future<HadithBookDatabase> getBookDatabase(
    String bookName, {
    String languageCode = 'bn',
  }) async {
    final cacheKey = '${bookName}_$languageCode';
    if (_bookDatabases.containsKey(cacheKey)) {
      return _bookDatabases[cacheKey]!;
    }

    if (_initializingBooks.containsKey(cacheKey)) {
      return _initializingBooks[cacheKey]!.future;
    }

    final completer = Completer<HadithBookDatabase>();
    _initializingBooks[cacheKey] = completer;

    try {
      final bookDb = HadithBookDatabase(bookName, languageCode: languageCode);
      await bookDb.getChapterCount();
      _bookDatabases[cacheKey] = bookDb;
      completer.complete(bookDb);
      return bookDb;
    } catch (e) {
      completer.completeError(e);
      rethrow;
    } finally {
      _initializingBooks.remove(cacheKey);
    }
  }

  /// Check if a book database is already loaded
  bool isBookDatabaseLoaded(String bookName, {String languageCode = 'bn'}) {
    return _bookDatabases.containsKey('${bookName}_$languageCode');
  }

  /// Close a specific book database
  Future<void> closeBookDatabase(
    String bookName, {
    String languageCode = 'bn',
  }) async {
    final cacheKey = '${bookName}_$languageCode';
    if (_bookDatabases.containsKey(cacheKey)) {
      await _bookDatabases[cacheKey]!.close();
      _bookDatabases.remove(cacheKey);
    }
  }

  /// Close all book databases
  Future<void> closeAllBookDatabases() async {
    for (final db in _bookDatabases.values) {
      await db.close();
    }
    _bookDatabases.clear();
  }

  /// Close the main database connection
  Future<void> close() async {
    await closeAllBookDatabases();
    if (_mainDatabase != null) {
      await _mainDatabase!.close();
      _mainDatabase = null;
    }
  }

  /// Dispose the service
  Future<void> dispose() async {
    await close();
  }
}
