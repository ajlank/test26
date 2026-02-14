import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../enums/icon_type.dart';

class IconBuilder {
  static Widget build({
    required IconType iconType,
    required dynamic iconData,
    required double size,
    required Color color,
    Color? checkboxColor,
    Color? radioColor,
    bool? radioValue,
    bool? radioGroupValue,
    ValueChanged<bool?>? onRadioChanged,
    bool? checkboxValue,
    ValueChanged<bool?>? onCheckboxChanged,
    bool applyIconColor = true,
  }) {
    switch (iconType) {
      case IconType.svg:
        return SvgPicture.asset(
          iconData as String,
          width: size,
          height: size,
          colorFilter: applyIconColor
              ? ColorFilter.mode(color, BlendMode.srcATop)
              : null,
        );

      case IconType.materialIcon:
        return Icon(iconData as IconData, size: size, color: color);

      case IconType.radio:
        return Radio<bool>(
          value: radioValue!,
          splashRadius: 0,
          // ignore: deprecated_member_use
          groupValue: radioGroupValue,
          // ignore: deprecated_member_use
          onChanged: onRadioChanged,
          activeColor: radioColor ?? color,
        );

      case IconType.checkbox:
        return Checkbox(
          value: checkboxValue,
          onChanged: onCheckboxChanged,
          activeColor: checkboxColor ?? color,
        );

      case IconType.svgWithCheckbox:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.scale(
              scale: 0.9,
              child: Checkbox(
                value: checkboxValue,
                onChanged: onCheckboxChanged,
                activeColor: checkboxColor ?? color,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
            SizedBox(width: 12),
            SvgPicture.asset(
              iconData as String,
              width: size,
              height: size,
              colorFilter: ColorFilter.mode(color, BlendMode.srcATop),
            ),
          ],
        );

      case IconType.materialIconWithCheckbox:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Checkbox(
              value: checkboxValue,
              onChanged: onCheckboxChanged,
              activeColor: checkboxColor ?? color,
            ),
            SizedBox(width: 12),
            Icon(iconData as IconData, size: size, color: color),
          ],
        );

      case IconType.svgWithRadio:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.scale(
              scale: 0.9,
              child: Radio<bool>(
                value: radioValue!,
                splashRadius: 0,
                // ignore: deprecated_member_use
                groupValue: radioGroupValue,
                // ignore: deprecated_member_use
                onChanged: onRadioChanged,
                activeColor: radioColor ?? color,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
            SizedBox(width: 12),
            SvgPicture.asset(
              iconData as String,
              width: size,
              height: size,
              colorFilter: ColorFilter.mode(color, BlendMode.srcATop),
            ),
          ],
        );

      case IconType.materialIconWithRadio:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Radio<bool>(
              value: radioValue!,
              splashRadius: 0,
              // ignore: deprecated_member_use
              groupValue: radioGroupValue,
              // ignore: deprecated_member_use
              onChanged: onRadioChanged,
              activeColor: radioColor ?? color,
            ),
            SizedBox(width: 12),
            Icon(iconData as IconData, size: size, color: color),
          ],
        );
    }
  }
}
