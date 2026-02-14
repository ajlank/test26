import 'package:one_ummah/data/service/allah_names_database/allah_names_database.dart';

/// Service class to manage AllahNamesDatabase connection and provide safe access.
class AllahNamesDatabaseService {
  AllahNamesDatabase? _database;
  bool _isInitializing = false;

  /// Check if database is initialized
  bool get isInitialized => _database != null;

  /// Get database instance synchronously (may throw if not initialized)
  AllahNamesDatabase get database {
    if (_database == null) {
      throw StateError(
        'AllahNamesDatabase not initialized. Call initialize() first.',
      );
    }
    return _database!;
  }

  /// Get database instance asynchronously (waits for initialization if needed)
  Future<AllahNamesDatabase> getDatabaseAsync() async {
    if (_isInitializing) {
      await _waitForInitialization();
    }
    if (_database == null) {
      await initialize();
    }
    return _database!;
  }

  /// Initialize the database
  Future<void> initialize() async {
    if (_database != null) return;
    if (_isInitializing) {
      await _waitForInitialization();
      return;
    }

    _isInitializing = true;
    try {
      _database = AllahNamesDatabase();
      // Warm up the connection by running a simple query
      await _database!.getNamesCount();
    } catch (e) {
      _database = null;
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

  /// Close the database connection
  Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }

  /// Dispose the service
  Future<void> dispose() async {
    await close();
  }
}
