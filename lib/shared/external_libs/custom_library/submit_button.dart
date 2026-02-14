import 'package:flutter/material.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton({
    super.key,
    required this.title,
    this.onTap,
    this.fontFamily,
    this.buttonColor = Colors.white,
    this.textColor,
    this.svgPicture,
    this.buttonHeight,
    this.fontSize,
    this.fontWeight,
    this.customTextStyle,
    this.buttonRadius = 50.0,
    this.svgPictureRight,
  });

  final String title;
  final VoidCallback? onTap;
  final Color buttonColor;
  final Color? textColor;
  final Widget? svgPicture;
  final String? fontFamily;
  final double? buttonHeight;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? buttonRadius;
  final TextStyle? customTextStyle;
  final bool? svgPictureRight;
  static const _horizontalPadding = EdgeInsets.symmetric(horizontal: 10);
  static const _iconSpacing = SizedBox(width: 12);
  static const _defaultHeight = 50.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final baseTextStyle = theme.textTheme.bodyMedium!;

    final TextStyle textStyle;

    if (customTextStyle != null) {
      textStyle = customTextStyle!.copyWith(
        color: textColor ?? customTextStyle!.color,
        fontSize: fontSize ?? customTextStyle!.fontSize,
        fontWeight: fontWeight ?? customTextStyle!.fontWeight,
        fontFamily: fontFamily ?? customTextStyle!.fontFamily,
      );
    } else {
      textStyle = baseTextStyle.copyWith(
        color: textColor ?? baseTextStyle.color,
        fontSize: fontSize ?? 15,
        fontWeight: fontWeight ?? FontWeight.w500,
        fontFamily: fontFamily ?? baseTextStyle.fontFamily,
      );
    }

    final children = <Widget>[
      if (svgPicture != null && (svgPictureRight != true)) svgPicture!,
      if (svgPicture != null && (svgPictureRight != true)) _iconSpacing,
      Flexible(
        child: Text(
          title,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textStyle,
        ),
      ),
      if (svgPicture != null && (svgPictureRight == true)) _iconSpacing,
      if (svgPicture != null && (svgPictureRight == true)) svgPicture!,
    ];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        key: const Key('SubmitButton'),
        alignment: Alignment.center,
        width: double.infinity,
        padding: _horizontalPadding,
        height: buttonHeight ?? _defaultHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(buttonRadius ?? 50.0),
          color: buttonColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: children,
        ),
      ),
    );
  }
}
