import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/test_dua_page/test_ruqyah_sub_category_page/data/repositories/test_ruqyah_sub_category_repository.dart';

class TestRuqyahSubCategoryPresenter {
  CategoryEntity getCategory() {
    return TestRuqyahSubCategoryRepository.category;
  }

  List<SubcategoryEntity> getSubCategories() {
    return TestRuqyahSubCategoryRepository.subCategories;
  }

  Map<int, List<DuaEntity>> getTopicsMap() {
    return TestRuqyahSubCategoryRepository.topicsMap;
  }
}
