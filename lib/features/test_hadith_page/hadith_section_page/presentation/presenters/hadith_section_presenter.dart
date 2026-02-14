import 'package:one_ummah/features/test_hadith_page/hadith_section_page/domain/repositories/hadith_section_repository_interface.dart';

class HadithSectionPresenter {
  final IHadithSectionRepository repository;

  HadithSectionPresenter({required this.repository});

  List<TestSectionData> getSections() {
    return repository.getSections();
  }
}
