import 'package:one_ummah/features/test_dua_page/test_ruqyah_details_page/data/repositories/test_ruqyah_details_repository.dart';
import 'package:one_ummah/features/test_dua_page/test_ruqyah_details_page/domain/entities/test_ruqyah_detail_item.dart';

class TestRuqyahDetailsPresenter {
  List<TestRuqyahDetailItem> getDetails(int subCategoryId) {
    return TestRuqyahDetailsRepository.getDetails(subCategoryId);
  }
}
