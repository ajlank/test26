import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/shared/external_libs/html_widget_library/src/html_theme_config.dart';
import 'package:one_ummah/shared/widgets/content_card/src/base/content_card_base.dart';
import 'package:one_ummah/shared/widgets/content_card/src/models/content_card_theme.dart';

/// Content card widget specifically designed for Masayel Question content
///
/// Layout: HTML Content with Bookmark icon in top-right corner
class MasayelQuestionCard extends ContentCardBase {
  final String htmlContent;
  final double fontSize;
  final bool isBookmarked;
  final bool showBookmarkAction;
  final VoidCallback? onBookmarkPressed;
  final Color? backgroundColor;
  final Color? titleColor;

  const MasayelQuestionCard({
    super.key,
    required this.htmlContent,
    this.fontSize = 16.0,
    this.isBookmarked = false,
    this.showBookmarkAction = true,
    this.onBookmarkPressed,
    this.backgroundColor,
    this.titleColor,
    super.theme,
  });

  @override
  Widget build(BuildContext context) {
    final ContentCardTheme effectiveTheme = (theme ?? const ContentCardTheme())
        .copyWith(
          masayelQuestionBackgroundColor: backgroundColor,
          masayelQuestionTitleColor: titleColor,
        );

    return _buildMasayelQuestionLayout(context, effectiveTheme);
  }

  Widget _buildMasayelQuestionLayout(
    BuildContext context,
    ContentCardTheme effectiveTheme,
  ) {
    final ThemeData themeData = Theme.of(context);

    // Use theme color or default light cyan background
    final Color backgroundColorValue =
        effectiveTheme.masayelQuestionBackgroundColor ??
        const Color(0xFFE0F2F1);

    final Color titleColorValue =
        effectiveTheme.masayelQuestionTitleColor ?? Colors.black;

    final BoxDecoration cardDecoration = BoxDecoration(
      color: backgroundColorValue,
      borderRadius: effectiveTheme.borderRadius,
    );

    return RepaintBoundary(
      key: ValueKey('masayel_question_${htmlContent.hashCode}'),
      child: Container(
        width: double.infinity,
        decoration: cardDecoration,
        child: Stack(
          children: [
            // Ensure Stack has at least one non-positioned child for sizing
            if (htmlContent.isEmpty) const SizedBox.shrink(),
            // HTML Content
            if (htmlContent.isNotEmpty) ...[
              Padding(
                padding: padding16,
                child: _buildHtmlWidget(
                  htmlContent: htmlContent,
                  htmlThemeConfig: HtmlThemeConfig(
                    baseFontSize: fontSize,
                    lineHeight: effectiveTheme.masayelHtmlLineHeight,
                    textColor: themeData.colorScheme.onSurface,
                    headingColor: titleColorValue,
                  ),
                  textTheme: themeData.textTheme,
                ),
              ),
            ],

            // Bookmark Icon
            if (showBookmarkAction)
              Positioned(
                top: twelvePx,
                right: twelvePx,
                child: InkWell(
                  onTap: onBookmarkPressed,
                  borderRadius: radius8,
                  child: Padding(
                    padding: padding8,
                    child: Icon(
                      isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                      color: Colors.black,
                      size: twentyFourPx,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Helper method to build HTML widget using HtmlThemeConfig
  Widget _buildHtmlWidget({
    required String htmlContent,
    required HtmlThemeConfig htmlThemeConfig,
    required TextTheme textTheme,
  }) {
    return Html(
      data: htmlContent,
      style: {
        'body': Style(
          margin: Margins.zero,
          padding: HtmlPaddings.zero,
          fontSize: FontSize(htmlThemeConfig.baseFontSize),
          lineHeight: LineHeight(htmlThemeConfig.lineHeight),
          color: htmlThemeConfig.textColor,
          fontFamily: textTheme.bodyMedium?.fontFamily,
        ),
        'h1': Style(
          margin: Margins.zero,
          padding: HtmlPaddings.only(bottom: 12.0),
          fontSize: FontSize(htmlThemeConfig.baseFontSize + 8),
          fontWeight: FontWeight.w700,
          color: htmlThemeConfig.headingColor,
        ),
        'h2': Style(
          margin: Margins.zero,
          padding: HtmlPaddings.only(bottom: 10.0),
          fontSize: FontSize(htmlThemeConfig.baseFontSize + 6),
          fontWeight: FontWeight.w700,
          color: htmlThemeConfig.headingColor,
        ),
        'h3': Style(
          margin: Margins.zero,
          padding: HtmlPaddings.only(bottom: 8.0),
          fontSize: FontSize(htmlThemeConfig.baseFontSize + 2),
          fontWeight: FontWeight.w600,
          color: htmlThemeConfig.headingColor,
        ),
        'h4': Style(
          margin: Margins.zero,
          padding: HtmlPaddings.only(bottom: 8.0),
          fontSize: FontSize(htmlThemeConfig.baseFontSize + 2),
          fontWeight: FontWeight.w600,
          color: htmlThemeConfig.headingColor,
        ),
        'p': Style(
          margin: Margins.only(bottom: 12.0),
          fontSize: FontSize(htmlThemeConfig.baseFontSize),
          lineHeight: LineHeight(htmlThemeConfig.lineHeight),
          color: htmlThemeConfig.textColor,
        ),
        'div': Style(margin: Margins.zero, padding: HtmlPaddings.zero),
        'strong': Style(
          fontWeight: FontWeight.w600,
          color: htmlThemeConfig.textColor,
        ),
        'em': Style(
          fontStyle: FontStyle.italic,
          color: htmlThemeConfig.textColor,
        ),
        'ul': Style(
          margin: Margins.only(bottom: 12.0, left: 16.0),
          padding: HtmlPaddings.zero,
        ),
        'ol': Style(
          margin: Margins.only(bottom: 12.0, left: 16.0),
          padding: HtmlPaddings.zero,
        ),
        'li': Style(
          margin: Margins.only(bottom: 4.0),
          fontSize: FontSize(htmlThemeConfig.baseFontSize),
          lineHeight: LineHeight(htmlThemeConfig.lineHeight),
          color: htmlThemeConfig.textColor,
        ),
      },
    );
  }
}
