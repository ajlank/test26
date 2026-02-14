import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';

/// Header widget for Jump to Ayah modal
/// Displays "Search Name" and "Search Ayah" input fields with search functionality
class JumpToAyahHeader extends StatelessWidget {
  const JumpToAyahHeader({
    super.key,
    required this.surahSearchController,
    required this.ayahSearchController,
    required this.onSurahSearchChanged,
    required this.onAyahSearchChanged,
  });

  final TextEditingController surahSearchController;
  final TextEditingController ayahSearchController;
  final ValueChanged<String> onSurahSearchChanged;
  final ValueChanged<String> onAyahSearchChanged;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: paddingH20,
      child: Row(
        children: [
          Expanded(
            child: _InputFieldTab(
              controller: surahSearchController,
              hintText: context.l10n.searchName,
              textTheme: textTheme,
              themeColor: themeColor,
              keyboardType: TextInputType.text,
              onChanged: onSurahSearchChanged,
            ),
          ),
          gapW30,
          Expanded(
            child: _InputFieldTab(
              controller: ayahSearchController,
              hintText: context.l10n.searchAyahNumber,
              textTheme: textTheme,
              themeColor: themeColor,
              keyboardType: TextInputType.number,
              onChanged: onAyahSearchChanged,
            ),
          ),
        ],
      ),
    );
  }
}

/// Individual input field tab widget
class _InputFieldTab extends StatelessWidget {
  const _InputFieldTab({
    required this.controller,
    required this.hintText,
    required this.textTheme,
    required this.themeColor,
    required this.keyboardType,
    required this.onChanged,
  });

  final TextEditingController controller;
  final String hintText;
  final TextTheme textTheme;
  final AppThemeColor themeColor;
  final TextInputType keyboardType;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: twentyPx,
          child: UserInputField(
            textEditingController: controller,
            hintText: hintText,
            keyboardType: keyboardType,
            showPrefixIcon: false,
            showSuffixIcon: false,
            fillColor: Colors.transparent,
            contentPadding: EdgeInsets.zero,
            borderRadius: BorderRadius.zero,
            borderWidth: 0,
            borderColor: Colors.transparent,
            enabledBorderColor: Colors.transparent,
            focusedBorderColor: Colors.transparent,
            disabledBorderColor: Colors.transparent,
            textAlign: TextAlign.center,
            hintStyle: textTheme.bodyMedium?.copyWith(
              fontSize: fourteenPx,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
            inputFormatters: keyboardType == TextInputType.number
                ? [FilteringTextInputFormatter.digitsOnly]
                : null,
            maxLength: 100,
            onChanged: onChanged,
          ),
        ),
        gapH8,
        Container(height: onePx, color: themeColor.borderColor),
      ],
    );
  }
}
