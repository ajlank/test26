import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';

class DrawerMenuTile extends StatelessWidget {
  const DrawerMenuTile({
    super.key,
    required this.title,
    required this.svgPath,
    required this.onTap,
  });

  final String title;
  final String svgPath;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final commonTextStyle = theme.textTheme.titleMedium!.copyWith(
      fontSize: context.titleMediumFontSize,
      fontWeight: FontWeight.w600,
    );

    final commonTheme = ActionListTileTheme(
      iconSize: 24,

      textStyle: commonTextStyle,

      // enableRipple: false,
    );

    return ActionListTile.svg(
      title: title,
      iconPath: svgPath,
      onTap: onTap,
      theme: commonTheme,
    );
  }
}
