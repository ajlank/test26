import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/arabic_fonts.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/src/action_list_tile_widget.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/src/models/action_list_tile_theme.dart';
import 'package:one_ummah/shared/components/tabs/custom_tab_bar/custom_tab_bar.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/src/flexi_bottom_sheet_widget.dart';

/// Arabic Font Selection Bottom Sheet with tabbed categorization
/// Displays fonts in two categories: Uthmani/Madani and IndoPak/Asian
/// Similar to Quran Majeed project design
class ArabicFontSelectionBottomSheet extends StatefulWidget {
  const ArabicFontSelectionBottomSheet({super.key, required this.selectedFont});

  final ArabicFonts selectedFont;

  /// Show the bottom sheet and return selected font
  static Future<ArabicFonts?> show({
    required BuildContext context,
    required ArabicFonts selectedFont,
  }) {
    return showModalBottomSheet<ArabicFonts>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) =>
          ArabicFontSelectionBottomSheet(selectedFont: selectedFont),
    );
  }

  @override
  State<ArabicFontSelectionBottomSheet> createState() =>
      _ArabicFontSelectionBottomSheetState();
}

class _ArabicFontSelectionBottomSheetState
    extends State<ArabicFontSelectionBottomSheet>
    with TickerProviderStateMixin {
  late final TabController _tabController;

  /// Currently selected font (mutable state for preview)
  late ArabicFonts _currentSelectedFont;

  @override
  void initState() {
    super.initState();
    _currentSelectedFont = widget.selectedFont;
    final int initialTabIndex = _getInitialTabIndex();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: initialTabIndex,
    );
  }

  /// Determine initial tab based on currently selected font
  int _getInitialTabIndex() {
    if (indoPakAsianFonts.contains(widget.selectedFont)) {
      return 1;
    }
    return 0;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _handleFontSelection(ArabicFonts font) {
    setState(() => _currentSelectedFont = font);
  }

  void _handleTabSelection(int index) {
    // Select first font of the new tab if current font is not in this tab
    final fonts = index == 0 ? uthmaniMadaniFonts : indoPakAsianFonts;
    if (!fonts.contains(_currentSelectedFont)) {
      setState(() => _currentSelectedFont = fonts.first);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (!didPop) {
          Navigator.of(context).pop(_currentSelectedFont);
        }
      },
      child: FlexiBottomSheet(
        title: context.l10n.selectArabicFont,
        useDynamicHeight: true,
        backgroundColor: context.colors.cardColor,
        child: _buildContent(context),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        gapH16,

        // Tab bar
        Padding(
          padding: paddingH12,
          child: CustomTabBar(
            tabController: _tabController,
            backgroundColor: themeColor.cardBgColor,
            border: Border.all(
              color: themeColor.primaryColor20,
              // width: 0.8,
            ),
            unselectedLabelColor: themeColor.textPrimaryColor,
            selectedColor: themeColor.primaryColor10,
            labelColor: themeColor.primaryColor,
            selectedFontSize: context.bodyLargeFontSize,
            unselectedFontSize: context.bodyLargeFontSize,
            onTap: _handleTabSelection,
            tabs: [
              Tab(text: context.l10n.uthmani),
              Tab(text: context.l10n.indoPak),
            ],
          ),
        ),
        gapH16,

        // Font preview with selected font
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: fifteenPx,
            vertical: twentyPx,
          ),
          child: Text(
            'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
            textAlign: TextAlign.center,
            textDirection: TextDirection.rtl,
            style: textTheme.bodyMedium?.copyWith(
              fontFamily: _currentSelectedFont.fontFamily,
              fontSize: twentyEightPx,
              fontWeight: FontWeight.w400,
              height: twoPx,
              letterSpacing: 0,
              color: themeColor.textPrimaryColor,
            ),
          ),
        ),
        gapH16,

        // Font list with TabBarView for sliding animation
        SizedBox(
          height: 350,
          child: TabBarView(
            controller: _tabController,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _buildFontListView(uthmaniMadaniFonts),
              _buildFontListView(indoPakAsianFonts),
            ],
          ),
        ),
        gapH18,
      ],
    );
  }

  /// Builds a scrollable font list for a given list of fonts
  Widget _buildFontListView(List<ArabicFonts> fonts) {
    return ListView.builder(
      physics: const ClampingScrollPhysics(),
      itemCount: fonts.length,
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        final ArabicFonts font = fonts[index];
        final bool isSelected = font == _currentSelectedFont;

        return ActionListTile.radio(
          title: font.displayName,
          radioValue: true,
          radioGroupValue: isSelected,
          onRadioChanged: (value) {
            _handleFontSelection(font);
          },
          theme: ActionListTileTheme(
            padding: paddingH12V12,
            containerHeight: fiftyPx,
            textStyle: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: context.labelSmallFontSize,
            ),
          ),
        );
      },
    );
  }
}
