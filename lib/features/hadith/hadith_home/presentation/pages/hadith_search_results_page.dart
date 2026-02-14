import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/pages/hadith_list_page.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_search_result_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/search_type_enum.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/presenter/hadith_search_results_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/presenter/hadith_search_results_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/widgets/hadith_search_result_item.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_language_service.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Page that displays hadith search results.
///
/// Shows:
/// - Header with result count (e.g., "123 results found")
/// - ListView of HadithSearchResultItem widgets
/// - Empty state when no results
/// - Loading shimmer while searching
///
/// Uses the PresentableWidgetBuilder pattern consistent with other pages.
class HadithSearchResultsPage extends StatefulWidget {
  const HadithSearchResultsPage({
    super.key,
    required this.searchQuery,
    this.selectedBooks,
    this.searchType = HadithSearchType.normal,
  });

  /// The search query to execute
  final String searchQuery;

  /// Optional list of book IDs to search in.
  /// If null or empty, searches all downloaded books.
  final List<int>? selectedBooks;

  /// The type of search to perform
  final HadithSearchType searchType;

  @override
  State<HadithSearchResultsPage> createState() =>
      _HadithSearchResultsPageState();
}

class _HadithSearchResultsPageState extends State<HadithSearchResultsPage> {
  late final HadithSearchResultsPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = locate<HadithSearchResultsPresenter>();
  }

  @override
  void dispose() {
    dislocate<HadithSearchResultsPresenter>();
    super.dispose();
  }

  /// Navigate to hadith details when a result is tapped
  Future<void> _navigateToHadithDetails(
    BuildContext context,
    HadithSearchResultEntity result,
  ) async {
    try {
      // Get chapter for the hadith
      final repository = locate<HadithRepository>();
      final HadithChapterEntity? chapter = await repository.getChapterById(
        result.book.bookName,
        result.hadith.chapterId,
      );

      if (chapter == null || !context.mounted) return;

      // Navigate to hadith list page scrolled to the specific hadith
      context.navigatorPush(
        HadithListPage(
          book: result.book,
          chapter: chapter,
          scrollToHadithId: result.hadith.hadithId,
        ),
      );
    } catch (_) {
      // Silently fail navigation
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final AppLocalizations l10n = context.l10n;

    return PresentableWidgetBuilder<HadithSearchResultsPresenter>(
      presenter: _presenter,
      onInit: () => _presenter.initWithParams(
        searchQuery: widget.searchQuery,
        selectedBookIds: widget.selectedBooks,
        searchType: widget.searchType,
      ),
      builder: () {
        final HadithSearchResultsUiState uiState = _presenter.currentUiState;

        return Scaffold(
          appBar: CustomAppBar(
            title: l10n.hadithSearch,
            subTitle: widget.searchQuery,
          ),
          body: _buildBody(context, uiState, themeColor, l10n),
        );
      },
    );
  }

  /// Build the main body content based on current state
  Widget _buildBody(
    BuildContext context,
    HadithSearchResultsUiState uiState,
    AppThemeColor themeColor,
    AppLocalizations l10n,
  ) {
    // Loading state
    if (uiState.isLoading) {
      return const _SearchResultsShimmer();
    }

    // Empty state
    if (uiState.results.isEmpty) {
      return _buildEmptyState(context, themeColor, l10n);
    }

    // Results list
    return _buildResultsList(context, uiState, themeColor, l10n);
  }

  /// Build the empty state widget
  Widget _buildEmptyState(
    BuildContext context,
    AppThemeColor themeColor,
    AppLocalizations l10n,
  ) {
    final ThemeData theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: padding20,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: sixtyPx,
              color: themeColor.textSecondaryColor,
            ),
            gapH16,
            Text(
              l10n.noResultsFound,
              style: theme.textTheme.titleMedium?.copyWith(
                color: themeColor.titleColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            gapH8,
            Text(
              _getEmptyStateMessage(l10n),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: themeColor.textSecondaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Get the appropriate empty state message
  String _getEmptyStateMessage(AppLocalizations l10n) {
    return 'Try different keywords or check your spelling.';
  }

  /// Build the results list with header
  Widget _buildResultsList(
    BuildContext context,
    HadithSearchResultsUiState uiState,
    AppThemeColor themeColor,
    AppLocalizations l10n,
  ) {
    final ThemeData theme = Theme.of(context);
    final String languageCode = locate<HadithLanguageService>()
        .getLanguageCode();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Results count header
        Padding(
          padding: EdgeInsets.fromLTRB(
            twelvePx,
            twelvePx,
            twelvePx,
            eightPx,
          ),
          child: Text(
            _getResultsCountText(uiState.results.length, l10n),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: themeColor.textSecondaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        // Results list
        Expanded(
          child: ListView.builder(
            padding: paddingH12,
            itemCount: uiState.results.length,
            itemBuilder: (context, index) {
              final HadithSearchResultEntity result = uiState.results[index];

              return HadithSearchResultItem(
                result: result,
                searchQuery: widget.searchQuery,
                languageCode: languageCode,
                onTap: () => _navigateToHadithDetails(context, result),
              );
            },
          ),
        ),
      ],
    );
  }

  /// Get the results count text (e.g., "123 results found")
  String _getResultsCountText(int count, AppLocalizations l10n) {
    if (count == 1) {
      return '1 result found';
    }
    return '$count results found';
  }
}

/// Shimmer loading state for search results
class _SearchResultsShimmer extends StatelessWidget {
  const _SearchResultsShimmer();

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Skeletonizer(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: paddingH12,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            gapH16,
            // Results count placeholder
            Container(
              width: oneHundredFortyPx,
              height: sixteenPx,
              decoration: BoxDecoration(
                color: themeColor.iconShadeColor,
                borderRadius: radius4,
              ),
            ),
            gapH16,
            // Result cards shimmer
            _buildResultCardShimmer(themeColor),
            gapH12,
            _buildResultCardShimmer(themeColor),
            gapH12,
            _buildResultCardShimmer(themeColor),
            gapH12,
            _buildResultCardShimmer(themeColor, isLast: true),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCardShimmer(
    AppThemeColor themeColor, {
    bool isLast = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
        border: Border.all(color: themeColor.primaryColor10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header shimmer
          Padding(
            padding: padding12,
            child: Row(
              children: [
                // Hexagon avatar
                Container(
                  width: fortyPx,
                  height: fortyPx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: radius8,
                  ),
                ),
                gapW12,
                // Book name and hadith number
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: oneHundredPx,
                        height: fourteenPx,
                        decoration: BoxDecoration(
                          color: themeColor.iconShadeColor,
                          borderRadius: radius4,
                        ),
                      ),
                      gapH4,
                      Container(
                        width: sixtyPx,
                        height: twelvePx,
                        decoration: BoxDecoration(
                          color: themeColor.iconShadeColor,
                          borderRadius: radius4,
                        ),
                      ),
                    ],
                  ),
                ),
                // Grade badge
                Container(
                  width: fiftyPx,
                  height: twentyFourPx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: radius4,
                  ),
                ),
              ],
            ),
          ),
          // Divider
          Divider(height: onePx, color: themeColor.primaryColor10),
          // Content shimmer
          Padding(
            padding: padding12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Narrator
                Container(
                  width: oneHundredFortyPx,
                  height: twelvePx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: radius4,
                  ),
                ),
                gapH8,
                // Content lines
                Container(
                  width: double.infinity,
                  height: fourteenPx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: radius4,
                  ),
                ),
                gapH6,
                Container(
                  width: double.infinity,
                  height: fourteenPx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: radius4,
                  ),
                ),
                if (!isLast) ...[
                  gapH6,
                  Container(
                    width: oneHundredFortyPx,
                    height: fourteenPx,
                    decoration: BoxDecoration(
                      color: themeColor.iconShadeColor,
                      borderRadius: radius4,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
