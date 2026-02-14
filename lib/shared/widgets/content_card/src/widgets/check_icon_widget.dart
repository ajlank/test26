import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CheckIconWidget extends StatelessWidget {
  const CheckIconWidget({
    super.key,
    required this.color,
    required this.size,
    this.customIconPath,
  });

  final Color color;
  final double size;
  final String? customIconPath;

  @override
  Widget build(BuildContext context) {
    if (customIconPath != null && customIconPath!.isNotEmpty) {
      return SvgPicture.asset(
        customIconPath!,
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(color, BlendMode.srcATop),
      );
    }
    return Icon(Icons.check, size: size, color: color);
  }
}
