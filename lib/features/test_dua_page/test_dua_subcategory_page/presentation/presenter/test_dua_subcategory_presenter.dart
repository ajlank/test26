import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/test_dua_page/test_dua_subcategory_page/data/repositories/test_dua_subcategory_repository.dart';

class TestDuaSubCategoryPresenter {
  CategoryEntity getCategory() {
    return TestDuaSubCategoryRepository.category;
  }

  List<SubcategoryEntity> getSubCategories() {
    return TestDuaSubCategoryRepository.subCategories;
  }

  Map<int, List<DuaEntity>> getDuasMap() {
    return TestDuaSubCategoryRepository.duasMap;
  }
}
