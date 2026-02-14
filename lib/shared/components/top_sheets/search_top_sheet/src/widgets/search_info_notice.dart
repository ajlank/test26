import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// An info notice box with an icon and text.
///
/// Used in the Quran search top sheet to display search type descriptions
/// or other informational messages.
class SearchInfoNotice extends StatelessWidget {
  const SearchInfoNotice({super.key, required this.text});

  /// The notice text to display.
  final String text;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return Container(
      margin: EdgeInsets.only(top: eightPx),
      padding: padding8,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius8,
        border: Border.all(color: themeColor.borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            size: sixteenPx,
            color: themeColor.primaryColor,
          ),
          gapW8,
          Expanded(
            child: Text(
              text,
              style: textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }
}
