import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class ZakatCardContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;

  const ZakatCardContainer({
    super.key,
    required this.child,
    this.padding,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Container(
      margin: margin ?? const EdgeInsets.symmetric(vertical: sixteenPx),
      padding:
          padding ??
          const EdgeInsets.symmetric(
            horizontal: eighteenPx,
            vertical: twentyPx,
          ),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius15,
      ),
      child: child,
    );
  }
}
