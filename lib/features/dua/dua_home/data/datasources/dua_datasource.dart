import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/dua_database/dua_database.dart';
import 'package:one_ummah/data/service/dua_database/dua_database_service.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';

/// Abstract interface for Dua data source
abstract class DuaDataSource {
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

/// Implementation of DuaDataSource that accesses the database
class DuaDataSourceImpl implements DuaDataSource {
  Future<DuaDatabase> get _database async {
    final databaseService = locate<DuaDatabaseService>();
    return await databaseService.getDatabaseAsync();
  }

  @override
  Future<List<CategoryEntity>> getAllDuaCategories({
    required String languageCode,
  }) async {
    try {
      final database = await _database;
      final categories = await database.getAllDuaCategories(
        languageCode: languageCode,
      );
      return categories.map((cat) => _mapToCategory(cat)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<CategoryEntity?> getCategoryById(
    int categoryId, {
    required String languageCode,
  }) async {
    try {
      final database = await _database;
      final category = await database.getCategoryById(
        categoryId,
        languageCode: languageCode,
      );
      if (category == null) return null;
      return _mapToCategory(category);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<SubcategoryEntity?> getSubcategoryById(
    int subcategoryId, {
    required String languageCode,
  }) async {
    try {
      final database = await _database;
      final subcategory = await database.getSubcategoryById(
        subcategoryId,
        languageCode: languageCode,
      );
      if (subcategory == null) return null;
      return _mapToSubcategory(subcategory);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<SubcategoryEntity>> getSubcategoriesByCategoryId(
    int categoryId, {
    required String languageCode,
  }) async {
    try {
      final database = await _database;
      final subcategories = await database.getSubcategoriesByCategoryId(
        categoryId,
        languageCode: languageCode,
      );
      return subcategories.map((sub) => _mapToSubcategory(sub)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<SubcategoryEntity>> getSubcategoriesWithCounts(
    int categoryId, {
    required String languageCode,
  }) async {
    try {
      final database = await _database;
      final subcategories = await database
          .getSubcategoriesWithCountsByCategoryId(
            categoryId,
            languageCode: languageCode,
          );
      return subcategories
          .map((sub) => _mapToSubcategoryWithCount(sub))
          .toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<DuaEntity>> getDuasByCategoryId(
    int categoryId, {
    required String languageCode,
  }) async {
    try {
      final database = await _database;
      final duas = await database.getDuasByCategoryId(
        categoryId,
        languageCode: languageCode,
      );
      return duas.map((dua) => _mapToDua(dua)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<DuaEntity>> getDuasBySubcategoryId(
    int subcategoryId, {
    required String languageCode,
  }) async {
    try {
      final database = await _database;
      final duas = await database.getDuasBySubcategoryId(
        subcategoryId,
        languageCode: languageCode,
      );
      return duas.map((dua) => _mapToDua(dua)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<DuaEntity?> getDuaById(
    int duaId, {
    required String languageCode,
  }) async {
    try {
      final database = await _database;
      final dua = await database.getDuaById(duaId, languageCode: languageCode);
      if (dua == null) return null;
      return _mapToDua(dua);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<RuqyahCategoryEntity>> getAllRuqyahCategories({
    required String languageCode,
  }) async {
    try {
      final database = await _database;
      final categories = await database.getAllRuqyahCategories(
        languageCode: languageCode,
      );
      return categories.map((cat) => _mapToRuqyahCategory(cat)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<DuaEntity?> getRandomDua({required String languageCode}) async {
    try {
      final database = await _database;
      final dua = await database.getRandomDua(languageCode: languageCode);
      if (dua == null) return null;
      return _mapToDua(dua);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<DuaEntity>> getDailyDuas({
    required String languageCode,
    int limit = 10,
  }) async {
    try {
      final database = await _database;
      final duas = await database.getDailyDuas(
        languageCode: languageCode,
        limit: limit,
      );
      return duas.map((dua) => _mapToDua(dua)).toList();
    } catch (e) {
      return [];
    }
  }

  CategoryEntity _mapToCategory(Map<String, dynamic> data) {
    final categoryId = data['id'] as int;
    return CategoryEntity(
      id: categoryId,
      name: data['name'] as String? ?? '',
      icon: 'assets/svg/category_svg/dua_$categoryId.svg',
      duaCount: data['dua_count'] as int? ?? 0,
      subcategoryCount: data['subcat_count'] as int? ?? 0,
    );
  }

  SubcategoryEntity _mapToSubcategory(Map<String, dynamic> data) {
    return SubcategoryEntity(
      id: data['id'] as int,
      name: data['name'] as String? ?? '',
      categoryId: data['cat_id'] as int?,
    );
  }

  SubcategoryEntity _mapToSubcategoryWithCount(Map<String, dynamic> data) {
    return SubcategoryEntity(
      id: data['id'] as int,
      name: data['name'] as String? ?? '',
      categoryId: data['cat_id'] as int?,
      duaCount: data['dua_count'] as int? ?? 0,
    );
  }

  DuaEntity _mapToDua(Map<String, dynamic> data) {
    return DuaEntity(
      id: data['id'] as int,
      name: data['name'] as String? ?? '',
      content: data['content'] as String?,
      topNote: data['note'] as String?,
      arabicText: data['uthmani'] as String?,
      transliteration: data['transliteration'] as String?,
      translation: data['translation'] as String?,
      reference: data['reference'] as String?,
      note: data['note'] as String?,
      categoryId: data['cat_id'] as int? ?? 0,
      subcategoryId: data['subcat_id'] as int? ?? 0,
    );
  }

  RuqyahCategoryEntity _mapToRuqyahCategory(Map<String, dynamic> data) {
    final categoryId = data['id'] as int;
    return RuqyahCategoryEntity(
      id: categoryId,
      type: data['type'] as String? ?? '',
      name: data['name'] as String? ?? '',
      icon: 'assets/svg/category_svg/ruqyah_$categoryId.svg',
      subcategoryCount: data['subcat_count'] as int? ?? 0,
      duaCount: data['dua_count'] as int? ?? 0,
    );
  }

  @override
  Future<List<RuqyahSubcategoryEntity>> getRuqyahSubcategoriesWithCounts(
    int categoryId, {
    required String languageCode,
  }) async {
    try {
      final database = await _database;
      final subcategories = await database
          .getRuqyahSubcategoriesWithCountsByCategoryId(
            categoryId,
            languageCode: languageCode,
          );
      return subcategories.map((sub) => _mapToRuqyahSubcategory(sub)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<RuqyahInstantEntity>> getRuqyahInstantsBySubcategoryId(
    int subcategoryId, {
    required String languageCode,
  }) async {
    try {
      final database = await _database;
      final instants = await database.getRuqyahInstantsBySubcategoryId(
        subcategoryId,
        languageCode: languageCode,
      );
      return instants.map((instant) => _mapToRuqyahInstant(instant)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<RuqyahDetailEntity>> getRuqyahDetailsBySubcategoryId(
    int subcategoryId, {
    required String languageCode,
  }) async {
    try {
      final database = await _database;
      final details = await database.getRuqyahDetailsBySubcategoryId(
        subcategoryId,
        languageCode: languageCode,
      );
      return details.map((detail) => _mapToRuqyahDetail(detail)).toList();
    } catch (e) {
      return [];
    }
  }

  RuqyahSubcategoryEntity _mapToRuqyahSubcategory(Map<String, dynamic> data) {
    return RuqyahSubcategoryEntity(
      id: data['id'] as int,
      type: data['type'] as String? ?? '',
      name: data['name'] as String? ?? '',
      categoryId: data['cat_id'] as int?,
      topicCount: data['topic_count'] as int? ?? 0,
    );
  }

  RuqyahInstantEntity _mapToRuqyahInstant(Map<String, dynamic> data) {
    return RuqyahInstantEntity(
      id: data['id'] as int,
      topicId: data['topic_id'] as int?,
      topicName: data['topic_name'] as String?,
      name: data['name'] as String? ?? '',
      content: data['content'] as String?,
      arabicText: data['uthmani'] as String?,
      transliteration: data['transliteration'] as String?,
      translation: data['translation'] as String?,
      reference: data['reference'] as String?,
      audio: data['audio'] as String?,
      categoryId: data['cat_id'] as int?,
      subcategoryId: data['subcat_id'] as int?,
    );
  }

  RuqyahDetailEntity _mapToRuqyahDetail(Map<String, dynamic> data) {
    return RuqyahDetailEntity(
      id: data['id'] as int,
      topicId: data['topic_id'] as int?,
      topicName: data['topic_name'] as String?,
      text: data['text'] as String?,
      categoryId: data['cat_id'] as int?,
      subcategoryId: data['subcat_id'] as int?,
    );
  }
}
