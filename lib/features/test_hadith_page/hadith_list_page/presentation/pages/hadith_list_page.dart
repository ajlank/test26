import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/services/content_card_builder.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/settings_drawer/dynamic_settings_drawer.dart';
import 'package:one_ummah/shared/components/settings_items/font/arabic_font_item.dart';
import 'package:one_ummah/shared/components/settings_items/font/arabic_font_size_item.dart';
import 'package:one_ummah/shared/components/settings_items/font/translation_font_size_item.dart';
import 'package:one_ummah/shared/components/settings_items/settings_section.dart';
import 'package:one_ummah/shared/components/settings_items/theme/view_mode_item.dart';
import 'package:one_ummah/shared/components/settings_items/view/show_arabic_item.dart';
import 'package:one_ummah/shared/components/settings_items/view/show_translation_item.dart';
import 'package:one_ummah/shared/components/sliding_panel/body_with_sliding_panel.dart';
import 'package:one_ummah/shared/external_libs/draggable_scrollbar_custom_scroll_view.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/shared/models/content_card_config.dart';

import '../presenters/hadith_list_presenter.dart';
import '../../data/repositories/hadith_list_repository.dart';
import '../../domain/repositories/hadith_list_repository_interface.dart';

/// Hadith List Page - Displays a list of hadiths with custom data
/// Uses BodyWithSlidingPanel, DynamicSettingsDrawer, and CustomAppBar
class HadithListPage extends StatefulWidget {
  const HadithListPage({super.key, required this.sectionTitle});

  final String sectionTitle;

  @override
  State<HadithListPage> createState() => _HadithListPageState();
}

class _HadithListPageState extends State<HadithListPage> {
  bool _isSettingsOpen = false;
  final ScrollController _scrollController = ScrollController();
  late final HadithListPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = HadithListPresenter(repository: HadithListRepository());
  }

  void _toggleSettings() {
    setState(() {
      _isSettingsOpen = !_isSettingsOpen;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusBarHeight = MediaQuery.of(context).viewPadding.top;

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          // Main content with sliding panel for settings
          Positioned.fill(
            child: BodyWithSlidingPanel(
              isOpen: _isSettingsOpen,
              onClose: _toggleSettings,
              body: _hadithListBody(context),
              panel: DynamicSettingsDrawer(
                topPadding: 64.0 + tenPx + statusBarHeight,
                sections: [
                  SettingsSection(
                    title: context.l10n.generalSettings,
                    icon: SvgPath.icSetting2,
                    items: const [ShowArabicItem(), ShowTranslationItem()],
                  ),
                  SettingsSection(
                    title: context.l10n.fontSettings,
                    icon: SvgPath.icFont,
                    items: const [
                      ArabicFontSizeItem(),
                      TranslationFontSizeItem(),
                      ArabicFontItem(),
                    ],
                  ),
                  SettingsSection(
                    title: context.l10n.themeSettings,
                    icon: SvgPath.icAppearance,
                    items: const [ViewModeItem()],
                  ),
                ],
              ),
            ),
          ),

          // Custom AppBar at the top
          Positioned(
            top: zeroPx,
            left: zeroPx,
            right: zeroPx,
            child: CustomAppBar(
              title: 'Sahih Bukhari',
              subTitle: widget.sectionTitle,
              centerTitle: true,
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: eightPx),
                  child: IconButton(
                    icon: SvgImage(
                      SvgPath.icSettingsDeactive,
                      color: AppColor.black,
                    ),
                    tooltip: 'Settings',
                    onPressed: _toggleSettings,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the body of the hadith list
  Widget _hadithListBody(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).viewPadding.top;
    final appBarHeight = 64.0 + statusBarHeight;
    final hadiths = _presenter.getHadiths();

    final scrollView = CustomScrollView(
      controller: _scrollController,
      slivers: [
        // Top spacing to account for the transparent AppBar
        SliverToBoxAdapter(child: SizedBox(height: appBarHeight + tenPx)),

        // Content items
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final hadith = hadiths[index];
            final bool isLast = index == hadiths.length - 1;

            return Padding(
              padding: EdgeInsets.only(bottom: isLast ? zeroPx : tenPx),
              child: ContentCardBuilder.buildHadithDetailCard(
                context: context,
                hadith: hadith,
                config: ContentCardConfig(
                  itemId: hadith.hadithId,
                  showArabic: true,
                  showTranslation: true,
                  showNarrator: true,
                  showTashkeel: true,
                  arabicFontSize: 24.0,
                  translationFontSize: 16.0,
                ),
                actions: ContentCardActions.empty(),
                showActions: false,
              ),
            );
          }, childCount: hadiths.length),
        ),

        // Bottom spacing for better visual experience
        const SliverToBoxAdapter(child: SizedBox(height: fortyPx)),
      ],
    );

    // Using DraggableScrollbar for smooth navigation in long lists
    return DraggableScrollbarCustomScrollView.arrows(
      controller: _scrollController,
      backgroundColor: context.colors.primaryColor,
      topOffset: appBarHeight + tenPx,
      child: scrollView,
    );
  }
}
