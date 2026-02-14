import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

/// An animated version of CustomAppBar that can show/hide based on scroll
///
/// Uses ValueListenableBuilder to listen to visibility changes and
/// AnimatedContainer for smooth height transitions
class AnimatedCustomAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  /// The title displayed in the app bar
  final String title;

  /// Optional subtitle displayed below the title
  final String? subTitle;

  /// Whether this is the root page (hides back button if true)
  final bool isRoot;

  /// Optional dropdown icon displayed next to the title
  final IconData? dropDownPath;

  /// Action widgets displayed on the right side
  final List<Widget>? actions;

  /// Callback when title area is tapped
  final VoidCallback? onTap;

  /// Background color of the app bar
  final Color? backgroundColor;

  /// Custom leading widget (replaces back button)
  final Widget? leading;

  /// Whether to center the title
  final bool? centerTitle;

  /// Bottom widget (e.g., TabBar)
  final PreferredSizeWidget? bottom;

  /// Title spacing from leading widget
  final double? titleSpacing;

  /// Size of the back icon
  final double backIconSize;

  /// Color of the back icon
  final Color? backIconColor;

  /// Custom style for the title text
  final TextStyle? titleStyle;

  /// Color of the dropdown icon
  final Color? dropDownIconColor;

  /// Size of the dropdown icon
  final double dropDownIconSize;

  /// Custom style for the subtitle text
  final TextStyle? subTitleStyle;

  /// Custom toolbar height (default: kToolbarHeight + 5)
  final double? toolbarHeight;

  /// ValueListenable that controls the visibility of the app bar
  final ValueListenable<bool> visibilityListenable;

  const AnimatedCustomAppBar({
    super.key,
    required this.title,
    required this.visibilityListenable,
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
  });

  /// Default animation duration for the app bar
  static const Duration _animationDuration = Duration(milliseconds: 200);

  /// Default toolbar height (excluding status bar)
  static double get _defaultToolbarHeight => kToolbarHeight + 5;

  /// The toolbar height used for the app bar (excluding status bar)
  double get _toolbarHeight => toolbarHeight ?? _defaultToolbarHeight;

  @override
  Size get preferredSize => Size.fromHeight(_toolbarHeight);

  /// Calculate total height including status bar padding
  /// Uses viewPadding for consistent behavior across all devices
  double _getTotalHeight(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).viewPadding.top;
    return _toolbarHeight + statusBarHeight;
  }

  Widget _buildAppBarContent() {
    return CustomAppBar(
      title: title,
      subTitle: subTitle,
      isRoot: isRoot,
      dropDownPath: dropDownPath,
      actions: actions,
      onTap: onTap,
      backgroundColor: backgroundColor,
      leading: leading,
      centerTitle: centerTitle,
      bottom: bottom,
      titleSpacing: titleSpacing,
      backIconSize: backIconSize,
      backIconColor: backIconColor,
      titleStyle: titleStyle,
      dropDownIconColor: dropDownIconColor,
      dropDownIconSize: dropDownIconSize,
      subTitleStyle: subTitleStyle,
      toolbarHeight: toolbarHeight,
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget appBarContent = _buildAppBarContent();
    final double totalHeight = _getTotalHeight(context);

    return ValueListenableBuilder<bool>(
      valueListenable: visibilityListenable,
      builder: (BuildContext context, bool isVisible, Widget? child) {
        return PreferredSize(
          preferredSize: Size.fromHeight(isVisible ? totalHeight : zeroPx),
          child: AnimatedContainer(
            duration: _animationDuration,
            curve: Curves.easeInOut,
            height: isVisible ? totalHeight : zeroPx,
            child: ClipRect(
              child: Align(
                alignment: Alignment.topCenter,
                heightFactor: isVisible ? onePx : zeroPx,
                child: child,
              ),
            ),
          ),
        );
      },
      child: appBarContent,
    );
  }
}
