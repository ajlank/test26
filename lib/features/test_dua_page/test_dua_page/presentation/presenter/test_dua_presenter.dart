import 'package:one_ummah/features/test_dua_page/test_dua_page/data/repositories/test_dua_repository.dart';
import 'package:one_ummah/features/test_dua_page/test_dua_page/domain/entities/test_dua_category.dart';

class TestDuaPresenter {
  List<TestDuaCategory> getDuaCategories() {
    return TestDuaRepository.getDuaCategories();
  }
}
