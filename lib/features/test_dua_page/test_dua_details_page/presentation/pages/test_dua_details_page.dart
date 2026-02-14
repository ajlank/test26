import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/services/content_card_builder.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/headers/content_section_header.dart';
import 'package:one_ummah/shared/components/settings_drawer/dynamic_settings_drawer.dart';
import 'package:one_ummah/shared/components/settings_items/font/arabic_font_item.dart';
import 'package:one_ummah/shared/components/settings_items/font/arabic_font_size_item.dart';
import 'package:one_ummah/shared/components/settings_items/font/translation_font_size_item.dart';
import 'package:one_ummah/shared/components/settings_items/settings_section.dart';
import 'package:one_ummah/shared/components/settings_items/theme/view_mode_item.dart';
import 'package:one_ummah/shared/components/settings_items/view/show_arabic_item.dart';
import 'package:one_ummah/shared/components/settings_items/view/show_reference_item.dart';
import 'package:one_ummah/shared/components/settings_items/view/show_translation_item.dart';
import 'package:one_ummah/shared/components/sliding_panel/body_with_sliding_panel.dart';
import 'package:one_ummah/shared/external_libs/draggable_scrollbar_custom_scroll_view.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/shared/models/content_card_config.dart';
import 'package:one_ummah/features/test_dua_page/test_dua_details_page/presentation/presenter/test_dua_details_presenter.dart';

class TestDuaDetailsPage extends StatefulWidget {
  const TestDuaDetailsPage({super.key, required this.categoryTitle});

  final String categoryTitle;

  @override
  State<TestDuaDetailsPage> createState() => _TestDuaDetailsPageState();
}

class _TestDuaDetailsPageState extends State<TestDuaDetailsPage> {
  bool _isSettingsOpen = false;
  bool _showAudioPlayer = false;
  final ScrollController _scrollController = ScrollController();
  final TestDuaDetailsPresenter _presenter = TestDuaDetailsPresenter();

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
          Positioned.fill(
            child: BodyWithSlidingPanel(
              isOpen: _isSettingsOpen,
              onClose: _toggleSettings,
              body: _duaBody(context),
              panel: DynamicSettingsDrawer(
                topPadding: kToolbarHeight + tenPx + statusBarHeight,
                sections: [
                  SettingsSection(
                    title: context.l10n.generalSettings,
                    icon: SvgPath.icSetting2,
                    items: const [
                      ShowArabicItem(),
                      ShowTranslationItem(),
                      ShowReferenceItem(),
                    ],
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
          Positioned(
            top: zeroPx,
            left: zeroPx,
            right: zeroPx,
            child: CustomAppBar(
              title: widget.categoryTitle,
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
          if (_showAudioPlayer)
            Positioned(
              left: zeroPx,
              right: zeroPx,
              bottom: zeroPx,
              child: Container(
                height: 80,
                color: theme.cardColor,
                child: Center(
                  child: Text(
                    'Audio Player Widget',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _duaBody(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).viewPadding.top;
    final appBarHeight = kToolbarHeight + statusBarHeight;
    final primaryColor = context.colors.primaryColor;
    final bottomPadding = _showAudioPlayer ? 100.0 : 0.0;
    final sampleDuas = _presenter.getSampleDuas();

    final scrollView = CustomScrollView(
      controller: _scrollController,
      slivers: [
        SliverToBoxAdapter(child: SizedBox(height: appBarHeight + tenPx)),
        SliverToBoxAdapter(
          child: ContentSectionHeader(
            label: context.l10n.section,
            value: widget.categoryTitle,
            labelColor: primaryColor,
            horizontalPadding: twelvePx,
            internalPadding: paddingH17V20,
            enforceMinHeight: false,
            margin: EdgeInsets.zero,
          ),
        ),
        SliverToBoxAdapter(child: gapH10),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final dua = sampleDuas[index];

            return Padding(
              padding: const EdgeInsets.only(bottom: sixteenPx),
              child: ContentCardBuilder.buildDuaCard(
                context: context,
                dua: dua,
                config: ContentCardConfig(
                  itemId: dua.id,
                  showArabic: true,
                  showTranslation: true,
                  showTransliteration: true,
                  showReference: true,
                  isBookmarked: false,
                  bookmarkCount: 0,
                  arabicFontSize: 24.0,
                  translationFontSize: 16.0,
                ),
                actions: ContentCardActions(
                  onCopy: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Copied: ${dua.name}')),
                    );
                  },
                  onBookmark: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Bookmarked: ${dua.name}')),
                    );
                  },
                  onPlay: () {
                    setState(() {
                      _showAudioPlayer = !_showAudioPlayer;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Playing: ${dua.name}')),
                    );
                  },
                  onShare: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Sharing: ${dua.name}')),
                    );
                  },
                  onOptions: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('More options')),
                    );
                  },
                ),
                showActions: true,
              ),
            );
          }, childCount: sampleDuas.length),
        ),
        if (_showAudioPlayer)
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    );

    return DraggableScrollbarCustomScrollView.arrows(
      controller: _scrollController,
      backgroundColor: primaryColor,
      topOffset: appBarHeight + tenPx,
      bottomOffset: bottomPadding,
      child: scrollView,
    );
  }
}
