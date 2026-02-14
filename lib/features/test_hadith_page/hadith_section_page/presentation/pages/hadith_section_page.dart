import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/widgets/hadith/hadith_item_list_page.dart';
import 'package:one_ummah/features/test_hadith_page/hadith_list_page/presentation/pages/hadith_list_page.dart';
import '../presenters/hadith_section_presenter.dart';
import '../../data/repositories/hadith_section_repository.dart';
import '../../domain/repositories/hadith_section_repository_interface.dart';

class HadithSectionPage extends StatelessWidget {
  HadithSectionPage({super.key});

  final HadithSectionPresenter _presenter = HadithSectionPresenter(
    repository: HadithSectionRepository(),
  );

  @override
  Widget build(BuildContext context) {
    final sections = _presenter.getSections();

    return HadithItemListPage<TestSectionData>(
      title: 'Shahi Bukhari',
      subTitle:
          '${sections.length.toString().toLocalizedNumber(context)} Sections',
      items: sections,
      searchHint: 'Search sections',
      getId: (item) => item.id.toString(),
      getTitle: (item) => item.title,
      getSubtitle: (item) =>
          '${item.hadithCount.toString().toLocalizedNumber(context)} ${context.l10n.hadithCount}',
      onItemTap: (context, item) =>
          context.navigatorPush(HadithListPage(sectionTitle: item.title)),
    );
  }
}
