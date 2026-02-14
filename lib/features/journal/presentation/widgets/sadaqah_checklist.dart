import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Represents a sadaqah item for tracking
class SadaqahItem {
  final String id;
  final String label;
  final bool hasInfo;

  const SadaqahItem({
    required this.id,
    required this.label,
    this.hasInfo = false,
  });

  /// Default sadaqah items
  static List<SadaqahItem> get defaultItems => [
        const SadaqahItem(
          id: 'charity',
          label: 'Gave charity (money)',
          hasInfo: true,
        ),
        const SadaqahItem(
          id: 'food',
          label: 'Fed someone',
          hasInfo: true,
        ),
        const SadaqahItem(
          id: 'smile',
          label: 'Smiled at someone',
          hasInfo: true,
        ),
        const SadaqahItem(
          id: 'remove_harm',
          label: 'Removed harm from the path',
          hasInfo: true,
        ),
        const SadaqahItem(
          id: 'kind_word',
          label: 'Spoke a kind word',
          hasInfo: true,
        ),
        const SadaqahItem(
          id: 'taught',
          label: 'Taught someone something beneficial',
          hasInfo: true,
        ),
        const SadaqahItem(
          id: 'dua_for_others',
          label: 'Made dua for others',
          hasInfo: true,
        ),
        const SadaqahItem(
          id: 'helped_someone',
          label: 'Helped someone in need',
          hasInfo: true,
        ),
      ];
}

/// A widget for tracking sadaqah (charity) actions
class SadaqahChecklist extends StatelessWidget {
  /// List of sadaqah items to display
  final List<SadaqahItem> items;

  /// Set of completed sadaqah item IDs
  final Set<String> completedItems;

  /// Callback when an item is toggled
  final ValueChanged<String> onItemToggle;

  /// Callback when info icon is tapped
  final ValueChanged<SadaqahItem>? onInfoTap;

  const SadaqahChecklist({
    super.key,
    this.items = const [],
    required this.completedItems,
    required this.onItemToggle,
    this.onInfoTap,
  });

  /// Creates a SadaqahChecklist with default items
  factory SadaqahChecklist.withDefaults({
    Key? key,
    required Set<String> completedItems,
    required ValueChanged<String> onItemToggle,
    ValueChanged<SadaqahItem>? onInfoTap,
  }) {
    return SadaqahChecklist(
      key: key,
      items: SadaqahItem.defaultItems,
      completedItems: completedItems,
      onItemToggle: onItemToggle,
      onInfoTap: onInfoTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Container(
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            'Which sadaqah did you perform?',
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
          ),
          gapH16,
          // Items list
          ...items.map((item) {
            final bool isCompleted = completedItems.contains(item.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: eightPx),
              child: _SadaqahItemTile(
                item: item,
                isCompleted: isCompleted,
                onTap: () => onItemToggle(item.id),
                onInfoTap: onInfoTap != null && item.hasInfo
                    ? () => onInfoTap!(item)
                    : null,
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _SadaqahItemTile extends StatelessWidget {
  final SadaqahItem item;
  final bool isCompleted;
  final VoidCallback onTap;
  final VoidCallback? onInfoTap;

  const _SadaqahItemTile({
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
              width: twentyFourPx,
              height: twentyFourPx,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted
                    ? AppColor.primaryColorLight100
                    : Colors.transparent,
                border: isCompleted
                    ? null
                    : Border.all(
                        color: themeColor.subTitleColor,
                        width: twoPx,
                      ),
              ),
              child: isCompleted
                  ? const Icon(
                      Icons.check,
                      color: AppColor.white,
                      size: sixteenPx,
                    )
                  : null,
            ),
            gapW12,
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
                  size: twentyPx,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
