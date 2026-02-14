import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:one_ummah/core/static/svg_path.dart';

/// A customizable floating action button widget
///
/// This widget allows users to customize:
/// - Icon (default: add icon)
/// - Icon Color (default: app's primary color)
/// - Background Color (default: white)
class CustomFloatingButton extends StatelessWidget {
  const CustomFloatingButton({
    super.key,
    this.onPressed,
    this.icon,
    this.iconColor,
    this.backgroundColor,
    this.elevation = 6.0,
    this.heroTag,
    this.tooltip,
    this.mini = false,
    this.borderRadius,
    this.shadowColor,
    this.isShadow = true, // ✅ NEW PROPERTY
  });

  final VoidCallback? onPressed;
  final IconData? icon;
  final Color? iconColor;
  final Color? backgroundColor;
  final double elevation;
  final Object? heroTag;
  final String? tooltip;
  final bool mini;
  final double? borderRadius;
  final Color? shadowColor;

  /// NEW → Enable/Disable shadow
  final bool isShadow; // ✅ default true

  @override
  Widget build(BuildContext context) {
    Widget fab = FloatingActionButton(
      onPressed: onPressed,
      backgroundColor: backgroundColor ?? Colors.white,
      elevation: isShadow
          ? elevation
          : 0.0, // ✅ Shadow disable করলে elevation = 0
      heroTag: heroTag,
      tooltip: tooltip,
      mini: mini,
      shape: borderRadius != null
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius!),
            )
          : null,
      // child: Icon(
      //   icon ?? Icons.add,
      //   color: iconColor ?? AppColor.primaryColorLight100,
      // ),
      // child: Text(
      //   "+",
      //   style: TextStyle(
      //     fontSize: 30,
      //     color: iconColor ?? AppColor.primaryColorLight100,
      //   ),
      // ),
      child: SvgPicture.asset(SvgPath.icAdd),
    );

    // If no shadow requested → remove Theme shadowColor override also
    if (!isShadow) {
      return Theme(
        data: Theme.of(context).copyWith(
          shadowColor: Colors.transparent, // ✅ No shadow color
        ),
        child: fab,
      );
    }

    // When shadowColor is custom (and shadow allowed)
    if (shadowColor != null) {
      return Theme(
        data: Theme.of(context).copyWith(shadowColor: shadowColor),
        child: fab,
      );
    }

    return fab;
  }
}
