import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_repository.dart';

class DuaCategoryException implements Exception {
  final String message;
  const DuaCategoryException(this.message);
  @override
  String toString() => message;
}

class GetDuasByCategoryUseCase {
  final DuaRepository _repository;

  GetDuasByCategoryUseCase(this._repository);

  Future<List<DuaEntity>> getDuasByCategory(
    int categoryId,
    String languageCode,
  ) async {
    try {
      return await _repository.getDuasByCategoryId(
        categoryId,
        languageCode: languageCode,
      );
    } catch (e) {
      throw DuaCategoryException('Failed to get duas by category: $e');
    }
  }

  Future<List<DuaEntity>> getDuasBySubcategory(
    int subcategoryId,
    String languageCode,
  ) async {
    try {
      return await _repository.getDuasBySubcategoryId(
        subcategoryId,
        languageCode: languageCode,
      );
    } catch (e) {
      throw DuaCategoryException('Failed to get duas by subcategory: $e');
    }
  }

  Future<DuaEntity?> getRandomDua(String languageCode) async {
    try {
      return await _repository.getRandomDua(languageCode: languageCode);
    } catch (e) {
      throw DuaCategoryException('Failed to get random dua: $e');
    }
  }

  Future<List<DuaEntity>> getDailyDuas(
    String languageCode, {
    int limit = 10,
  }) async {
    try {
      return await _repository.getDailyDuas(
        languageCode: languageCode,
        limit: limit,
      );
    } catch (e) {
      throw DuaCategoryException('Failed to get daily duas: $e');
    }
  }
}
