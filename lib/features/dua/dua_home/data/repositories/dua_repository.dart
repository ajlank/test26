import 'package:one_ummah/features/dua/dua_home/data/datasources/dua_datasource.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';

/// Abstract interface for Dua repository
abstract class DuaRepository {
  Future<List<CategoryEntity>> getAllDuaCategories({
    required String languageCode,
  });
  Future<CategoryEntity?> getCategoryById(
    int categoryId, {
    required String languageCode,
  });
  Future<SubcategoryEntity?> getSubcategoryById(
    int subcategoryId, {
    required String languageCode,
  });
  Future<List<SubcategoryEntity>> getSubcategoriesByCategoryId(
    int categoryId, {
    required String languageCode,
  });
  Future<List<SubcategoryEntity>> getSubcategoriesWithCounts(
    int categoryId, {
    required String languageCode,
  });
  Future<List<DuaEntity>> getDuasByCategoryId(
    int categoryId, {
    required String languageCode,
  });
  Future<List<DuaEntity>> getDuasBySubcategoryId(
    int subcategoryId, {
    required String languageCode,
  });
  Future<DuaEntity?> getDuaById(int duaId, {required String languageCode});
  Future<List<RuqyahCategoryEntity>> getAllRuqyahCategories({
    required String languageCode,
  });
  Future<DuaEntity?> getRandomDua({required String languageCode});
  Future<List<DuaEntity>> getDailyDuas({
    required String languageCode,
    int limit = 10,
  });
  Future<List<RuqyahSubcategoryEntity>> getRuqyahSubcategoriesWithCounts(
    int categoryId, {
    required String languageCode,
  });
  Future<List<RuqyahInstantEntity>> getRuqyahInstantsBySubcategoryId(
    int subcategoryId, {
    required String languageCode,
  });
  Future<List<RuqyahDetailEntity>> getRuqyahDetailsBySubcategoryId(
    int subcategoryId, {
    required String languageCode,
  });
}

/// Implementation of DuaRepository
class DuaRepositoryImpl implements DuaRepository {
  final DuaDataSource _dataSource;

  DuaRepositoryImpl(this._dataSource);

  @override
  Future<List<CategoryEntity>> getAllDuaCategories({
    required String languageCode,
  }) async {
    return _dataSource.getAllDuaCategories(languageCode: languageCode);
  }

  @override
  Future<CategoryEntity?> getCategoryById(
    int categoryId, {
    required String languageCode,
  }) async {
    return _dataSource.getCategoryById(categoryId, languageCode: languageCode);
  }

  @override
  Future<SubcategoryEntity?> getSubcategoryById(
    int subcategoryId, {
    required String languageCode,
  }) async {
    return _dataSource.getSubcategoryById(
      subcategoryId,
      languageCode: languageCode,
    );
  }

  @override
  Future<List<SubcategoryEntity>> getSubcategoriesByCategoryId(
    int categoryId, {
    required String languageCode,
  }) async {
    return _dataSource.getSubcategoriesByCategoryId(
      categoryId,
      languageCode: languageCode,
    );
  }

  @override
  Future<List<SubcategoryEntity>> getSubcategoriesWithCounts(
    int categoryId, {
    required String languageCode,
  }) async {
    return _dataSource.getSubcategoriesWithCounts(
      categoryId,
      languageCode: languageCode,
    );
  }

  @override
  Future<List<DuaEntity>> getDuasByCategoryId(
    int categoryId, {
    required String languageCode,
  }) async {
    return _dataSource.getDuasByCategoryId(
      categoryId,
      languageCode: languageCode,
    );
  }

  @override
  Future<List<DuaEntity>> getDuasBySubcategoryId(
    int subcategoryId, {
    required String languageCode,
  }) async {
    return _dataSource.getDuasBySubcategoryId(
      subcategoryId,
      languageCode: languageCode,
    );
  }

  @override
  Future<DuaEntity?> getDuaById(
    int duaId, {
    required String languageCode,
  }) async {
    return _dataSource.getDuaById(duaId, languageCode: languageCode);
  }

  @override
  Future<List<RuqyahCategoryEntity>> getAllRuqyahCategories({
    required String languageCode,
  }) async {
    return _dataSource.getAllRuqyahCategories(languageCode: languageCode);
  }

  @override
  Future<DuaEntity?> getRandomDua({required String languageCode}) async {
    return _dataSource.getRandomDua(languageCode: languageCode);
  }

  @override
  Future<List<DuaEntity>> getDailyDuas({
    required String languageCode,
    int limit = 10,
  }) async {
    return _dataSource.getDailyDuas(languageCode: languageCode, limit: limit);
  }

  @override
  Future<List<RuqyahSubcategoryEntity>> getRuqyahSubcategoriesWithCounts(
    int categoryId, {
    required String languageCode,
  }) async {
    return _dataSource.getRuqyahSubcategoriesWithCounts(
      categoryId,
      languageCode: languageCode,
    );
  }

  @override
  Future<List<RuqyahInstantEntity>> getRuqyahInstantsBySubcategoryId(
    int subcategoryId, {
    required String languageCode,
  }) async {
    return _dataSource.getRuqyahInstantsBySubcategoryId(
      subcategoryId,
      languageCode: languageCode,
    );
  }

  @override
  Future<List<RuqyahDetailEntity>> getRuqyahDetailsBySubcategoryId(
    int subcategoryId, {
    required String languageCode,
  }) async {
    return _dataSource.getRuqyahDetailsBySubcategoryId(
      subcategoryId,
      languageCode: languageCode,
    );
  }
}
