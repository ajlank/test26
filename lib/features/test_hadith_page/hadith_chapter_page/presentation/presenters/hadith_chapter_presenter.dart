import 'package:one_ummah/features/test_hadith_page/hadith_chapter_page/domain/repositories/hadith_chapter_repository_interface.dart';

class HadithChapterPresenter {
  final IHadithChapterRepository repository;

  HadithChapterPresenter({required this.repository});

  List<TestChapterData> getChapters() {
    return repository.getChapters();
  }
}
