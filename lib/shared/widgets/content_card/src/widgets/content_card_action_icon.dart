import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ContentCardActionIcon extends StatelessWidget {
  const ContentCardActionIcon({
    super.key,
    required this.materialIcon,
    required this.color,
    required this.size,
    this.svgPath,
    this.useSvgIcon = false,
  });

  final IconData materialIcon;
  final String? svgPath;
  final Color color;
  final double size;
  final bool useSvgIcon;

  @override
  Widget build(BuildContext context) {
    if (useSvgIcon && svgPath != null && svgPath!.isNotEmpty) {
      return SvgPicture.asset(
        svgPath!,
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(color, BlendMode.srcATop),
      );
    }
    return Icon(materialIcon, size: size, color: color);
  }
}
