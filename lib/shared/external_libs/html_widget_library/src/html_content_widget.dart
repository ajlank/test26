import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:one_ummah/shared/external_libs/html_widget_library/src/html_theme_config.dart';

/// A reusable widget for rendering HTML content with consistent styling.
///
/// Uses [HtmlThemeConfig] for theming and [flutter_html] for rendering.
class HtmlContentWidget extends StatelessWidget {
  const HtmlContentWidget({
    super.key,
    required this.htmlContent,
    this.themeConfig,
  });

  final String htmlContent;
  final HtmlThemeConfig? themeConfig;

  String _preprocessHtml(String content) {
    if (content.contains('<p>') || content.contains('<br')) {
      return content;
    }
    return content.replaceAll('\n\n', '</p><p>').replaceAll('\n', '<br>');
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final HtmlThemeConfig config = themeConfig ?? HtmlThemeConfig.defaultTheme;
    final processedContent = _preprocessHtml(htmlContent);

    return Html(
      data: processedContent,
      style: {
        'body': Style(
          margin: Margins.zero,
          padding: HtmlPaddings.zero,
          fontSize: FontSize(config.baseFontSize),
          lineHeight: LineHeight(config.lineHeight),
          color: config.textColor,
          fontFamily: textTheme.bodyMedium?.fontFamily,
        ),
        'h1': Style(
          margin: Margins.zero,
          padding: HtmlPaddings.only(bottom: 12.0),
          fontSize: FontSize(config.baseFontSize + 8),
          fontWeight: FontWeight.w700,
          color: config.headingColor,
        ),
        'h2': Style(
          margin: Margins.zero,
          padding: HtmlPaddings.only(bottom: 10.0),
          fontSize: FontSize(config.baseFontSize + 6),
          fontWeight: FontWeight.w700,
          color: config.headingColor,
        ),
        'h3': Style(
          margin: Margins.zero,
          padding: HtmlPaddings.only(bottom: 12.0),
          fontSize: FontSize(config.baseFontSize + 4),
          fontWeight: FontWeight.w700,
          color: config.headingColor,
        ),
        'h4': Style(
          margin: Margins.zero,
          padding: HtmlPaddings.only(bottom: 8.0, top: 8.0),
          fontSize: FontSize(config.baseFontSize + 2),
          fontWeight: FontWeight.w600,
          color: config.headingColor,
        ),
        'p': Style(
          margin: Margins.only(bottom: 12.0),
          fontSize: FontSize(config.baseFontSize),
          lineHeight: LineHeight(config.lineHeight),
          color: config.textColor,
        ),
        'div': Style(margin: Margins.zero, padding: HtmlPaddings.zero),
        'strong': Style(fontWeight: FontWeight.w600, color: config.textColor),
        'em': Style(fontStyle: FontStyle.italic, color: config.textColor),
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
          fontSize: FontSize(config.baseFontSize),
          lineHeight: LineHeight(config.lineHeight),
          color: config.textColor,
        ),
        'br': Style(display: Display.block, margin: Margins.only(bottom: 8.0)),
      },
    );
  }
}
