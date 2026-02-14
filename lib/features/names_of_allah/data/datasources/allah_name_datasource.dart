import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/allah_names_database/allah_names_database.dart';
import 'package:one_ummah/data/service/allah_names_database/allah_names_database_service.dart';
import 'package:one_ummah/features/names_of_allah/domain/entities/allah_name_entity.dart';

abstract class AllahNameDataSource {
  Future<List<AllahNameEntity>> getAllNames({required String languageCode});
  Future<AllahNameEntity?> getNameById(int id, {required String languageCode});
}

class AllahNameDataSourceImpl implements AllahNameDataSource {
  Future<AllahNamesDatabase> get _database async {
    final service = locate<AllahNamesDatabaseService>();
    return await service.getDatabaseAsync();
  }

  @override
  Future<List<AllahNameEntity>> getAllNames({
    required String languageCode,
  }) async {
    try {
      final database = await _database;
      final results = await database.getAllNames(languageCode: languageCode);
      return results.map((data) => _mapToEntity(data)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<AllahNameEntity?> getNameById(
    int id, {
    required String languageCode,
  }) async {
    try {
      final database = await _database;
      final data = await database.getNameById(id, languageCode: languageCode);
      if (data == null) return null;
      return _mapToEntity(data);
    } catch (e) {
      return null;
    }
  }

  AllahNameEntity _mapToEntity(Map<String, dynamic> data) {
    return AllahNameEntity(
      id: data['id'] as int,
      arabic: data['arabic'] as String,
      transliteration: data['transliteration'] as String,
      meaning: data['meaning'] as String? ?? '',
      explanation: data['explanation'] as String? ?? '',
    );
  }
}
