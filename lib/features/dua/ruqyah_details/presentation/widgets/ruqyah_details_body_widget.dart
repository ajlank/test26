import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';
import 'package:one_ummah/features/dua/ruqyah_details/presentation/presenter/ruqyah_details_presenter.dart';
import 'package:one_ummah/features/dua/ruqyah_details/presentation/presenter/ruqyah_details_ui_state.dart';
import 'package:one_ummah/features/dua/ruqyah_details/presentation/widgets/ruqyah_content_display_widget.dart';
import 'package:one_ummah/features/dua/ruqyah_details/presentation/widgets/topic_based_ruqyah_content_widget.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/feedback/customizable_feedback_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

class RuqyahDetailsBody extends StatefulWidget {
  final RuqyahDetailsUiState uiState;
  final RuqyahDetailsPresenter presenter;
  final int categoryId;
  final int? initialSubcategoryId;
  final int? initialTopicId;
  final String? searchQuery;

  const RuqyahDetailsBody({
    super.key,
    required this.uiState,
    required this.presenter,
    required this.categoryId,
    this.initialSubcategoryId,
    this.initialTopicId,
    this.searchQuery,
  });

  @override
  State<RuqyahDetailsBody> createState() => _RuqyahDetailsBodyState();
}

class _RuqyahDetailsBodyState extends State<RuqyahDetailsBody> {
  PageController? _pageController;
  int _lastInitializedPageIndex = -1;
  int _lastTotalPages = 0;

  @override
  void dispose() {
    _pageController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final topPadding = kToolbarHeight + eightPx + mediaQuery.padding.top;
    final bottomPadding = thirtyTwoPx + mediaQuery.padding.bottom;

    if (widget.uiState.isLoading) {
      return _buildLoadingState(context, topPadding, bottomPadding);
    }

    if (!widget.uiState.hasContent) {
      return Padding(
        padding: EdgeInsets.only(top: topPadding),
        child: CustomizableFeedbackWidget(
          svgPath: SvgPath.icSearch,
          messageTitle: AppLocalizations.of(context)!.noResultsFoundTitle,
          messageDescription: AppLocalizations.of(context)!.noResultsFound,
        ),
      );
    }

    final groupedDetails = widget.presenter.groupedDetails;

    if (groupedDetails.isEmpty) {
      return _buildSingleContentView(context, topPadding, bottomPadding);
    }

    final subcategoryIds = groupedDetails.keys.toList(growable: false);
    final totalPages = subcategoryIds.length;

    final initialPage = _getInitialPage(subcategoryIds, totalPages);

    final shouldRecreateController =
        _pageController == null ||
        (_lastTotalPages != totalPages && totalPages > 0);

    if (shouldRecreateController) {
      _pageController?.dispose();
      _pageController = PageController(initialPage: initialPage);
      _lastInitializedPageIndex = initialPage;
      _lastTotalPages = totalPages;
    }

    return Skeletonizer(
      enabled: widget.uiState.isLoading,
      child: PageView.builder(
        controller: _pageController!,
        onPageChanged: widget.presenter.updatePageIndex,
        itemCount: totalPages,
        itemBuilder: (context, index) {
          final subcategoryId = subcategoryIds[index];
          final subcategoryDetails = groupedDetails[subcategoryId]!;
          final subcategory = widget.presenter.getSubcategoryById(
            subcategoryId,
          );
          final subcategoryName = subcategory?.name ?? 'Ruqyah';

          return SubcategoryContent(
            key: ValueKey(subcategoryId),
            subcategoryName: subcategoryName,
            subcategoryDetails: subcategoryDetails,
            searchQuery: widget.searchQuery,
            presenter: widget.presenter,
            initialTopicId: subcategoryId == widget.initialSubcategoryId
                ? widget.initialTopicId
                : null,
            topPadding: topPadding,
            bottomPadding: bottomPadding,
          );
        },
      ),
    );
  }

  int _getInitialPage(List<int> subcategoryIds, int totalPages) {
    if (widget.initialSubcategoryId != null) {
      final index = subcategoryIds.indexOf(widget.initialSubcategoryId!);
      if (index >= 0) return index.clamp(0, totalPages - 1);
    }
    if (_lastInitializedPageIndex >= 0) {
      return _lastInitializedPageIndex.clamp(0, totalPages - 1);
    }
    return 0;
  }

  Widget _buildLoadingState(
    BuildContext context,
    double topPadding,
    double bottomPadding,
  ) {
    return Padding(
      padding: EdgeInsets.only(top: topPadding, bottom: bottomPadding),
      child: Skeletonizer(
        child: ListView.builder(
          padding: paddingH12,
          itemCount: 5,
          itemBuilder: (context, index) {
            return Container(
              margin: paddingBottom16,
              padding: padding16,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: radius12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: sixtyPx,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: radius8,
                    ),
                  ),
                  gapH12,
                  Container(
                    height: twentyPx,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: radius4,
                    ),
                  ),
                  gapH8,
                  Container(
                    height: sixteenPx,
                    width: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: radius4,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSingleContentView(
    BuildContext context,
    double topPadding,
    double bottomPadding,
  ) {
    final locale = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.only(top: topPadding),
      child: CustomizableFeedbackWidget(
        svgPath: SvgPath.icSearch,
        messageTitle: locale.noResultsFoundTitle,
        messageDescription: locale.noResultsFound,
      ),
    );
  }
}

class SubcategoryContent extends StatelessWidget {
  final String subcategoryName;
  final List<RuqyahDetailEntity> subcategoryDetails;
  final String? searchQuery;
  final RuqyahDetailsPresenter presenter;
  final int? initialTopicId;
  final double topPadding;
  final double bottomPadding;

  const SubcategoryContent({
    super.key,
    required this.subcategoryName,
    required this.subcategoryDetails,
    this.searchQuery,
    required this.presenter,
    this.initialTopicId,
    required this.topPadding,
    this.bottomPadding = 0,
  });

  @override
  Widget build(BuildContext context) {
    final settingsPresenter = locate<SettingsPresenter>();

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: settingsPresenter,
      builder: () {
        final settings = settingsPresenter.currentUiState;
        return _buildContent(
          translationFontSize: settings.translationFontSize,
          arabicFontSize: settings.arabicFontSize,
        );
      },
    );
  }

  Widget _buildContent({
    required double translationFontSize,
    required double arabicFontSize,
  }) {
    final hasTopics = subcategoryDetails.any(
      (detail) => detail.topicName?.isNotEmpty == true,
    );

    if (!hasTopics) {
      final content = subcategoryDetails.isNotEmpty
          ? subcategoryDetails.first.text ?? ''
          : '';

      return RuqyahContentDisplay(
        subcategoryName: subcategoryName,
        content: content,
        searchQuery: searchQuery,
        addPadding: true,
        topPadding: topPadding,
        bottomPadding: bottomPadding,
        translationFontSize: translationFontSize,
        arabicFontSize: arabicFontSize,
      );
    }

    return TopicBasedRuqyahContent(
      subcategoryName: subcategoryName,
      subcategoryDetails: subcategoryDetails,
      searchQuery: searchQuery,
      presenter: presenter,
      initialTopicId: initialTopicId,
      topPadding: topPadding,
      bottomPadding: bottomPadding,
      translationFontSize: translationFontSize,
      arabicFontSize: arabicFontSize,
    );
  }
}
