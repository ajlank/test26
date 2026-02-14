import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';

class CheckBoxTheme {
  CheckBoxTheme._();

  static CheckboxThemeData checkBoxThemeLight = CheckboxThemeData(
    visualDensity: VisualDensity.compact,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
    side: const BorderSide(color: AppColor.primaryColorLight70),
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    checkColor: WidgetStateProperty.all(Colors.white),
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColor.primaryColorLight100;
      }
      return Colors.transparent;
    }),
  );

  static CheckboxThemeData checkBoxThemeDark = CheckboxThemeData(
    visualDensity: VisualDensity.compact,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
    side: const BorderSide(color: AppColor.primaryColorDark70),
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    checkColor: WidgetStateProperty.all(Colors.white),
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColor.primaryColorDark100;
      }
      return Colors.transparent;
    }),
  );
}
