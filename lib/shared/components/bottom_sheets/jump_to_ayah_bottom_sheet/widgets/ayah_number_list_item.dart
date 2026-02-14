import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// A list item widget for displaying a single Ayah number in the jump selection list.
class AyahNumberListItem extends StatelessWidget {
  const AyahNumberListItem({
    super.key,
    required this.index,
    required this.theme,
    required this.selectedAyahIndex,
    this.onSelect,
  });

  final int index;
  final ThemeData theme;
  final int selectedAyahIndex;
  final VoidCallback? onSelect;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final int ayahNumber = index + 1;
    final isSelected = index == selectedAyahIndex;

    return Padding(
      padding: EdgeInsets.only(bottom: tenPx),
      child: InkWell(
        onTap: () {
          FocusScope.of(context).unfocus();
          onSelect?.call();
        },
        borderRadius: radius5,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: tenPx, vertical: eightPx),
          width: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? colors.primaryColor10 : null,
            borderRadius: radius5,
          ),
          child: Text(
            ayahNumber.toLocalizedString(context),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: isSelected ? colors.primaryColor : null,
            ),
          ),
        ),
      ),
    );
  }
}
