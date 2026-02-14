import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/presenter/dua_details_presenter.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/presenter/dua_details_ui_state.dart';
import 'package:one_ummah/features/dua/dua_details/domain/services/dua_interaction_service.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/dua_details_list_view.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/dua_details_shimmer.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/presentation/components/slide_views/slide_view_with_indicator.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/dua_content_card_wrapper.dart';

class DuaDetailsBody extends StatelessWidget {
  const DuaDetailsBody({
    super.key,
    required this.presenter,
    required this.uiState,
    required this.interactionService,
    required this.subCategory,
    this.useListData = false,
    this.isAudioPlayerVisible = false,
  });

  final DuaDetailsPresenter presenter;
  final DuaDetailsUiState uiState;
  final DuaInteractionService interactionService;
  final SubcategoryEntity subCategory;

  /// If true, uses buildListData() with multiple section headers
  /// If false, uses defaultDuas with single section header
  final bool useListData;

  /// Whether audio player is currently visible
  final bool isAudioPlayerVisible;

  @override
  Widget build(BuildContext context) {
    // Cache context lookups once at the top
    final ThemeData theme = Theme.of(context);
    final MediaQueryData mediaQuery = MediaQuery.of(context);

    // Content - calculate padding (needed for both loading shimmer and content)
    // Bottom padding accounts for:
    // - Audio player height (100px)
    // - Extra scroll breathing room (32px)
    // - Safe area bottom
    final double bottomPadding =
        oneHundredPx + thirtyTwoPx + mediaQuery.padding.bottom;
    // Top padding for AppBar
    final double topPadding = kToolbarHeight + tenPx + mediaQuery.padding.top;
    presenter.updateScrollAlignment(
      topPadding: topPadding,
      viewportHeight: mediaQuery.size.height,
    );

    // Loading state
    if (uiState.isLoading) {
      return DuaDetailsShimmer(
        topPadding: topPadding,
        bottomPadding: bottomPadding,
      );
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

    // Empty state - use presenter.duas which contains loaded data
    final duas = useListData ? presenter.getFlatDuasList() : presenter.duas;
    if (duas.isEmpty) {
      return Center(
        child: Text(
          context.l10n.noDuasFound,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: context.colors.subTitleColor,
          ),
        ),
      );
    }

    // Get SettingsPresenter to read view mode setting
    final SettingsPresenter settingsPresenter = locate<SettingsPresenter>();

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: settingsPresenter,
      builder: () {
        // Render based on view mode
        if (settingsPresenter.currentUiState.isVerticalViewMode) {
          return DuaDetailsListView(
            presenter: presenter,
            uiState: uiState,
            interactionService: interactionService,
            subCategoryName: subCategory.name,
            bottomPadding: bottomPadding,
            topPadding: topPadding,
            useListData: useListData,
          );
        } else {
          // Get current section name for horizontal mode
          final String sectionName = useListData
              ? presenter.getCurrentSectionName(uiState.currentHorizontalIndex)
              : subCategory.name;

          return SlideViewWithIndicator<DuaEntity>(
            config: SlideViewConfig(
              items: duas,
              pageController: presenter.pageController,
              bottomPadding: bottomPadding,
              topPadding: topPadding,
              headerLabel: context.l10n.section,
              headerLabelColor: context.colors.primaryColor,
              subCategoryName: sectionName,
              currentSlideIndex: uiState.currentSlideIndex,
              showSliderOverlay: uiState.showSliderOverlay,
              currentlyViewedItem: uiState.currentlyViewedSliderDua,
              primaryColor: context.colors.primaryColor,
              getItemId: (dua) => dua.id,
              getItemName: (dua) => dua.name,
              onSliderOverlayVisibilityChanged:
                  presenter.setSliderOverlayVisibility,
              onCurrentlyViewedItemUpdate:
                  presenter.updateCurrentlyViewedSliderDua,
              // When audio player is visible, slider moves up by 100px
              audioPlayerHeight: isAudioPlayerVisible ? 100.0 : 0.0,
              // Extra top gap to match List View's gapH8
              extraTopGap: eightPx,
              itemBuilder: (context, dua, index) {
                return DuaContentCardWrapper(
                  presenter: presenter,
                  dua: dua,
                  index: index,
                  interactionService: interactionService,
                  showBottomPadding: false,
                );
              },
            ),
          );
        }
      },
    );
  }
}
