import 'package:one_ummah/data/service/database/database_service.dart';

class QuranDatabaseService {
  QuranDatabase? _database;
  bool _isInitializing = false;

  bool get isInitialized => _database != null;

  QuranDatabase get database {
    if (_database == null) {
      throw StateError(
        'QuranDatabase not initialized. Call initialize() first.',
      );
    }
    return _database!;
  }

  Future<QuranDatabase> getDatabaseAsync() async {
    if (_isInitializing) {
      await _waitForInitialization();
    }
    if (_database == null) {
      await initialize();
    }
    return _database!;
  }

  Future<void> initialize() async {
    if (_database != null) return;
    if (_isInitializing) {
      await _waitForInitialization();
      return;
    }

    _isInitializing = true;
    try {
      _database = QuranDatabase();
    } catch (e) {
      _database = null;
      rethrow;
    } finally {
      _isInitializing = false;
    }
  }

  Future<void> _waitForInitialization() async {
    while (_isInitializing) {
      await Future.delayed(const Duration(milliseconds: 50));
    }
  }

  Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }
}
