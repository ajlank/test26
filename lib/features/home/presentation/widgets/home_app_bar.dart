import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key, this.onMenuTap});

  final VoidCallback? onMenuTap;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    return AppBar(
      backgroundColor: bgColor,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: bgColor,
      ),
      leading: GestureDetector(
        onTap: onMenuTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: paddingLeft10,
          child: SvgImage(
            SvgPath.icMenuHamburger,
            width: sixteenPx,
            height: sixteenPx,
          ),
        ),
      ),
      leadingWidth: fiftySixPx,
    );
  }
}
