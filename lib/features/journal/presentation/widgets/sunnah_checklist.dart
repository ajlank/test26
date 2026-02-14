import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Represents a sunnah item for tracking
class SunnahItem {
  final String id;
  final String label;
  final bool hasInfo;

  const SunnahItem({
    required this.id,
    required this.label,
    this.hasInfo = false,
  });
}

/// Represents a category of sunnah items
class SunnahCategory {
  final String id;
  final String title;
  final List<SunnahItem> items;

  const SunnahCategory({
    required this.id,
    required this.title,
    required this.items,
  });

  /// Default sunnah categories
  static List<SunnahCategory> get defaultCategories => [
        const SunnahCategory(
          id: 'general',
          title: 'General Sunnah',
          items: [
            SunnahItem(
              id: 'wudu',
              label: 'Being in state of Wudu',
              hasInfo: true,
            ),
            SunnahItem(
              id: 'ayatul_kursi',
              label: 'Recite Ayat-ul Kursi',
              hasInfo: true,
            ),
            SunnahItem(
              id: 'miswak',
              label: 'Use Miswak',
              hasInfo: true,
            ),
            SunnahItem(
              id: 'dhikr_after_prayer',
              label: 'Reciting Dhikir after prayer',
              hasInfo: true,
            ),
            SunnahItem(
              id: 'right_hand',
              label: 'Eating and drinking with right hand',
              hasInfo: true,
            ),
          ],
        ),
        const SunnahCategory(
          id: 'morning',
          title: 'Morning Sunnah',
          items: [
            SunnahItem(
              id: 'morning_adhkar',
              label: 'Morning Adhkar',
              hasInfo: true,
            ),
            SunnahItem(
              id: 'surah_mulk',
              label: 'Recite Surah Al-Mulk',
              hasInfo: true,
            ),
            SunnahItem(
              id: 'duha_prayer',
              label: 'Duha Prayer',
              hasInfo: true,
            ),
          ],
        ),
      ];
}

/// An expandable sunnah checklist widget
class SunnahChecklist extends StatelessWidget {
  /// List of sunnah categories to display
  final List<SunnahCategory> categories;

  /// Set of completed sunnah item IDs
  final Set<String> completedItems;

  /// Set of expanded category IDs
  final Set<String> expandedCategories;

  /// Callback when a sunnah item is toggled
  final ValueChanged<String> onItemToggle;

  /// Callback when a category is expanded/collapsed
  final ValueChanged<String> onCategoryToggle;

  /// Callback when info icon is tapped
  final ValueChanged<SunnahItem>? onInfoTap;

  const SunnahChecklist({
    super.key,
    this.categories = const [],
    required this.completedItems,
    required this.expandedCategories,
    required this.onItemToggle,
    required this.onCategoryToggle,
    this.onInfoTap,
  });

  /// Creates a SunnahChecklist with default categories
  factory SunnahChecklist.withDefaults({
    Key? key,
    required Set<String> completedItems,
    required Set<String> expandedCategories,
    required ValueChanged<String> onItemToggle,
    required ValueChanged<String> onCategoryToggle,
    ValueChanged<SunnahItem>? onInfoTap,
  }) {
    return SunnahChecklist(
      key: key,
      categories: SunnahCategory.defaultCategories,
      completedItems: completedItems,
      expandedCategories: expandedCategories,
      onItemToggle: onItemToggle,
      onCategoryToggle: onCategoryToggle,
      onInfoTap: onInfoTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Container(
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
      ),
      child: Column(
        children: categories.asMap().entries.map((entry) {
          final int index = entry.key;
          final SunnahCategory category = entry.value;
          final bool isExpanded = expandedCategories.contains(category.id);
          final bool isLast = index == categories.length - 1;

          return _SunnahCategorySection(
            category: category,
            isExpanded: isExpanded,
            completedItems: completedItems,
            onCategoryToggle: () => onCategoryToggle(category.id),
            onItemToggle: onItemToggle,
            onInfoTap: onInfoTap,
            showDivider: !isLast,
          );
        }).toList(),
      ),
    );
  }
}

