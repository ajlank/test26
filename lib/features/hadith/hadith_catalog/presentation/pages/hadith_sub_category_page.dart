import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/pages/hadith_details_page.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_sub_category_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_sub_category_ui_state.dart';
import 'package:one_ummah/shared/widgets/hadith/hadith_item_list_page.dart';

/// Main page for displaying Hadith Sub Categories (Chapters)
/// Uses generic HadithItemListPage for consistent design
class HadithSubCategoryPage extends StatelessWidget {
  const HadithSubCategoryPage({super.key, required this.category});

  final CategoryEntity category;

  @override
  Widget build(BuildContext context) {
    final HadithSubCategoryPresenter presenter = HadithSubCategoryPresenter(
      category,
    );

    return PresentableWidgetBuilder<HadithSubCategoryPresenter>(
      presenter: presenter,
      builder: () {
        presenter.currentUiState;

        return HadithItemListPage<SubCategoryModel>(
          title: context.l10n.subjectwise,
          subTitle: category.name,
          items: presenter.subCategories,
          searchHint: context.l10n.searchByChapterName,
          getId: (subCategory) => '${subCategory.id}',
          getTitle: (subCategory) => subCategory.name,
          getSubtitle: (subCategory) {
            final int startHadith = 1;
            final int endHadith = subCategory.hadithCount;
            return context.l10n.hadithRange(
              startHadith.toLocalizedString(context),
              endHadith.toLocalizedString(context),
            );
          },
          onItemTap: (context, subCategory) {
            // Unfocus any active element (e.g., search bar) before navigation
            // to prevent auto-focus when returning from details page
            FocusManager.instance.primaryFocus?.unfocus();
            // context.navigatorPush(
            //   HadithDetailsPage(category: category, subCategory: subCategory),
            // );
          },
        );
      },
    );
  }
}
