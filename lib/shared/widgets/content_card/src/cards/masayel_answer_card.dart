import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/html_widget_library/src/html_theme_config.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/shared/widgets/content_card/src/base/content_card_base.dart';
import 'package:one_ummah/shared/widgets/content_card/src/models/content_card_theme.dart';

/// Content card widget specifically designed for Masayel Answer content
///
/// Layout: HTML Content with Copy/Share actions at bottom
class MasayelAnswerCard extends ContentCardBase {
  final String htmlContent;
  final double fontSize;
  final bool showShareAction;
  final VoidCallback? onCopyPressed;
  final VoidCallback? onSharePressed;
  final VoidCallback? onFacebookSharePressed;
  final VoidCallback? onLinkedInSharePressed;
  final VoidCallback? onTwitterSharePressed;
  final Color? backgroundColor;
  final Color? titleColor;

  const MasayelAnswerCard({
    super.key,
    required this.htmlContent,
    this.fontSize = 16.0,
    this.showShareAction = true,
    this.onCopyPressed,
    this.onSharePressed,
    this.onFacebookSharePressed,
    this.onLinkedInSharePressed,
    this.onTwitterSharePressed,
    this.backgroundColor,
    this.titleColor,
    super.theme,
  });

  @override
  Widget build(BuildContext context) {
    final ContentCardTheme effectiveTheme = (theme ?? const ContentCardTheme())
        .copyWith(
          backgroundColor: backgroundColor,
          masayelAnswerTitleColor: titleColor,
        );

    return _buildMasayelAnswerLayout(context, effectiveTheme);
  }

  Widget _buildMasayelAnswerLayout(
    BuildContext context,
    ContentCardTheme effectiveTheme,
  ) {
    final ThemeData themeData = Theme.of(context);
    final TextTheme textTheme = themeData.textTheme;

    final Color titleColorValue =
        effectiveTheme.masayelAnswerTitleColor ?? Colors.black;

    final Color calculatedBackgroundColor =
        effectiveTheme.backgroundColor ?? context.colors.cardColor;

    final BoxDecoration cardDecoration = BoxDecoration(
      color: calculatedBackgroundColor,
      borderRadius: effectiveTheme.borderRadius,
    );

    return RepaintBoundary(
      key: ValueKey('masayel_answer_${htmlContent.hashCode}'),
      child: Container(
        width: double.infinity,
        decoration: cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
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
                  textTheme: textTheme,
                ),
              ),
            ],

            // Divider before Social Share Section
            if (showShareAction)
              Padding(
                padding: paddingH12,
                child: Divider(
                  height: onePx,
                  thickness: onePx,
                  color: context.colors.grey300,
                ),
              ),

            // Social Share Section
            if (showShareAction)
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: twelvePx,
                  vertical: twelvePx,
                ),
                child: Row(
                  children: [
                    // "Share On:" label
                    Text(
                      'Share On:',
                      style: textTheme.bodyMedium?.copyWith(
                        color: themeData.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    gapW12,
                    // Facebook Icon
                    GestureDetector(
                      onTap: onFacebookSharePressed,
                      child: SvgImage(
                        SvgPath.icFacebook,
                        width: twentyFourPx,
                        height: twentyFourPx,
                      ),
                    ),
                    gapW8,
                    // LinkedIn Icon
                    GestureDetector(
                      onTap: onLinkedInSharePressed,
                      child: SvgImage(
                        SvgPath.icLinkedin,
                        width: twentyFourPx,
                        height: twentyFourPx,
                      ),
                    ),
                    gapW8,
                    // Twitter Icon
                    GestureDetector(
                      onTap: onTwitterSharePressed,
                      child: SvgImage(
                        SvgPath.icTwitter,
                        width: twentyFourPx,
                        height: twentyFourPx,
                      ),
                    ),
                  ],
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
