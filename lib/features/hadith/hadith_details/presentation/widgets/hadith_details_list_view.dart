import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_entity.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/presenter/hadith_details_presenter.dart';
import 'package:one_ummah/features/hadith/shared/constants/hadith_constants.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/presenter/hadith_details_ui_state.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_content_action_service.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hadith_content_card_wrapper.dart';
import 'package:one_ummah/shared/external_libs/hadith_positioned_scroll_bar.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';

class HadithDetailsListView extends StatelessWidget {
  const HadithDetailsListView({
    super.key,
    required this.presenter,
    required this.uiState,
    required this.interactionService,
    required this.bottomPadding,
    required this.topPadding,
  });

  final HadithDetailsPresenter presenter;
  final HadithDetailsUiState uiState;
  final HadithContentActionService interactionService;
  final double bottomPadding;
  final double topPadding;

  @override
  Widget build(BuildContext context) {
    final int itemCount = presenter.hadiths.length;

    final listView = ScrollablePositionedList.builder(
      itemCount: itemCount,
      itemScrollController: presenter.itemScrollController,
      itemPositionsListener: presenter.itemPositionsListener,
      physics: const ClampingScrollPhysics(),
      padding: EdgeInsets.only(top: topPadding, bottom: bottomPadding),
      itemBuilder: (context, index) {
        final HadithEntity hadith = presenter.hadiths[index];
        final bool isLast = index == itemCount - 1;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            HadithContentCardWrapper(
              presenter: presenter,
              hadith: hadith,
              index: index,
              interactionService: interactionService,
            ),
            if (!isLast) gapH10,
          ],
        );
      },
    );

    return HadithPositionedScrollBar(
      controller: presenter.itemScrollController,
      showScrollBar: itemCount > 8,
      scrollAlignment: HadithScrollConstants.detailsScrollAlignment,
      listView: listView,
    );
  }
}
