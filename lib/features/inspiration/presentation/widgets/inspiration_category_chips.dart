import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/features/inspiration/domain/entities/inspiration_item.dart';

class InspirationCategoryChips extends StatelessWidget {
  final InspirationCategory selectedCategory;
  final Function(InspirationCategory) onCategorySelected;

  const InspirationCategoryChips({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: fortyPx,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: twelvePx),
        itemCount: InspirationCategory.values.length,
        separatorBuilder: (_, _) => gapW8,
        itemBuilder: (context, index) {
          final category = InspirationCategory.values[index];
          final isSelected = category == selectedCategory;

          return GestureDetector(
            onTap: () => onCategorySelected(category),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(
                horizontal: twelvePx,
                vertical: eightPx,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColor.primaryColorLight100
                    : AppColor.white,
                borderRadius: BorderRadius.circular(twentyPx),
                border: Border.all(
                  color: isSelected
                      ? AppColor.primaryColorLight100
                      : AppColor.primaryColorLight50.withValues(alpha: 0.5),
                  width: 1.5,
                ),
              ),
              child: Center(
                child: Text(
                  category.label,
                  style: TextStyle(
                    fontSize: context.labelSmallFontSize,
                    fontWeight: FontWeight.w500,
                    color: isSelected
                        ? AppColor.white
                        : AppColor.textPrimaryColorLight,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
