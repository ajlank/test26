import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/presenter/quran_details_presenter.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/presenter/quran_details_ui_state.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/quran_details_list_view.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/quran_details_shimmer.dart';
import 'package:one_ummah/shared/widgets/draggable_pageview_scrollbar.dart';
import 'package:one_ummah/shared/widgets/optimized_page_view.dart';
import 'package:one_ummah/shared/widgets/scrollbar_thumb.dart';

class QuranSwipeableBody extends StatelessWidget {
  final QuranDetailsPresenter presenter;
  final QuranDetailsUiState uiState;

  const QuranSwipeableBody({
    super.key,
    required this.presenter,
    required this.uiState,
  });

  @override
  Widget build(BuildContext context) {
    final double bottomPadding = oneHundredPx + thirtyTwoPx;

    if (uiState.isLoading && uiState.totalItemCount == 0) {
      return QuranDetailsShimmer(bottomPadding: bottomPadding);
    }

    if (uiState.totalItemCount == 0) {
      return Center(
        child: Text(
          context.l10n.noAyahsAvailable,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      );
    }

    // FancyScaffold handles system padding internally

    return DraggablePageViewScrollbar(
      controller: presenter.pageController,
      itemCount: uiState.totalItemCount,
      scrollThumbBuilder: ScrollbarThumb.builder(
        color: context.colors.primaryColor1.withValues(alpha: 0.8),
        width: 16,
        height: 40,
      ),
      heightScrollThumb: 40,
      backgroundColor: context.colors.primaryColor1,
      padding: const EdgeInsets.only(right: 8),
      child: OptimizedPageView.builder(
        controller: presenter.pageController,
        itemCount: uiState.totalItemCount,
        onPageChanged: presenter.onPageChanged,
        reverse: true,
        itemBuilder: (context, index) {
          return _QuranPageItem(
            key: ValueKey('quran_page_$index'),
            index: index,
            presenter: presenter,
            uiState: uiState,
            bottomPadding: bottomPadding,
          );
        },
      ),
    );
  }
}

class _QuranPageItem extends StatefulWidget {
  final int index;
  final QuranDetailsPresenter presenter;
  final QuranDetailsUiState uiState;
  final double bottomPadding;

  const _QuranPageItem({
    super.key,
    required this.index,
    required this.presenter,
    required this.uiState,
    required this.bottomPadding,
  });

  @override
  State<_QuranPageItem> createState() => _QuranPageItemState();
}

class _QuranPageItemState extends State<_QuranPageItem>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final bool isCurrentPage = widget.index == widget.uiState.currentPageIndex;
    final cached = widget.presenter.getCachedPage(widget.index);

    if (isCurrentPage) {
      if (widget.uiState.isLoading) {
        return QuranDetailsShimmer(bottomPadding: widget.bottomPadding);
      }

      if (widget.uiState.ayahs.isEmpty) {
        return Center(
          child: Text(
            context.l10n.noAyahsAvailable,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        );
      }

      return QuranDetailsListView(
        key: ValueKey('list_${widget.index}_${widget.uiState.ayahs.length}'),
        presenter: widget.presenter,
        uiState: widget.uiState,
        bottomPadding: widget.bottomPadding,
        isCurrentPage: true,
      );
    }

    if (cached != null && cached.ayahs.isNotEmpty) {
      final cachedUiState = widget.uiState.copyWith(
        ayahs: cached.ayahs,
        surahsMap: cached.surahsMap,
        surah: cached.surah,
        juz: cached.juz,
        page: cached.page,
        hizb: cached.hizb,
        isLoading: false,
      );

      return QuranDetailsListView(
        key: ValueKey('cached_list_${widget.index}'),
        presenter: widget.presenter,
        uiState: cachedUiState,
        bottomPadding: widget.bottomPadding,
        isCurrentPage: false,
      );
    }

    return QuranDetailsShimmer(bottomPadding: widget.bottomPadding);
  }
}
