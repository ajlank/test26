import 'package:flutter/material.dart';

import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';

/// A sort option item that pairs an enum value with its localized label
class SortOption<T extends Enum> {
  const SortOption({required this.value, required this.label});

  /// The enum value
  final T value;

  /// The localized label for this option
  final String label;
}

/// Generic bottom sheet for sort options
///
/// Example usage:
/// ```dart
/// final result = await SortBottomSheet.show<BookmarkSortType>(
///   context: context,
///   currentSortType: BookmarkSortType.byName,
///   sortOptions: [
///     SortOption(value: BookmarkSortType.byName, label: l10n.sortByName),
///     SortOption(value: BookmarkSortType.byDate, label: l10n.sortByCreatedDate),
///   ],
/// );
/// ```
class SortBottomSheet {
  SortBottomSheet._();

  /// Show sort options bottom sheet
  static Future<T?> show<T extends Enum>({
    required BuildContext context,
    required T currentSortType,
    required List<SortOption<T>> sortOptions,
  }) {
    final l10n = context.l10n;
    return FlexiBottomSheet.show<T>(
      context: context,
      title: l10n.sortBy,
      backgroundColor: AppColor.white,
      useDynamicHeight: true,
      children: [
        gapH10,
        ...sortOptions.map(
          (option) => _SortOptionTile<T>(
            title: option.label,
            sortType: option.value,
            currentSortType: currentSortType,
            onTap: () => Navigator.pop(context, option.value),
          ),
        ),
        gapH18,
      ],
    );
  }
}

class _SortOptionTile<T extends Enum> extends StatelessWidget {
  const _SortOptionTile({
    required this.title,
    required this.sortType,
    required this.currentSortType,
    required this.onTap,
  });

  final String title;
  final T sortType;
  final T currentSortType;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool isSelected = sortType == currentSortType;

    return ActionListTile.radio(
      title: title,
      radioValue: isSelected,
      radioGroupValue: true,
      onRadioChanged: (_) => onTap(),
      onTap: onTap,
      theme: ActionListTileTheme(
        padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: fourPx),
        textStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: context.labelSmallFontSize,
        ),
      ),
    );
  }
}
