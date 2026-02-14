import 'package:one_ummah/features/test_hadith_page/test_hadith_page/domain/repositories/test_hadith_repository_interface.dart';

class TestHadithPresenter {
  final ITestHadithRepository repository;

  TestHadithPresenter({required this.repository});

  List<TestHadithBookData> getBooks() {
    return repository.getBooks();
  }

  List<TestSubjectwiseCategoryData> getSubjectwiseCategories() {
    return repository.getSubjectwiseCategories();
  }
}
