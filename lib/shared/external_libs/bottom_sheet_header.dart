import 'package:flutter/material.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class BottomSheetHeader extends StatelessWidget {
  const BottomSheetHeader({super.key, required this.title, this.titleStyle});

  final String title;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      alignment: Alignment.center,
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.colors.primaryColor10,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 20),
        child: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style:
              titleStyle ??
              theme.textTheme.titleLarge?.copyWith(
                fontFamily: context.isBengali
                    ? FontFamily.hindSiliguri
                    : FontFamily.koho,
                fontWeight: FontWeight.w600,
                fontSize: context.headlineExtraSmallFontSize,
                color: theme.primaryColor,
              ) ??
              TextStyle(
                fontFamily: context.isBengali
                    ? FontFamily.hindSiliguri
                    : FontFamily.koho,
                fontWeight: FontWeight.w600,
                fontSize: context.headlineExtraSmallFontSize,
                color: theme.primaryColor,
              ),
        ),
      ),
    );
  }
}
