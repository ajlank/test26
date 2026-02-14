import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/shared/components/headers/content_section_header.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/presenter/dua_details_presenter.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/presenter/dua_details_ui_state.dart';
import 'package:one_ummah/features/dua/dua_details/domain/services/dua_interaction_service.dart';
import 'package:one_ummah/shared/external_libs/draggable_scrollbar_custom_scroll_view.dart';
import 'package:one_ummah/shared/external_libs/dua_positioned_scroll_bar.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/dua_content_card_wrapper.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';

class DuaDetailsListView extends StatelessWidget {
  const DuaDetailsListView({
    super.key,
    required this.presenter,
    required this.uiState,
    required this.interactionService,
    required this.subCategoryName,
    required this.bottomPadding,
    required this.topPadding,
    this.useListData = false,
  });

  final DuaDetailsPresenter presenter;
  final DuaDetailsUiState uiState;
  final DuaInteractionService interactionService;
  final String subCategoryName;
  final double bottomPadding;
  final double topPadding;

  /// If true, uses buildListData() which includes section headers
  /// If false, uses defaultDuas with single section header
  final bool useListData;

  @override
  Widget build(BuildContext context) {
    final primaryColor = context.colors.primaryColor;
    final locale = context.locale;

    if (useListData) {
      return _buildWithListData(context, primaryColor, locale);
    } else {
      return _buildSimpleList(context, primaryColor, locale);
    }
  }

  /// Build list using buildListData() with section headers
  /// Uses ScrollablePositionedList for jump-to-dua support
  Widget _buildWithListData(
    BuildContext context,
    Color primaryColor,
    dynamic locale,
  ) {
    final listData = presenter.buildListData();

    if (listData.isEmpty) {
      // Fallback to simple list if no data
      return _buildSimpleList(context, primaryColor, locale);
    }

    final scrollableList = ScrollablePositionedList.builder(
      itemCount: listData.length,
      itemScrollController: presenter.itemScrollController,
      itemPositionsListener: presenter.itemPositionsListener,
      padding: EdgeInsets.only(top: topPadding, bottom: bottomPadding),
      // Use ClampingScrollPhysics to prevent StretchingOverscrollIndicator
      // conflicts during layout phase (fixes "Build scheduled during frame" error)
      physics: const ClampingScrollPhysics(),
      itemBuilder: (context, index) {
        final item = listData[index];

        if (item is SubcategoryEntity) {
          // Section header
          final isFirstSection =
              index == 0 ||
              listData.take(index).every((e) => e is! SubcategoryEntity);

          return Column(
            children: [
              if (isFirstSection) gapH10,
              ContentSectionHeader(
                key: ValueKey('section_${item.id}'),
                label: locale.section,
                value: item.name,
                labelColor: primaryColor,
                horizontalPadding: twelvePx,
                internalPadding: paddingH17V20,
                enforceMinHeight: false,
                margin: EdgeInsets.zero,
              ),
              gapH10,
            ],
          );
        } else if (item is DuaEntity) {
          // Dua card
          final isCurrentDua = item.id == uiState.currentVerticalDuaId;
          final isLast = index == listData.length - 1;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DuaContentCardWrapper(
                key: ValueKey('dua_card_${item.id}'),
                presenter: presenter,
                dua: item,
                index: index,
                interactionService: interactionService,
                isCurrentDua: isCurrentDua,
                showBottomPadding: false,
              ),
              if (!isLast) gapH16,
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );

    // Wrap with DuaPositionedScrollBar (same as Ruqyah details page)
    return DuaPositionedScrollBar(
      listView: scrollableList,
      controller: presenter.itemScrollController,
      showScrollBar: listData.length > 2,
    );
  }

  /// Build simple list with single section header (original implementation)
  Widget _buildSimpleList(
    BuildContext context,
    Color primaryColor,
    dynamic locale,
  ) {
    final scrollView = CustomScrollView(
      controller: presenter.scrollController,
      slivers: [
        // Section Header
        SliverPadding(
          padding: EdgeInsets.only(top: topPadding),
          sliver: SliverToBoxAdapter(
            child: ContentSectionHeader(
              label: locale.section,
              value: subCategoryName,
              labelColor: primaryColor,
              horizontalPadding: twelvePx,
              internalPadding: paddingH17V20,
              enforceMinHeight: false,
              margin: EdgeInsets.zero,
            ),
          ),
        ),
        // Dua Cards List
        SliverPadding(
          padding: EdgeInsets.only(top: tenPx, bottom: bottomPadding),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final DuaEntity dua = presenter.duas[index];
              return DuaContentCardWrapper(
                presenter: presenter,
                dua: dua,
                index: index,
                interactionService: interactionService,
              );
            }, childCount: presenter.duas.length),
          ),
        ),
      ],
    );

    return DraggableScrollbarCustomScrollView.arrows(
      controller: presenter.scrollController,
      backgroundColor: primaryColor,
      topOffset: topPadding,
      bottomOffset: bottomPadding,
      child: scrollView,
    );
  }
}
