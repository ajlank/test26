import 'package:one_ummah/features/test_hadith_page/hadith_chapter_page/domain/repositories/hadith_chapter_repository_interface.dart';

class HadithChapterRepository implements IHadithChapterRepository {
  @override
  List<TestChapterData> getChapters() {
    return const [
      TestChapterData(id: 1, title: 'Revelation', hadithRange: '1 - 7'),
      TestChapterData(id: 2, title: 'Belief', hadithRange: '8 - 58'),
      TestChapterData(id: 3, title: 'Knowledge', hadithRange: '59 - 134'),
      TestChapterData(
        id: 4,
        title: 'Ablution (Wudu)',
        hadithRange: '135 - 247',
      ),
      TestChapterData(
        id: 5,
        title: 'Bathing (Ghusl)',
        hadithRange: '248 - 293',
      ),
      TestChapterData(
        id: 6,
        title: 'Menstrual Periods',
        hadithRange: '294 - 332',
      ),
      TestChapterData(id: 7, title: 'Tayammum', hadithRange: '333 - 348'),
      TestChapterData(
        id: 8,
        title: 'Prayers (Salat)',
        hadithRange: '349 - 520',
      ),
      TestChapterData(
        id: 9,
        title: 'Times of the Prayers',
        hadithRange: '521 - 602',
      ),
      TestChapterData(
        id: 10,
        title: 'Call to Prayer (Adhan)',
        hadithRange: '603 - 875',
      ),
    ];
  }
}
