import 'package:one_ummah/features/test_hadith_page/hadith_section_page/domain/repositories/hadith_section_repository_interface.dart';

class HadithSectionRepository implements IHadithSectionRepository {
  @override
  List<TestSectionData> getSections() {
    return const [
      TestSectionData(
        id: 1,
        title: 'How the Divine Inspiration started',
        hadithCount: 1,
      ),
      TestSectionData(
        id: 2,
        title: 'Inspiration is part of Prophethood',
        hadithCount: 2,
      ),
      TestSectionData(
        id: 3,
        title: 'Superiority of Revelation',
        hadithCount: 3,
      ),
      TestSectionData(
        id: 4,
        title: 'The Prophet\'s (pbuh) state during Revelation',
        hadithCount: 1,
      ),
    ];
  }
}
