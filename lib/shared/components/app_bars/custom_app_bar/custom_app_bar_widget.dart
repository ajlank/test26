import 'package:one_ummah/core/config/app_screen.dart'
    hide eighteenPx, eightPx, twelvePx, fourteenPx;
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.subTitle,
    this.isRoot = false,
    this.dropDownPath,
    this.actions,
    this.onTap,
    this.backgroundColor,
    this.leading,
    this.centerTitle,
    this.bottom,
    this.titleSpacing,
    this.backIconSize = 20,
    this.backIconColor,
    this.titleStyle,
    this.dropDownIconColor,
    this.dropDownIconSize = 30,
    this.subTitleStyle,
    this.toolbarHeight,
    this.includeStatusBarPadding = true,
    this.showBorder = true,
  });

  final String title;
  final bool isRoot;
  final IconData? dropDownPath;
  final List<Widget>? actions;
  final void Function()? onTap;
  final String? subTitle;
  final Color? backgroundColor;
  final Widget? leading;
  final bool? centerTitle;
  final PreferredSizeWidget? bottom;

  final double? titleSpacing;
  final double backIconSize;
  final Color? backIconColor;
  final TextStyle? titleStyle;
  final Color? dropDownIconColor;
  final double dropDownIconSize;
  final TextStyle? subTitleStyle;
  final double? toolbarHeight;
  final bool includeStatusBarPadding;
  final bool showBorder;

  @override
  Size get preferredSize {
    // Use larger height when subtitle is present for better spacing
    final hasSubtitle = subTitle != null && subTitle!.isNotEmpty;
    final defaultHeight = hasSubtitle ? 64.0 : kToolbarHeight;
    return Size.fromHeight(toolbarHeight ?? defaultHeight);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final contextColor = context.colors;
    final resolvedBackgroundColor = backgroundColor ?? contextColor.cardBgColor;

    final overlayBrightness = ThemeData.estimateBrightnessForColor(
      resolvedBackgroundColor,
    );

    final SystemUiOverlayStyle resolvedOverlayStyle =
        (overlayBrightness == Brightness.dark
                ? SystemUiOverlayStyle.light
                : SystemUiOverlayStyle.dark)
            .copyWith(statusBarColor: resolvedBackgroundColor);

    final hasSubtitle = subTitle != null && subTitle!.isNotEmpty;
    final resolvedToolbarHeight = toolbarHeight ?? (hasSubtitle ? 64.0 : null);

    final appBar = AppBar(
      centerTitle: centerTitle,
      backgroundColor: resolvedBackgroundColor,
      titleSpacing: titleSpacing ?? (isRoot ? 18 : 0),
      toolbarHeight: resolvedToolbarHeight,
      systemOverlayStyle: resolvedOverlayStyle,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      shape: showBorder
          ? Border(
              bottom: BorderSide(
                color: theme.primaryColor.withValues(alpha: 0.1),
              ),
            )
          : null,
      leading:
          leading ??
          (isRoot
              ? null
              : IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () => context.navigatorPop(),
                  icon: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: backIconSize,
                    color: backIconColor,
                  ),
                )),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onTap,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            borderRadius: BorderRadius.circular(eightPx),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                LimitedBox(
                  maxWidth: seventyPercentWidth,
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style:
                        titleStyle ??
                        theme.textTheme.titleMedium?.copyWith(
                          fontSize: context.titleLargeFontSize + 2,
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ),
                if (dropDownPath != null) ...[
                  gapW8,
                  Icon(
                    dropDownPath!,
                    size: dropDownIconSize,
                    color: dropDownIconColor,
                  ),
                ],
              ],
            ),
          ),
          if (subTitle != null && subTitle!.isNotEmpty) ...[
            gapH3,
            Text(
              subTitle!,
              style:
                  subTitleStyle ??
                  theme.textTheme.labelSmall!.copyWith(
                    fontSize: twelvePx,
                    fontWeight: FontWeight.w400,
                  ),
            ),
          ],
        ],
      ),
      actions: actions,
      bottom: bottom,
    );

    if (includeStatusBarPadding) {
      return appBar;
    }

    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: appBar,
    );
  }
}
