import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/tafsir_tab_widget.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

/// Widget that builds the tab bar content for tafsir sources
/// Shows download prompt when no tafsir sources available
class TafsirTabBarContentWidget extends StatelessWidget {
  const TafsirTabBarContentWidget({
    super.key,
    required this.tabController,
    required this.tafsirSources,
    required this.selectedTabIndex,
    required this.canRemoveTafsir,
    required this.tabKeys,
    required this.l10n,
    required this.onNavigateToAddTafsirSources,
    required this.onTabTap,
    required this.onCloseTab,
  });

  final TabController? tabController;
  final List<TafsirSourceModel> tafsirSources;
  final int selectedTabIndex;
  final bool canRemoveTafsir;
  final Map<int, GlobalKey> tabKeys;
  final AppLocalizations l10n;
  final VoidCallback onNavigateToAddTafsirSources;
  final void Function(int index) onTabTap;
  final void Function(int index) onCloseTab;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    // Show prompt to download tafseers if none available
    if (tabController == null || tafsirSources.isEmpty) {
      return _buildEmptyStateWidget(context, themeColor);
    }

    return TabBar(
      controller: tabController,
      isScrollable: true,
      unselectedLabelColor: Theme.of(context).textTheme.bodyMedium!.color,
      indicatorColor: themeColor.primaryColor,
      labelPadding: EdgeInsets.zero,
      tabAlignment: TabAlignment.start,
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: themeColor.primaryColor.withValues(alpha: 0.1),
      onTap: (int index) {
        // "Add More" tab is handled by its own GestureDetector
        // Only process taps on actual tafsir tabs
        if (index >= tafsirSources.length) {
          return;
        }

        onTabTap(index);
      },
      tabs: List.generate(tabController!.length, (index) {
        // Create or get GlobalKey for this tab
        tabKeys[index] ??= GlobalKey();

        if (index < tafsirSources.length) {
          return Tab(
            key: tabKeys[index],
            child: TafsirTabWidget(
              source: tafsirSources[index],
              isSelected: index == selectedTabIndex,
              showCloseButton: canRemoveTafsir,
              onClose: canRemoveTafsir ? () => onCloseTab(index) : null,
            ),
          );
        } else {
          // Add More tab - wrapped in GestureDetector to handle navigation
          // This intercepts the tap before TabBar can select this tab
          return Tab(
            key: tabKeys[index],
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onNavigateToAddTafsirSources,
              child: AddMoreTabWidget(label: l10n.addMore),
            ),
          );
        }
      }),
    );
  }

  Widget _buildEmptyStateWidget(
    BuildContext context,
    AppThemeColor themeColor,
  ) {
    return Center(
      child: InkWell(
        onTap: onNavigateToAddTafsirSources,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: twelvePx,
            vertical: tenPx,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.download_rounded,
                size: eighteenPx,
                color: themeColor.primaryColor,
              ),
              gapW8,
              Text(
                l10n.addTafsirSources,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: themeColor.primaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
