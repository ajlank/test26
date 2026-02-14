import 'package:one_ummah/data/service/user_data_database/user_data_database.dart';

/// Service class to manage UserDataDatabase connection and provide safe access.
class UserDataDatabaseService {
  UserDataDatabase? _database;
  bool _isInitializing = false;
  bool _isInitialized = false;

  /// Check if database is initialized
  bool get isInitialized => _isInitialized;

  /// Get database instance synchronously (may throw if not initialized)
  UserDataDatabase get database {
    if (_database == null) {
      throw StateError(
        'UserDataDatabase not initialized. Call initialize() first.',
      );
    }
    return _database!;
  }

  /// Get database instance asynchronously (waits for initialization if needed)
  Future<UserDataDatabase> getDatabaseAsync() async {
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
    if (_isInitialized) return;
    if (_isInitializing) {
      await _waitForInitialization();
      return;
    }

    _isInitializing = true;
    try {
      _database = UserDataDatabase();
      await _database!.initialize();
      _isInitialized = true;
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
      _isInitialized = false;
    }
  }

  /// Dispose the service
  Future<void> dispose() async {
    await close();
  }
}