class _SunnahCategorySection extends StatelessWidget {
  final SunnahCategory category;
  final bool isExpanded;
  final Set<String> completedItems;
  final VoidCallback onCategoryToggle;
  final ValueChanged<String> onItemToggle;
  final ValueChanged<SunnahItem>? onInfoTap;
  final bool showDivider;

  const _SunnahCategorySection({
    required this.category,
    required this.isExpanded,
    required this.completedItems,
    required this.onCategoryToggle,
    required this.onItemToggle,
    this.onInfoTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Column(
      children: [
        // Header
        GestureDetector(
          onTap: onCategoryToggle,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: padding16,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    category.title,
                    style: TextStyle(
                      fontSize: context.bodyMediumFontSize,
                      fontWeight: FontWeight.w600,
                      color: themeColor.textPrimaryColor,
                    ),
                  ),
                ),
                AnimatedRotation(
                  turns: isExpanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    Icons.keyboard_arrow_down,
                    color: themeColor.textSecondaryColor,
                    size: twentyFourPx,
                  ),
                ),
              ],
            ),
          ),
        ),
        // Items (animated)
        AnimatedCrossFade(
          firstChild: const SizedBox.shrink(),
          secondChild: Padding(
            padding: const EdgeInsets.only(
              left: sixteenPx,
              right: sixteenPx,
              bottom: sixteenPx,
            ),
            child: Column(
              children: category.items.map((item) {
                final bool isCompleted = completedItems.contains(item.id);
                return Padding(
                  padding: const EdgeInsets.only(bottom: eightPx),
                  child: _SunnahItemTile(
                    item: item,
                    isCompleted: isCompleted,
                    onTap: () => onItemToggle(item.id),
                    onInfoTap: onInfoTap != null && item.hasInfo
                        ? () => onInfoTap!(item)
                        : null,
                  ),
                );
              }).toList(),
            ),
          ),
          crossFadeState:
              isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 200),
        ),
        // Divider
        if (showDivider)
          Divider(
            height: onePx,
            thickness: onePx,
            color: themeColor.borderColor,
            indent: sixteenPx,
            endIndent: sixteenPx,
          ),
      ],
    );
  }
}

class _SunnahItemTile extends StatelessWidget {
  final SunnahItem item;
  final bool isCompleted;
  final VoidCallback onTap;
  final VoidCallback? onInfoTap;

  const _SunnahItemTile({
    required this.item,
    required this.isCompleted,
    required this.onTap,
    this.onInfoTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding12,
        decoration: BoxDecoration(
          color: isCompleted
              ? AppColor.primaryColorLight100.withValues(alpha: 0.1)
              : themeColor.backgroundColor,
          borderRadius: radius10,
          border: Border.all(
            color: isCompleted
                ? AppColor.primaryColorLight100.withValues(alpha: 0.3)
                : themeColor.borderColor,
            width: onePx,
          ),
        ),
        child: Row(
          children: [
            // Circular checkbox
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: twentyPx,
              height: twentyPx,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted
                    ? AppColor.primaryColorLight100
                    : Colors.transparent,
                border: isCompleted
                    ? null
                    : Border.all(
                        color: themeColor.subTitleColor,
                        width: onePointSixPx,
                      ),
              ),
              child: isCompleted
                  ? const Icon(
                      Icons.check,
                      color: AppColor.white,
                      size: fourteenPx,
                    )
                  : null,
            ),
            gapW10,
            // Label
            Expanded(
              child: Text(
                item.label,
                style: TextStyle(
                  fontSize: context.bodySmallFontSize,
                  fontWeight: FontWeight.w500,
                  color: themeColor.textPrimaryColor,
                  decoration:
                      isCompleted ? TextDecoration.lineThrough : null,
                  decorationColor: themeColor.subTitleColor,
                ),
              ),
            ),
            // Info icon
            if (onInfoTap != null)
              GestureDetector(
                onTap: onInfoTap,
                child: Icon(
                  Icons.info_outline,
                  color: themeColor.primaryColor,
                  size: eighteenPx,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
