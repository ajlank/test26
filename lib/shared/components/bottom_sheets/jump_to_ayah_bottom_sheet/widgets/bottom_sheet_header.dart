import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Header widget for the bottom sheet with title and optional trailing widget.
class BottomSheetHeader extends StatelessWidget {
  const BottomSheetHeader({
    super.key,
    required this.title,
    required this.theme,
    this.trailing,
  });

  final String title;
  final ThemeData theme;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      alignment: Alignment.center,
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.cardBgColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(twentyPx),
          topRight: Radius.circular(twentyPx),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          gapH8,
          // Drag handle indicator
          Container(
            width: fortyPx,
            height: fourPx,
            decoration: BoxDecoration(
              color: colors.grey300,
              borderRadius: radius50,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: fifteenPx,
              horizontal: twentyPx,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: colors.primaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: context.headlineExtraSmallFontSize,
                    ),
                  ),
                ),
                if (trailing != null) ...[gapW10, trailing!],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
