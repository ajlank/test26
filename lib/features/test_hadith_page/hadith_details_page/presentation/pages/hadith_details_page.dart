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

import '../presenters/hadith_details_presenter.dart';
import '../../data/repositories/hadith_details_repository.dart';
import '../../domain/repositories/hadith_details_repository_interface.dart';

class HadithDetailsPage extends StatefulWidget {
  const HadithDetailsPage({super.key, required this.hadithTitle});

  final String hadithTitle;

  @override
  State<HadithDetailsPage> createState() => _HadithDetailsPageState();
}

class _HadithDetailsPageState extends State<HadithDetailsPage> {
  bool _isSettingsOpen = false;
  final ScrollController _scrollController = ScrollController();
  late final HadithDetailsPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = HadithDetailsPresenter(repository: HadithDetailsRepository());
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
              body: _hadithDetailsBody(context),
              panel: DynamicSettingsDrawer(
                topPadding: kToolbarHeight + tenPx + statusBarHeight,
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

          // Custom AppBar
          Positioned(
            top: zeroPx,
            left: zeroPx,
            right: zeroPx,
            child: CustomAppBar(
              title: widget.hadithTitle,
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

  Widget _hadithDetailsBody(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).viewPadding.top;
    final appBarHeight = kToolbarHeight + statusBarHeight;
    final primaryColor = context.colors.primaryColor;
    final hadiths = _presenter.getHadiths();

    final scrollView = CustomScrollView(
      controller: _scrollController,
      slivers: [
        // Top spacing
        SliverToBoxAdapter(child: SizedBox(height: appBarHeight + tenPx)),

        // Hadith cards
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final hadith = hadiths[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: sixteenPx),
              child: ContentCardBuilder.buildHadithCard(
                context: context,
                hadith: hadith,
                config: ContentCardConfig(
                  itemId: hadith.id,
                  showArabic: true,
                  showTranslation: true,
                  showNarrator: true,
                  arabicFontSize: 24.0,
                  translationFontSize: 16.0,
                ),
                actions: ContentCardActions.empty(),
                showActions:
                    false, // Per instructions: Custom data only, avoid adding functionality
              ),
            );
          }, childCount: hadiths.length),
        ),

        // Bottom spacing
        const SliverToBoxAdapter(child: SizedBox(height: fortyPx)),
      ],
    );

    return DraggableScrollbarCustomScrollView.arrows(
      controller: _scrollController,
      backgroundColor: primaryColor,
      topOffset: appBarHeight + tenPx,
      child: scrollView,
    );
  }
}
