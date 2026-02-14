import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/image_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';

/// A custom hexagonal avatar widget specifically for Hadith feature
/// Displays text/number with a hexagonal background image
class HexagonalAvatar extends StatelessWidget {
  /// The text to display in the center
  final String text;

  /// The size (width and height) of the hexagonal avatar
  final double size;

  /// Text color
  final Color textColor;

  /// Text style
  final TextStyle? textStyle;

  /// Color filter for the hexagon image
  final Color? hexagonColor;

  /// Opacity for the hexagon image (default 0.1)
  final double hexagonOpacity;

  const HexagonalAvatar({
    super.key,
    required this.text,
    this.size = thirtyFivePx,
    required this.textColor,
    this.textStyle,
    this.hexagonColor,
    this.hexagonOpacity = 1,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final defaultTextStyle = theme.textTheme.bodyMedium?.copyWith(
      fontWeight: FontWeight.w600,
      fontSize: size * 0.33,
      color: textColor,
    );

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Hexagon image with color filter
          ColorFiltered(
            colorFilter: ColorFilter.mode(
              hexagonColor ?? theme.primaryColor,
              BlendMode.srcATop,
            ),
            child: Opacity(
              opacity: hexagonOpacity,
              child: Image.asset(ImagePath.icHex, width: size, height: size),
            ),
          ),
          // Text
          Padding(
            padding: const EdgeInsets.all(fourPx),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                text,
                maxLines: 1,
                style: textStyle ?? defaultTextStyle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
