import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/features/tasbih/domain/entities/tasbih_category.dart';

class TasbihCategoryCard extends StatelessWidget {
  final TasbihCategory category;
  final String title;
  final String meaning;
  final VoidCallback onTap;

  const TasbihCategoryCard({
    super.key,
    required this.category,
    required this.title,
    required this.meaning,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: twelvePx),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(sixteenPx),
          boxShadow: [
            BoxShadow(
              color: AppColor.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(sixteenPx),
          child: Row(
            children: [
              // Color indicator
              Container(
                width: fourPx,
                height: sixtyPx,
                decoration: BoxDecoration(
                  color: category.color,
                  borderRadius: BorderRadius.circular(twoPx),
                ),
              ),
              gapW14,
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Arabic text
                    Text(
                      category.arabicText,
                      style: TextStyle(
                        fontSize: context.headlineMediumFontSize,
                        fontWeight: FontWeight.w600,
                        color: AppColor.textPrimaryColorLight,
                      ),
                    ),
                    gapH4,
                    // Title
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: context.bodyMediumFontSize,
                        fontWeight: FontWeight.w500,
                        color: category.color,
                      ),
                    ),
                    gapH2,
                    // Meaning
                    Text(
                      meaning,
                      style: TextStyle(
                        fontSize: context.labelSmallFontSize,
                        color: AppColor.textSecondaryColorLight,
                      ),
                    ),
                  ],
                ),
              ),
              // Arrow icon
              Container(
                padding: const EdgeInsets.all(eightPx),
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(eightPx),
                ),
                child: Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: sixteenPx,
                  color: category.color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
