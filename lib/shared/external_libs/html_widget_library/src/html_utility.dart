import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';

class HtmlUtility {
  static String stripHtmlTags(String htmlText) {
    return htmlText.replaceAll(RegExp(r'<[^>]*>'), '');
  }

  static String cleanHtmlContent(String htmlContent) {
    return htmlContent
        .replaceAll('<br>', '\n')
        .replaceAll('<br/>', '\n')
        .replaceAll('<br />', '\n')
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll(RegExp(r'<[^>]*>'), '');
  }

  static bool hasValidContent(String? htmlContent) {
    if (htmlContent == null || htmlContent.isEmpty) return false;
    final cleaned = cleanHtmlContent(htmlContent).trim();
    return cleaned.isNotEmpty;
  }

  static Widget createFallbackWidget({
    required BuildContext context,
    required String message,
    TextStyle? style,
    TextAlign textAlign = TextAlign.center,
    IconData? icon,
    Color? iconColor,
  }) {
    final theme = Theme.of(context);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 48.0, color: iconColor ?? Colors.grey.shade600),
          gapH16,
        ],
        Text(
          message,
          style:
              style ??
              theme.textTheme.bodyMedium?.copyWith(
                fontSize: 16.0,
                color: Colors.grey.shade600,
                fontStyle: FontStyle.italic,
              ),
          textAlign: textAlign,
        ),
      ],
    );
  }
}
