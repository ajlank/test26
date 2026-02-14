import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/image_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_font_weight.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// List of available colors for hexagonal category icons.
/// Used to cycle through colors serially based on index.
const List<Color> kHexagonCategoryColors = [
  Color(0xff66BB6A),
  Color(0xffFFB74D),
  Color(0xff4DB6AC),
  Color(0xffF06292),
  Color(0xff4FC3F7),
  Color(0xff9CCC65),
  Color(0xffDCE775),
  Color(0xffFF8A65),
  Color(0xffE57373),
  Color(0xffBA68C8),
  Color(0xff7986CB),
  Color(0xffBCAAA4),
  Color(0xff90A4AE),
];

/// A reusable hexagon icon widget for hadith categories.
///
/// Displays text inside a colored hexagon image.
class HexagonIconWidget extends StatelessWidget {
  /// The text to display inside the hexagon.
  final String text;

  /// The color of the hexagon.
  final Color color;

  /// The size of the hexagon (width and height).
  final double size;

  /// Whether to localize the text (convert numbers to locale-specific format).
  final bool localizeText;

  const HexagonIconWidget({
    super.key,
    required this.text,
    required this.color,
    this.size = fortyFourPx,
    this.localizeText = false,
  });

  /// Factory constructor to get color from index (cycling through available colors).
  factory HexagonIconWidget.fromIndex({
    Key? key,
    required String text,
    required int index,
    Color? colorOverride,
    double size = fortyFourPx,
    bool localizeText = false,
  }) {
    final color =
        colorOverride ?? kHexagonCategoryColors[index % kHexagonCategoryColors.length];
    return HexagonIconWidget(
      key: key,
      text: text,
      color: color,
      size: size,
      localizeText: localizeText,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final displayText =
        localizeText ? text.toLocalizedNumber(context) : text;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ColorFiltered(
            colorFilter: ColorFilter.mode(color, BlendMode.srcATop),
            child: Image.asset(ImagePath.icHex, width: size, height: size),
          ),
          Padding(
            padding: const EdgeInsets.all(fourPx),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                displayText,
                maxLines: 1,
                style: textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: context.semiBoldFontWeight,
                  fontSize: size * 0.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
