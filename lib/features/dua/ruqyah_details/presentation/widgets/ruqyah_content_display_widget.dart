import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/headers/content_section_header.dart';
import 'package:one_ummah/shared/external_libs/dua_positioned_scroll_bar.dart';
import 'package:one_ummah/shared/external_libs/html_widget_library/src/html_content_widget.dart';
import 'package:one_ummah/shared/external_libs/html_widget_library/src/html_theme_config.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';

class RuqyahContentDisplay extends StatefulWidget {
  final String subcategoryName;
  final String content;
  final String? searchQuery;
  final bool addPadding;
  final double topPadding;
  final double bottomPadding;
  final double translationFontSize;
  final double arabicFontSize;

  const RuqyahContentDisplay({
    super.key,
    required this.subcategoryName,
    required this.content,
    this.searchQuery,
    this.addPadding = false,
    this.topPadding = 0,
    this.bottomPadding = 0,
    required this.translationFontSize,
    required this.arabicFontSize,
  });

  @override
  State<RuqyahContentDisplay> createState() => _RuqyahContentDisplayState();
}

class _RuqyahContentDisplayState extends State<RuqyahContentDisplay> {
  late final ItemScrollController _itemScrollController;
  final ItemPositionsListener _itemPositionsListener =
      ItemPositionsListener.create();

  @override
  void initState() {
    super.initState();
    _itemScrollController = ItemScrollController();
  }

  @override
  void didUpdateWidget(covariant RuqyahContentDisplay oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget _wrapWithCard(BuildContext context, Widget child) {
    final colors = context.colors;
    final cardContent = Container(
      key: const Key('ruqyah_details_content_card'),
      margin: EdgeInsets.only(bottom: twentyPx),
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

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = AppLocalizations.of(context)!;

    final theme = HtmlThemeConfig(
      baseFontSize: widget.translationFontSize,
      lineHeight: 1.6,
      textColor: colors.textPrimaryColor,
      headingColor: colors.titleColor,
    );

    final contentBody = Padding(
      padding: padding16,
      child: HtmlContentWidget(htmlContent: widget.content, themeConfig: theme),
    );

    final paddedBody = widget.addPadding
        ? Padding(padding: padding16, child: contentBody)
        : contentBody;

    final wrappedBody = _wrapWithCard(context, paddedBody);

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
              ContentSectionHeader(
                label: locale.section,
                value: widget.subcategoryName,
                fontSizeOverride: widget.translationFontSize,
                margin: EdgeInsets.zero,
              ),
              gapH12,
            ],
          );
        }
        return wrappedBody;
      },
    );

    return DuaPositionedScrollBar(
      listView: listView,
      controller: _itemScrollController,
      showScrollBar: true,
      useSmoothScrolling: true,
    );
  }
}
