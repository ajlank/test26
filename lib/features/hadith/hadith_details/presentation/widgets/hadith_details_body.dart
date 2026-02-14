import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_sub_category_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/presenter/hadith_details_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/presenter/hadith_details_ui_state.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_content_action_service.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hadith_details_list_view.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_entity.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/presentation/components/slide_views/slide_view_with_indicator.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hadith_content_card_wrapper.dart';

class HadithDetailsBody extends StatelessWidget {
  const HadithDetailsBody({
    super.key,
    required this.presenter,
    required this.uiState,
    required this.interactionService,
    required this.subCategory,
  });

  final HadithDetailsPresenter presenter;
  final HadithDetailsUiState uiState;
  final HadithContentActionService interactionService;
  final SubCategoryModel subCategory;

  @override
  Widget build(BuildContext context) {
    // Cache context lookups once at the top
    final ThemeData theme = Theme.of(context);
    final MediaQueryData mediaQuery = MediaQuery.of(context);
    final themeColor = context.colors;

    // Loading state
    if (uiState.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // Error state
    if (uiState.userMessage != null && uiState.userMessage!.isNotEmpty) {
      return Center(
        child: Padding(
          padding: padding16,
          child: Text(
            uiState.userMessage!,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.error,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    // Empty state
    if (presenter.hadiths.isEmpty) {
      return Center(
        child: Text(
          context.l10n.noDuasFound,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: context.colors.subTitleColor,
          ),
        ),
      );
    }

    // Content - calculate padding
    final double bottomPadding = thirtyTwoPx + mediaQuery.padding.bottom;
    // Top padding for AppBar (with extra spacing for comfortable gap)
    // Use 64.0 instead of kToolbarHeight (56) to match CustomAppBar height with subtitle
    // This ensures consistent spacing with Chapter/Sub-category pages
    final double topPadding = 64.0 + tenPx + mediaQuery.padding.top;

    // Get SettingsPresenter to read view mode setting
    final SettingsPresenter settingsPresenter = locate<SettingsPresenter>();

    // Use PresentableWidgetBuilder to react to SettingsPresenter changes
    // This ensures the widget rebuilds when view mode changes in settings
    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: settingsPresenter,
      builder: () {
        // Render based on settings view mode
        // isVerticalViewMode = true → List View
        // isVerticalViewMode = false → Slide View (Horizontal)
        if (settingsPresenter.currentUiState.isVerticalViewMode) {
          return HadithDetailsListView(
            presenter: presenter,
            uiState: uiState,
            interactionService: interactionService,
            bottomPadding: bottomPadding,
            topPadding: topPadding,
          );
        } else {
          return SlideViewWithIndicator<HadithEntity>(
            config: SlideViewConfig(
              items: presenter.hadiths,
              pageController: presenter.pageController,
              bottomPadding: bottomPadding,
              topPadding: topPadding,
              headerLabel: context.l10n.chapter,
              headerLabelColor: themeColor.primaryColor,
              subCategoryName: subCategory.name,
              // Demo footnote data - will be replaced with actual database data
              headerFootNote:
                  'এই অধ্যায়ে নবী (সাল্লাল্লাহু আলাইহি ওয়াসাল্লাম) এর গুরুত্বপূর্ণ হাদিসসমূহ সংকলিত হয়েছে।',
              currentSlideIndex: uiState.currentSlideIndex,
              showSliderOverlay: uiState.showSliderOverlay,
              currentlyViewedItem: uiState.currentlyViewedSliderHadith,
              primaryColor: context.colors.primaryColor,
              getItemId: (hadith) => hadith.id,
              getItemName: (hadith) => hadith.name,
              onSliderOverlayVisibilityChanged:
                  presenter.setSliderOverlayVisibility,
              onCurrentlyViewedItemUpdate:
                  presenter.updateCurrentlyViewedSliderHadith,
              itemBuilder: (context, hadith, index) {
                return HadithContentCardWrapper(
                  presenter: presenter,
                  hadith: hadith,
                  index: index,
                  interactionService: interactionService,
                );
              },
            ),
          );
        }
      },
    );
  }
}
