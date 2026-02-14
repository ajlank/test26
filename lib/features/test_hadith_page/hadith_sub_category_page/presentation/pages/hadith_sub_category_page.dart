import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/widgets/hadith/hadith_item_list_page.dart';
import 'package:one_ummah/features/test_hadith_page/hadith_details_page/presentation/pages/hadith_details_page.dart';
import '../presenters/hadith_sub_category_presenter.dart';
import '../../data/repositories/hadith_sub_category_repository.dart';
import '../../domain/repositories/hadith_sub_category_repository_interface.dart';

class HadithSubCategoryPage extends StatelessWidget {
  final String categoryName;

  HadithSubCategoryPage({super.key, required this.categoryName});

  final HadithSubCategoryPresenter _presenter = HadithSubCategoryPresenter(
    repository: HadithSubCategoryRepository(),
  );

  @override
  Widget build(BuildContext context) {
    final subCategories = _presenter.getSubCategories();

    return HadithItemListPage<TestSubCategoryData>(
      title: categoryName,
      subTitle:
          '${subCategories.length.toString().toLocalizedNumber(context)} ${context.l10n.subcat}',
      items: subCategories,
      searchHint: 'Search sub-categories',
      getId: (item) => item.id.toString(),
      getTitle: (item) => item.title,
      getSubtitle: (item) =>
          '${item.hadithCount.toString().toLocalizedNumber(context)} ${context.l10n.hadithCount}',
      onItemTap: (context, item) {
        // Navigate to HadithDetailsPage upon tapping
        context.navigatorPush(HadithDetailsPage(hadithTitle: item.title));
      },
    );
  }
}
