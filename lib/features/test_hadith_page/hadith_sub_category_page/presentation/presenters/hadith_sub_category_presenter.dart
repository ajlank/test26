import 'package:one_ummah/features/test_hadith_page/hadith_sub_category_page/domain/repositories/hadith_sub_category_repository_interface.dart';

class HadithSubCategoryPresenter {
  final IHadithSubCategoryRepository repository;

  HadithSubCategoryPresenter({required this.repository});

  List<TestSubCategoryData> getSubCategories() {
    return repository.getSubCategories();
  }
}
