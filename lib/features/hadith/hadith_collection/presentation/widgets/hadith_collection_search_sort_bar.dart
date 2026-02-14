import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';

/// Search bar with sort button for hadith collection page
class HadithCollectionSearchSortBar extends StatelessWidget {
  const HadithCollectionSearchSortBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onSortTap,
  });

  /// Text editing controller for search input
  final TextEditingController controller;

  /// Callback when search text changes
  final ValueChanged<String> onChanged;

  /// Callback when sort button is tapped
  final VoidCallback onSortTap;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Padding(
      padding: EdgeInsets.only(
        left: twelvePx,
        right: twelvePx,
        top: fivePx,
        bottom: fivePx,
      ),
      child: Row(
        children: [
          // Search input
          Expanded(
            child: UserInputField(
              textEditingController: controller,
              hintText: context.l10n.searchByName,
              prefixIconPath: SvgPath.icSearch,
              borderColor: themeColor.borderColor,
              fillColor: themeColor.cardBgColor,
              borderWidth: onePx,
              onChanged: onChanged,
            ),
          ),
          gapW10,
          // Sort button (pill-shaped)
          _SortButton(onTap: onSortTap, themeColor: themeColor),
        ],
      ),
    );
  }
}

/// Pill-shaped sort button
class _SortButton extends StatelessWidget {
  const _SortButton({required this.onTap, required this.themeColor});

  final VoidCallback onTap;
  final AppThemeColor themeColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: fortyFivePx,
        width: fiftyPx,
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius12,
          border: Border.all(color: themeColor.primaryColor10),
        ),
        child: Center(
          child: SvgPicture.asset(
            SvgPath.icFilter,
            width: twentyFourPx,
            height: twentyFourPx,
            colorFilter: ColorFilter.mode(
              themeColor.primaryColor,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
