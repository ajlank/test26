import 'package:flutter/material.dart';
import 'package:one_ummah/shared/external_libs/custom_library/submit_button.dart';

class TwoWayActionButton extends StatelessWidget {
  const TwoWayActionButton({
    super.key,
    required this.theme,
    this.svgPictureForOkButton,
    this.svgPictureForCancelButton,
    required this.submitButtonTitle,
    required this.cancelButtonTitle,
    this.onSubmitButtonTap,
    this.onCancelButtonTap,
    this.submitButtonBgColor,
    this.submitButtonTextColor,
    this.cancelButtonBgColor,
    this.cancelButtonTextColor,
    this.isLoading = false,
    this.submitButtonFontSize,
    this.submitButtonFontWeight,
    this.submitButtonFontFamily,
    this.submitButtonCustomTextStyle,
    this.cancelButtonFontSize,
    this.cancelButtonFontWeight,
    this.cancelButtonFontFamily,
    this.cancelButtonLetterSpacing,
    this.cancelButtonTextDecoration,
    this.cancelButtonCustomTextStyle,
    this.commonFontSize,
    this.commonFontWeight,
    this.commonFontFamily,
    this.buttonRadius,
    this.buttonHeight,
  });

  final Widget? svgPictureForOkButton;
  final Widget? svgPictureForCancelButton;
  final String submitButtonTitle;
  final String cancelButtonTitle;
  final VoidCallback? onSubmitButtonTap;
  final VoidCallback? onCancelButtonTap;
  final Color? submitButtonBgColor;
  final Color? submitButtonTextColor;
  final Color? cancelButtonBgColor;
  final Color? cancelButtonTextColor;
  final bool isLoading;
  final ThemeData theme;

  final double? submitButtonFontSize;
  final FontWeight? submitButtonFontWeight;
  final String? submitButtonFontFamily;
  final TextStyle? submitButtonCustomTextStyle;

  final double? cancelButtonFontSize;
  final FontWeight? cancelButtonFontWeight;
  final String? cancelButtonFontFamily;
  final double? cancelButtonLetterSpacing;
  final TextDecoration? cancelButtonTextDecoration;
  final TextStyle? cancelButtonCustomTextStyle;

  final double? commonFontSize;
  final FontWeight? commonFontWeight;
  final String? commonFontFamily;
  final double? buttonRadius;
  final double? buttonHeight;

  @override
  Widget build(BuildContext context) {
    final submitBgColor = submitButtonBgColor ?? theme.colorScheme.primary;
    final submitTextColor =
        submitButtonTextColor ?? theme.colorScheme.onPrimary;
    final cancelBgColor =
        cancelButtonBgColor ??
        Theme.of(context).primaryColor.withValues(alpha: 0.1);
    final cancelTextColor =
        cancelButtonTextColor ?? Theme.of(context).textTheme.bodyMedium!.color!;
    final submitIcon = isLoading
        ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.0,
              valueColor: AlwaysStoppedAnimation<Color>(submitTextColor),
            ),
          )
        : svgPictureForOkButton;

    return Row(
      children: [
        Flexible(
          child: SubmitButton(
            svgPicture: svgPictureForCancelButton,
            title: cancelButtonTitle,
            onTap: onCancelButtonTap,
            buttonColor: cancelBgColor,
            textColor: cancelTextColor,
            fontSize: cancelButtonFontSize ?? commonFontSize,
            fontWeight: cancelButtonFontWeight ?? commonFontWeight,
            fontFamily: cancelButtonFontFamily ?? commonFontFamily,
            customTextStyle: cancelButtonCustomTextStyle,
            buttonRadius: buttonRadius,
            buttonHeight: buttonHeight,
          ),
        ),
        const SizedBox(width: 16),
        Flexible(
          child: SubmitButton(
            svgPicture: submitIcon,
            title: submitButtonTitle,
            onTap: isLoading ? null : onSubmitButtonTap,
            buttonColor: submitBgColor,
            textColor: submitTextColor,
            fontSize: submitButtonFontSize ?? commonFontSize,
            fontWeight: submitButtonFontWeight ?? commonFontWeight,
            fontFamily: submitButtonFontFamily ?? commonFontFamily,
            customTextStyle: submitButtonCustomTextStyle,
            buttonRadius: buttonRadius,
            buttonHeight: buttonHeight,
          ),
        ),
      ],
    );
  }
}
