import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/pages/quran_details_page.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'package:one_ummah/features/quran/search/domain/entities/search_result_entity.dart';
import 'package:one_ummah/features/quran/search/presentation/presenter/quran_search_presenter.dart';
import 'package:one_ummah/features/quran/search/presentation/widgets/search_result_item.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

/// A page that displays search results for Quran search.
///
/// Shows a list of search results with highlighted matching text,
/// allows navigation to specific ayahs, and displays an empty state
/// when no results are found.
class SearchResultPage extends StatelessWidget {
  const SearchResultPage({super.key});

  /// Navigate to this page
  static void navigate(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const SearchResultPage()));
  }

  @override
  Widget build(BuildContext context) {
    return PresentableWidgetBuilder<QuranSearchPresenter>(
      presenter: locate<QuranSearchPresenter>(),
      builder: () {
        final presenter = locate<QuranSearchPresenter>();
        final state = presenter.uiState.value;
        final themeColor = context.colors;
        final l10n = context.l10n;

        return Scaffold(
          appBar: CustomAppBar(title: l10n.quranSearch),
          body: state.isSearching
              ? _buildLoadingState(themeColor)
              : state.hasNoResults
              ? _buildEmptyState(context, themeColor)
              : _buildResultsList(context, presenter, state),
        );
      },
    );
  }

  Widget _buildLoadingState(dynamic themeColor) {
    return Center(
      child: CircularProgressIndicator(color: themeColor.primaryColor),
    );
  }

  Widget _buildEmptyState(BuildContext context, dynamic themeColor) {
    final textTheme = context.textTheme;
    final l10n = context.l10n;

    return Center(
      child: Padding(
        padding: paddingH12,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: eightyPx,
              color: themeColor.textSecondaryColor.withValues(alpha: 0.5),
            ),
            gapH16,
            Text(
              l10n.noResultsFound,
              style: textTheme.titleMedium?.copyWith(
                color: themeColor.textPrimaryColor,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            gapH8,
            Text(
              'Try different keywords',
              style: textTheme.bodyMedium?.copyWith(
                color: themeColor.textSecondaryColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultsList(
    BuildContext context,
    QuranSearchPresenter presenter,
    dynamic state,
  ) {
    final themeColor = context.colors;
    final textTheme = context.textTheme;

    return ListView.separated(
      padding: padding14,
      itemCount: state.searchResults.length,
      separatorBuilder: (BuildContext context, int index) => gapH12,
      itemBuilder: (context, index) {
        final SearchResultEntity result = state.searchResults[index];
        return SearchResultItem(
          result: result,
          highlightedText: presenter.getHighlightedText(
            result.matchedText,
            normalStyle: textTheme.bodyMedium?.copyWith(
              color: themeColor.textSecondaryColor,
              fontSize: thirteenPx,
              height: 1.5,
            ),
            highlightStyle: textTheme.bodyMedium?.copyWith(
              color: themeColor.primaryColor,
              fontSize: thirteenPx,
              fontWeight: FontWeight.w600,
              backgroundColor: themeColor.primaryColor10,
              height: 1.5,
            ),
          ),
          onTap: () => _navigateToAyah(context, result),
        );
      },
    );
  }

  void _navigateToAyah(BuildContext context, SearchResultEntity result) {
    // Get the surah entity from the repository
    final surahRepository = locate<SurahRepository>();
    final surah = surahRepository.getSurahBySerialSync(result.surahId);

    if (surah == null) {
      context.showSnackBar('Unable to load surah');
      return;
    }

    context.navigatorPush(
      QuranDetailsPage(surah: surah, initialAyahNumber: result.ayahId),
    );
  }
}
