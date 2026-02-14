import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/tajweed_rules/data/tajweed_data.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// Grid widget displaying Tajweed stop symbols (Waqf signs)
class TajweedStopSymbolsGrid extends StatelessWidget {
  const TajweedStopSymbolsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppThemeColor themeColor = context.colors;

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2 / 0.8,
        mainAxisSpacing: fivePx,
        crossAxisSpacing: tenPx,
      ),
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: TajweedData.stopSymbols.length,
      itemBuilder: (BuildContext context, int index) {
        final TajweedStopSymbol symbol = TajweedData.stopSymbols[index];
        return _StopSymbolItem(
          symbol: symbol,
          theme: theme,
          themeColor: themeColor,
        );
      },
    );
  }
}

class _StopSymbolItem extends StatelessWidget {
  const _StopSymbolItem({
    required this.symbol,
    required this.theme,
    required this.themeColor,
  });

  final TajweedStopSymbol symbol;
  final ThemeData theme;
  final AppThemeColor themeColor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      horizontalTitleGap: sixPx,
      minVerticalPadding: 0,
      leading: Container(
        padding: padding10,
        width: fortyFivePx,
        height: fortyFivePx,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: themeColor.primaryColor10,
          borderRadius: radius12,
        ),
        child: SvgImage(symbol.symbolSvgPath, color: themeColor.primaryColor),
      ),
      title: Text(
        symbol.key.name(context.l10n),
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        context.l10n.foundTimes(symbol.occurrences),
        style: theme.textTheme.bodySmall?.copyWith(
          fontWeight: FontWeight.w400,
          color: themeColor.subTitleColor,
        ),
      ),
    );
  }
}
