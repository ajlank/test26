import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/search/domain/entities/recent_search_entity.dart';
import 'package:one_ummah/features/quran/search/presentation/presenter/quran_search_presenter.dart';
import 'package:one_ummah/features/quran/search/presentation/widgets/recent_search_chip.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

/// Date group labels - hardcoded until localization is added
const String _kToday = 'Today';
const String _kYesterday = 'Yesterday';
const String _kThisWeek = 'This Week';
const String _kEarlier = 'Earlier';

/// A page that displays the search history grouped by date.
///
/// Shows recent searches organized by date (Today, Yesterday, etc.),
/// allows re-executing searches by tapping, and provides options
/// to delete individual searches or clear all history.
class SearchHistoryPage extends StatelessWidget {
  const SearchHistoryPage({super.key});

  /// Navigate to this page
  static void navigate(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const SearchHistoryPage()));
  }

  @override
  Widget build(BuildContext context) {
    return PresentableWidgetBuilder<QuranSearchPresenter>(
      presenter: locate<QuranSearchPresenter>(),
      builder: () {
        final presenter = locate<QuranSearchPresenter>();
        final state = presenter.uiState.value;
        final themeColor = context.colors;

        return Scaffold(
          appBar: CustomAppBar(
            title: 'Search History',
            actions: [
              if (state.recentSearches.isNotEmpty)
                TextButton(
                  onPressed: () => _showClearAllDialog(context, presenter),
                  child: Text(
                    'Clear All',
                    style: TextStyle(
                      color: themeColor.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
            ],
          ),
          body: state.recentSearches.isEmpty
              ? _buildEmptyState(context, themeColor)
              : _buildHistoryList(context, presenter, state),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context, dynamic themeColor) {
    final textTheme = context.textTheme;

    return Center(
      child: Padding(
        padding: paddingH12,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.history,
              size: eightyPx,
              color: themeColor.textSecondaryColor.withValues(alpha: 0.5),
            ),
            gapH16,
            Text(
              'No Search History',
              style: textTheme.titleMedium?.copyWith(
                color: themeColor.textPrimaryColor,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            gapH8,
            Text(
              'Your search history will appear here',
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

  Widget _buildHistoryList(
    BuildContext context,
    QuranSearchPresenter presenter,
    dynamic state,
  ) {
    // Group searches by date
    final groupedSearches = _groupSearchesByDate(
      state.recentSearches as List<RecentSearchEntity>,
    );

    return ListView.builder(
      padding: padding14,
      itemCount: groupedSearches.length,
      itemBuilder: (context, index) {
        final group = groupedSearches[index];
        return _buildDateGroup(context, presenter, group, index == 0);
      },
    );
  }

  Widget _buildDateGroup(
    BuildContext context,
    QuranSearchPresenter presenter,
    _SearchDateGroup group,
    bool isFirst,
  ) {
    final themeColor = context.colors;
    final textTheme = context.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Date header
        Padding(
          padding: EdgeInsets.only(
            left: fourPx,
            top: isFirst ? 0 : sixteenPx,
            bottom: twelvePx,
          ),
          child: Text(
            group.dateLabel,
            style: textTheme.titleSmall?.copyWith(
              color: themeColor.textSecondaryColor,
              fontWeight: FontWeight.w600,
              fontSize: thirteenPx,
            ),
          ),
        ),
        // Search chips
        Wrap(
          spacing: eightPx,
          runSpacing: eightPx,
          children: group.searches.map((search) {
            return RecentSearchChip(
              recentSearch: search,
              onTap: () => _onSearchTap(context, presenter, search),
              onDelete: () => _onDeleteSearch(presenter, search),
            );
          }).toList(),
        ),
      ],
    );
  }

  List<_SearchDateGroup> _groupSearchesByDate(
    List<RecentSearchEntity> searches,
  ) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final lastWeek = today.subtract(const Duration(days: 7));

    final Map<String, List<RecentSearchEntity>> groups = {};

    for (final search in searches) {
      final searchDate = DateTime(
        search.timestamp.year,
        search.timestamp.month,
        search.timestamp.day,
      );

      String label;
      if (searchDate == today) {
        label = _kToday;
      } else if (searchDate == yesterday) {
        label = _kYesterday;
      } else if (searchDate.isAfter(lastWeek)) {
        label = _kThisWeek;
      } else {
        label = _kEarlier;
      }

      groups.putIfAbsent(label, () => []).add(search);
    }

    // Return groups in order: Today, Yesterday, This Week, Earlier
    const orderedLabels = [_kToday, _kYesterday, _kThisWeek, _kEarlier];

    return orderedLabels
        .where((label) => groups.containsKey(label))
        .map(
          (label) =>
              _SearchDateGroup(dateLabel: label, searches: groups[label]!),
        )
        .toList();
  }

  void _onSearchTap(
    BuildContext context,
    QuranSearchPresenter presenter,
    RecentSearchEntity search,
  ) {
    presenter.searchWithRecentSearch(search);
    context.navigatorPop();
  }

  void _onDeleteSearch(
    QuranSearchPresenter presenter,
    RecentSearchEntity search,
  ) {
    presenter.deleteRecentSearch(search);
  }

  void _showClearAllDialog(
    BuildContext context,
    QuranSearchPresenter presenter,
  ) {
    final themeColor = context.colors;
    final l10n = context.l10n;

    showDialog(
      context: context,
      barrierColor: themeColor.dialogBarrierColor,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: themeColor.cardBgColor,
          shape: RoundedRectangleBorder(borderRadius: radius12),
          title: Text(
            'Clear Search History',
            style: TextStyle(
              color: themeColor.textPrimaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Text(
            'Are you sure you want to clear all search history?',
            style: TextStyle(color: themeColor.textSecondaryColor),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                l10n.cancel,
                style: TextStyle(color: themeColor.textSecondaryColor),
              ),
            ),
            TextButton(
              onPressed: () {
                presenter.clearRecentSearches();
                Navigator.of(dialogContext).pop();
              },
              child: Text(
                l10n.delete,
                style: TextStyle(color: themeColor.hadithDaifColor),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Helper class for grouping searches by date
class _SearchDateGroup {
  final String dateLabel;
  final List<RecentSearchEntity> searches;

  const _SearchDateGroup({required this.dateLabel, required this.searches});
}
