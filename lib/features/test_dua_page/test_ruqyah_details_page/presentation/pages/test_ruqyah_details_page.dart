import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_font_weight.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/headers/content_section_header.dart';
import 'package:one_ummah/shared/components/settings_drawer/dynamic_settings_drawer.dart';
import 'package:one_ummah/shared/components/settings_items/settings_section.dart';
import 'package:one_ummah/shared/components/sliding_panel/body_with_sliding_panel.dart';
import 'package:one_ummah/shared/external_libs/dua_positioned_scroll_bar.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/features/test_dua_page/test_ruqyah_details_page/domain/entities/test_ruqyah_detail_item.dart';
import 'package:one_ummah/features/test_dua_page/test_ruqyah_details_page/presentation/presenter/test_ruqyah_details_presenter.dart';

class TestRuqyahDetailsPage extends StatefulWidget {
  const TestRuqyahDetailsPage({
    super.key,
    required this.title,
    required this.subCategoryId,
  });

  final String title;
  final int subCategoryId;

  @override
  State<TestRuqyahDetailsPage> createState() => _TestRuqyahDetailsPageState();
}

class _TestRuqyahDetailsPageState extends State<TestRuqyahDetailsPage> {
  late final ItemScrollController _itemScrollController;
  final ItemPositionsListener _positionsListener =
      ItemPositionsListener.create();
  bool _isSettingsOpen = false;
  final TestRuqyahDetailsPresenter _presenter = TestRuqyahDetailsPresenter();

  List<TestRuqyahDetailItem> get _details =>
      _presenter.getDetails(widget.subCategoryId);

  @override
  void initState() {
    super.initState();
    _itemScrollController = ItemScrollController();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusBarHeight = MediaQuery.of(context).viewPadding.top;
    final topPadding = kToolbarHeight + tenPx + statusBarHeight;
    final bottomPadding = twentyPx + MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          Positioned.fill(
            child: BodyWithSlidingPanel(
              isOpen: _isSettingsOpen,
              onClose: _toggleSettings,
              body: _buildBody(context, topPadding, bottomPadding),
              panel: DynamicSettingsDrawer(
                topPadding: topPadding,
                sections: _settingsSections(),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: CustomAppBar(
              title: widget.title,
              actions: [
                IconButton(
                  onPressed: _toggleSettings,
                  icon: SvgImage(
                    SvgPath.icSetting,
                    color: context.colors.textPrimaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    double topPadding,
    double bottomPadding,
  ) {
    final theme = Theme.of(context);
    final details = _details;

    if (details.isEmpty) {
      return Padding(
        padding: EdgeInsets.only(top: topPadding),
        child: Center(
          child: Text(
            'No ruqyah content found',
            style: theme.textTheme.bodyMedium,
          ),
        ),
      );
    }

    final topicEntries = _buildTopicEntries(details);
    final itemCount = topicEntries.length + 1;

    final listView = ScrollablePositionedList.builder(
      padding: EdgeInsets.only(top: eightPx, bottom: bottomPadding),
      itemCount: itemCount,
      itemScrollController: _itemScrollController,
      itemPositionsListener: _positionsListener,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            children: [
              SizedBox(height: topPadding),
              ContentSectionHeader(
                label: 'Section',
                value: widget.title,
                fontSizeOverride: context.bodyMediumFontSize,
                margin: EdgeInsets.zero,
              ),
              gapH12,
            ],
          );
        }

        final topicEntry = topicEntries[index - 1];
        return _buildTopicCard(context, topicEntry.key, topicEntry.value);
      },
    );

    return DuaPositionedScrollBar(
      listView: listView,
      controller: _itemScrollController,
      showScrollBar: itemCount > 1,
      useSmoothScrolling: true,
    );
  }

  List<MapEntry<String, List<TestRuqyahDetailItem>>> _buildTopicEntries(
    List<TestRuqyahDetailItem> details,
  ) {
    final grouped = <String, List<TestRuqyahDetailItem>>{};
    for (final item in details) {
      grouped.putIfAbsent(item.topic, () => []).add(item);
    }
    return grouped.entries.toList(growable: false);
  }

  Widget _buildTopicCard(
    BuildContext context,
    String topic,
    List<TestRuqyahDetailItem> items,
  ) {
    final theme = Theme.of(context);
    final colors = context.colors;

    return Padding(
      padding: const EdgeInsets.fromLTRB(twelvePx, 0, twelvePx, tenPx),
      child: Container(
        decoration: BoxDecoration(
          color: colors.cardBgColor,
          borderRadius: radius12,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: fifteenPx,
                right: fifteenPx,
                top: fifteenPx,
              ),
              child: Text(
                'Topic: $topic',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontSize: context.bodyMediumFontSize + twoPx,
                  fontWeight: context.semiBoldFontWeight,
                  color: colors.titleColor,
                ),
              ),
            ),
            gapH12,
            for (final item in items) _buildDetailItem(context, item),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(BuildContext context, TestRuqyahDetailItem item) {
    final theme = Theme.of(context);
    final colors = context.colors;

    return Padding(
      padding: const EdgeInsets.only(
        left: fifteenPx,
        right: fifteenPx,
        bottom: twentyPx,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.arabic,
            textAlign: TextAlign.right,
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: context.titleMediumFontSize,
              fontWeight: context.mediumFontWeight,
              color: colors.textPrimaryColor,
              height: 1.6,
            ),
          ),
          gapH8,
          Text(
            '${item.translation}\n(${item.reference})',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: context.bodyMediumFontSize,
              fontWeight: context.regularFontWeight,
              color: colors.textPrimaryColor,
              height: 1.6,
            ),
          ),
          const SizedBox.shrink(),
        ],
      ),
    );
  }

  List<SettingsSection> _settingsSections() {
    return [
      SettingsSection(
        title: 'View Settings',
        icon: SvgPath.icViews,
        initiallyExpanded: true,
        items: const [
          _StaticSettingItem(title: 'Show Arabic', value: 'Enabled'),
          _StaticSettingItem(title: 'Show Translation', value: 'Enabled'),
          _StaticSettingItem(title: 'Show Reference', value: 'Enabled'),
        ],
      ),
      SettingsSection(
        title: 'Font Settings',
        icon: SvgPath.icFont,
        items: const [
          _StaticSettingItem(title: 'Arabic Font Size', value: 'Large'),
          _StaticSettingItem(title: 'Translation Font Size', value: 'Medium'),
        ],
      ),
    ];
  }

  void _toggleSettings() {
    setState(() {
      _isSettingsOpen = !_isSettingsOpen;
    });
  }
}

class _StaticSettingItem extends StatelessWidget {
  const _StaticSettingItem({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: tenPx, vertical: tenPx),
      decoration: BoxDecoration(
        color: colors.cardBgColor,
        borderRadius: radius8,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: context.bodyMediumFontSize,
                fontWeight: context.mediumFontWeight,
                color: colors.textPrimaryColor,
              ),
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: context.bodySmallFontSize,
              color: colors.primaryColor,
              fontWeight: context.semiBoldFontWeight,
            ),
          ),
        ],
      ),
    );
  }
}
