import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/tabs/custom_tab_bar/src/custom_tab_bar_widget.dart';

/// View mode selector widget with List View/Slide View options
/// Uses CustomTabBar for consistency with other tab selectors in the app
class ViewModeSelector extends StatefulWidget {
  const ViewModeSelector({
    super.key,
    required this.isVerticalMode,
    required this.onModeChanged,
  });

  final bool isVerticalMode;
  final ValueChanged<bool> onModeChanged;

  @override
  State<ViewModeSelector> createState() => _ViewModeSelectorState();
}

class _ViewModeSelectorState extends State<ViewModeSelector>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.isVerticalMode ? 0 : 1,
    );
  }

  @override
  void didUpdateWidget(ViewModeSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Sync TabController with external state changes
    final int expectedIndex = widget.isVerticalMode ? 0 : 1;
    if (_tabController.index != expectedIndex) {
      _tabController.animateTo(expectedIndex);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onTabChanged(int index) {
    final bool isVertical = index == 0;
    widget.onModeChanged(isVertical);
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final AppLocalizations l10n = context.l10n;

    return CustomTabBar(
      tabController: _tabController,
      onTap: _onTabChanged,
      height: fiftyPx,
      borderRadius: twelvePx,
      indicatorBorderRadius: tenPx,
      indicatorPadding: padding2,
      backgroundColor: themeColor.primaryColor.withValues(alpha: 0.1),
      selectedColor: themeColor.primaryColor,
      labelColor: Colors.white,
      unselectedLabelColor: themeColor.textPrimaryColor,
      selectedFontSize: fourteenPx,
      unselectedFontSize: fourteenPx,
      tabs: [
        Tab(
          icon: Icon(Icons.view_agenda_outlined, size: twentyPx),
          text: l10n.listView,
          iconMargin: EdgeInsets.zero,
        ),
        Tab(
          icon: Icon(Icons.view_carousel_outlined, size: twentyPx),
          text: l10n.slideView,
          iconMargin: EdgeInsets.zero,
        ),
      ],
    );
  }
}
