import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/test_hadith_page/hadith_section_page/presentation/pages/hadith_section_page.dart';
import 'package:one_ummah/shared/widgets/hadith/hadith_item_list_page.dart';
import '../presenters/hadith_chapter_presenter.dart';
import '../../data/repositories/hadith_chapter_repository.dart';
import '../../domain/repositories/hadith_chapter_repository_interface.dart';

class HadithChapterPage extends StatelessWidget {
  final String bookName;

  HadithChapterPage({super.key, required this.bookName});

  final HadithChapterPresenter _presenter = HadithChapterPresenter(
    repository: HadithChapterRepository(),
  );

  @override
  Widget build(BuildContext context) {
    final chapters = _presenter.getChapters();

    return HadithItemListPage<TestChapterData>(
      title: bookName,
      subTitle: '1222',
      items: chapters,
      searchHint: 'Search chapters',
      getId: (item) => item.id.toString(),
      getTitle: (item) => item.title,
      getSubtitle: (item) => 'Hadith 1-10',
      onItemTap: (context, item) => context.navigatorPush(HadithSectionPage()),
    );
  }
}
