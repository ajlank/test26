import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class DrawerBottomBar extends StatelessWidget {
  const DrawerBottomBar({super.key, required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      alignment: Alignment.center,
      height: seventyPx,
      width: screenWidth,
      decoration: BoxDecoration(
        color: context.colors.primaryColor10,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(twentyPx),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavigationButton(
            iconPath: SvgPath.contactFacebook,
            theme: theme,
            onPressed: () {},
          ),
          _NavigationButton(
            iconPath: SvgPath.contactUserGroup,
            theme: theme,
            onPressed: () {},
          ),
          _NavigationButton(
            iconPath: SvgPath.contactTwitter,
            theme: theme,
            onPressed: () {},
          ),
          _NavigationButton(
            iconPath: SvgPath.contactYoutube,
            theme: theme,
            onPressed: () {},
          ),
          _NavigationButton(
            iconPath: SvgPath.contactLinkedIn,
            theme: theme,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _NavigationButton extends StatelessWidget {
  const _NavigationButton({
    required this.iconPath,
    required this.theme,
    this.onPressed,
  });

  final String iconPath;
  final VoidCallback? onPressed;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(tenPx),
        width: fortyFivePx,
        height: fortyFivePx,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(twentyPx),
        ),
        child: SvgPicture.asset(
          iconPath,
          width: twentyFourPx,
          height: twentyFourPx,
          colorFilter: ColorFilter.mode(
            context.colors.primaryColor,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
