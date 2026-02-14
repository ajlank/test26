import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/test_hadith_page/hadith_section_page.dart';
import 'package:one_ummah/features/test_hadith_page/hadith_section_page/presentation/pages/hadith_section_page.dart';
import 'package:one_ummah/shared/widgets/hadith/hadith_item_list_page.dart';

class HadithChapterPage extends StatelessWidget {
  final String bookName;

  const HadithChapterPage({super.key, required this.bookName});

  @override
  Widget build(BuildContext context) {
    // Custom data for chapters as requested
    final List<_ChapterData> dummyChapters = [
      _ChapterData(id: 1, title: 'Revelation', hadithRange: '1 - 7'),
      _ChapterData(id: 2, title: 'Belief', hadithRange: '8 - 58'),
      _ChapterData(id: 3, title: 'Knowledge', hadithRange: '59 - 134'),
      _ChapterData(id: 4, title: 'Ablution (Wudu)', hadithRange: '135 - 247'),
      _ChapterData(id: 5, title: 'Bathing (Ghusl)', hadithRange: '248 - 293'),
      _ChapterData(id: 6, title: 'Menstrual Periods', hadithRange: '294 - 332'),
      _ChapterData(id: 7, title: 'Tayammum', hadithRange: '333 - 348'),
      _ChapterData(id: 8, title: 'Prayers (Salat)', hadithRange: '349 - 520'),
      _ChapterData(
        id: 9,
        title: 'Times of the Prayers',
        hadithRange: '521 - 602',
      ),
      _ChapterData(
        id: 10,
        title: 'Call to Prayer (Adhan)',
        hadithRange: '603 - 875',
      ),
    ];

    return HadithItemListPage<_ChapterData>(
      title: bookName,
      subTitle: '1222',
      items: dummyChapters,
      searchHint: 'Search chapters',
      getId: (item) => item.id.toString(),
      getTitle: (item) => item.title,
      getSubtitle: (item) => 'Hadith 1-10',
      onItemTap: (context, item) => context.navigatorPush(HadithSectionPage()),
    );
  }
}

class _ChapterData {
  final int id;
  final String title;
  final String hadithRange;

  const _ChapterData({
    required this.id,
    required this.title,
    required this.hadithRange,
  });
}
