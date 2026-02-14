import 'package:one_ummah/features/test_dua_page/test_ruqyah_details_page/domain/entities/test_ruqyah_detail_item.dart';

class TestRuqyahDetailsRepository {
  static const Map<int, List<TestRuqyahDetailItem>> detailsBySubCategory = {
    1: [
      TestRuqyahDetailItem(
        id: 1,
        topic: 'Opening Recitation',
        arabic: 'Bismillahir Rahmanir Rahim',
        translation:
            'In the name of Allah, the Most Merciful, the Especially Merciful.',
        reference: 'Al-Fatihah 1:1',
      ),
      TestRuqyahDetailItem(
        id: 2,
        topic: 'Complete Surah',
        arabic: 'Alhamdu lillahi rabbil alamin',
        translation: 'All praise is due to Allah, Lord of the worlds.',
        reference: 'Al-Fatihah 1:2',
      ),
      TestRuqyahDetailItem(
        id: 3,
        topic: 'Seeking Aid',
        arabic: 'Iyyaka nabudu wa iyyaka nastaeen',
        translation: 'You alone we worship, and You alone we ask for help.',
        reference: 'Al-Fatihah 1:5',
      ),
    ],
    2: [
      TestRuqyahDetailItem(
        id: 4,
        topic: 'Ayatul Kursi',
        arabic: 'Allahu la ilaha illa huwal hayyul qayyum',
        translation:
            'Allah - there is no deity except Him, the Ever-Living, the Sustainer.',
        reference: 'Al-Baqarah 2:255',
      ),
    ],
    3: [
      TestRuqyahDetailItem(
        id: 5,
        topic: 'Verse 285',
        arabic: 'Amanar rasulu bima unzila ilayhi min rabbih',
        translation:
            'The Messenger has believed in what was revealed to him from his Lord.',
        reference: 'Al-Baqarah 2:285',
      ),
      TestRuqyahDetailItem(
        id: 6,
        topic: 'Verse 286',
        arabic: 'La yukallifullahu nafsan illa wusaha',
        translation: 'Allah does not burden a soul beyond what it can bear.',
        reference: 'Al-Baqarah 2:286',
      ),
    ],
    4: [
      TestRuqyahDetailItem(
        id: 7,
        topic: 'Surah Al-Falaq',
        arabic: 'Qul audhu birabbil falaq',
        translation: 'Say, I seek refuge in the Lord of daybreak.',
        reference: 'Al-Falaq 113:1',
      ),
      TestRuqyahDetailItem(
        id: 8,
        topic: 'Surah An-Nas',
        arabic: 'Qul audhu birabbin nas',
        translation: 'Say, I seek refuge in the Lord of mankind.',
        reference: 'An-Nas 114:1',
      ),
      TestRuqyahDetailItem(
        id: 9,
        topic: 'Surah Al-Ikhlas',
        arabic: 'Qul huwallahu ahad',
        translation: 'Say, He is Allah, One.',
        reference: 'Al-Ikhlas 112:1',
      ),
    ],
    5: [
      TestRuqyahDetailItem(
        id: 10,
        topic: 'Surah Al-Ikhlas',
        arabic: 'Allahu samad',
        translation: 'Allah, the Eternal Refuge.',
        reference: 'Al-Ikhlas 112:2',
      ),
    ],
  };

  static List<TestRuqyahDetailItem> getDetails(int subCategoryId) {
    return detailsBySubCategory[subCategoryId] ?? [];
  }
}
