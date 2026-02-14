import 'package:flutter/material.dart';

import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Progress header widget showing completed/total progress text
class ProgressHeader extends StatelessWidget {
  final int completedCount;
  final int totalCount;

  const ProgressHeader({
    super.key,
    required this.completedCount,
    required this.totalCount,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final progressPercentage = totalCount > 0
        ? (completedCount / totalCount * 100).round()
        : 0;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: fourteenPx,
        vertical: tenPx,
      ),
      decoration: BoxDecoration(
        color: themeColor.primaryColor.withValues(alpha: 0.08),
        borderRadius: radius10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Progress text
          Row(
            children: [
              Icon(
                Icons.check_circle_outline,
                color: themeColor.primaryColor,
                size: twentyPx,
              ),
              gapW8,
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '$completedCount',
                      style: TextStyle(
                        color: themeColor.primaryColor,
                        fontSize: context.titleMediumFontSize,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(
                      text: '/$totalCount',
                      style: TextStyle(
                        color: themeColor.subTitleColor,
                        fontSize: context.bodyMediumFontSize,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextSpan(
                      text: ' completed',
                      style: TextStyle(
                        color: themeColor.subTitleColor,
                        fontSize: context.bodyMediumFontSize,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Percentage indicator
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: tenPx,
              vertical: fourPx,
            ),
            decoration: BoxDecoration(
              color: themeColor.primaryColor.withValues(alpha: 0.15),
              borderRadius: radius20,
            ),
            child: Text(
              '$progressPercentage%',
              style: TextStyle(
                color: themeColor.primaryColor,
                fontSize: context.labelSmallFontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
