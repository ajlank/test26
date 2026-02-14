import 'package:one_ummah/data/service/dua_database/dua_database.dart';

/// Service class to manage DuaDatabase connection and provide safe access.
/// Follows the pattern from dua-flutter-v4 DatabaseService.
class DuaDatabaseService {
  DuaDatabase? _database;
  bool _isInitializing = false;
  final List<Function()> _onDatabaseChangedCallbacks = [];

  /// Check if database is initialized
  bool get isInitialized => _database != null;

  /// Register a callback to be called when database changes (e.g., language switch)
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

  /// Get database instance synchronously (may throw if not initialized)
  DuaDatabase get database {
    if (_database == null) {
      throw StateError('DuaDatabase not initialized. Call initialize() first.');
    }
    return _database!;
  }

  /// Get database instance asynchronously (waits for initialization if needed)
  Future<DuaDatabase> getDatabaseAsync() async {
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
      _database = DuaDatabase();
      // Warm up the connection by running a simple query
      await _database!.getDuasCount();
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
