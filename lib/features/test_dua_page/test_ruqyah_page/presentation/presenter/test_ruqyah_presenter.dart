import 'package:one_ummah/features/test_dua_page/test_ruqyah_page/data/repositories/test_ruqyah_repository.dart';

class TestRuqyahPresenter {
  List<TestRuqyahCategory> getRuqyahCategories() {
    return TestRuqyahRepository.getRuqyahCategories();
  }
}
