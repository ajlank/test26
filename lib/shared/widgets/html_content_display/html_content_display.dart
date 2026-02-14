import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/headers/content_section_header.dart';
import 'package:one_ummah/shared/external_libs/dua_positioned_scroll_bar.dart';
import 'package:one_ummah/shared/external_libs/html_widget_library/src/html_content_widget.dart';
import 'package:one_ummah/shared/external_libs/html_widget_library/src/html_theme_config.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';

/// A generic reusable widget for displaying HTML content with a section header.
/// Includes a positioned scrollbar like RuqyahContentDisplay.
/// Can be used across features: DuaInfo, Ruqyah, educational content, etc.
///
/// Example usage:
/// ```dart
/// HtmlContentDisplay(
///   headerLabel: 'Dua Info',
///   headerValue: 'দোয়ার গুরুত্ব',
///   content: '<h3>Title</h3><p>Content here...</p>',
/// )
/// ```
class HtmlContentDisplay extends StatefulWidget {
  const HtmlContentDisplay({
    super.key,
    required this.headerLabel,
    required this.headerValue,
    required this.content,
    this.topPadding = 0,
    this.bottomPadding = eightyPx,
    this.translationFontSize = fifteenPx,
    this.showHeader = true,
    this.showScrollBar = true,
    this.emptyStateBuilder,
  });

  /// Label for the section header (e.g., "Dua Info", "Section")
  final String headerLabel;

  /// Value for the section header (e.g., the title/name)
  final String headerValue;

  /// HTML content to display
  final String content;

  /// Top padding above the content
  final double topPadding;

  /// Bottom padding below the content
  final double bottomPadding;

  /// Font size for translation text
  final double translationFontSize;

  /// Whether to show the header
  final bool showHeader;

  /// Whether to show the scrollbar
  final bool showScrollBar;

  /// Custom empty state builder when content is empty
  final Widget Function(BuildContext context)? emptyStateBuilder;

  @override
  State<HtmlContentDisplay> createState() => _HtmlContentDisplayState();
}

class _HtmlContentDisplayState extends State<HtmlContentDisplay> {
  late final ItemScrollController _itemScrollController;
  final ItemPositionsListener _itemPositionsListener =
      ItemPositionsListener.create();

  @override
  void initState() {
    super.initState();
    _itemScrollController = ItemScrollController();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    // Handle empty content
    if (widget.content.trim().isEmpty) {
      if (widget.emptyStateBuilder != null) {
        return widget.emptyStateBuilder!(context);
      }
      return _buildDefaultEmptyState(context);
    }

    final theme = HtmlThemeConfig.detailsTheme.copyWith(
      baseFontSize: widget.translationFontSize,
      lineHeight: 1.6,
      textColor: colors.textPrimaryColor,
      headingColor: colors.primaryColor,
      backgroundColor: colors.cardBgColor,
    );

    final contentBody = Padding(
      padding: padding12,
      child: HtmlContentWidget(htmlContent: widget.content, themeConfig: theme),
    );

    final wrappedBody = _wrapWithCard(context, contentBody);

    final listView = ScrollablePositionedList.builder(
      padding: EdgeInsets.only(top: eightPx, bottom: widget.bottomPadding),
      itemScrollController: _itemScrollController,
      itemPositionsListener: _itemPositionsListener,
      physics: const ClampingScrollPhysics(),
      itemCount: 2,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            children: [
              SizedBox(height: widget.topPadding),
              if (widget.showHeader) ...[
                ContentSectionHeader(
                  label: widget.headerLabel,
                  value: widget.headerValue,
                  fontSizeOverride: widget.translationFontSize,
                  margin: EdgeInsets.zero,
                  enforceMinHeight: false,
                ),
                gapH12,
              ],
            ],
          );
        }
        return wrappedBody;
      },
    );

    return DuaPositionedScrollBar(
      listView: listView,
      controller: _itemScrollController,
      showScrollBar: widget.showScrollBar,
    );
  }

  Widget _buildDefaultEmptyState(BuildContext context) {
    final colors = context.colors;
    return Center(
      child: Padding(
        padding: padding20,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.info_outline,
              size: fortyEightPx,
              color: colors.subTitleColor,
            ),
            gapH12,
            Text(
              'No content available',
              style: TextStyle(
                color: colors.subTitleColor,
                fontSize: sixteenPx,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _wrapWithCard(BuildContext context, Widget child) {
    final colors = context.colors;
    final cardContent = Container(
      key: const Key('html_content_display_card'),
      margin: EdgeInsets.only(bottom: twentyPixels),
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.cardBgColor,
        borderRadius: radius12,
      ),
      child: child,
    );

    return _wrapWithResponsiveWidth(context: context, child: cardContent);
  }

  Widget _wrapWithResponsiveWidth({
    required BuildContext context,
    required Widget child,
  }) {
    return Padding(padding: paddingH12, child: child);
  }
}
