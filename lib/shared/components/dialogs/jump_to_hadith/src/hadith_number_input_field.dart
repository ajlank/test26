import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';

/// Input field component for entering hadith number
/// Provides validation, formatting, and enabled/disabled states
class HadithNumberInputField extends StatelessWidget {
  const HadithNumberInputField({
    super.key,
    required this.controller,
    required this.isEnabled,
    required this.validator,
    this.onTap,
    this.fillColor,
    this.borderColor,
  });

  final TextEditingController controller;
  final bool isEnabled;
  final String? Function(String?) validator;
  final VoidCallback? onTap;
  final Color? fillColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final AppLocalizations l10n = context.l10n;

    // ✅ Default border color logic
    final Color resolvedBorderColor =
        borderColor ?? themeColor.borderColor.withValues(alpha: 0.5);

    return InkWell(
      onTap: onTap,
      child: IgnorePointer(
        ignoring: !isEnabled,
        child: UserInputField(
          textEditingController: controller,
          keyboardType: TextInputType.number,
          showPrefixIcon: false,
          showSuffixIcon: false,

          hintText: l10n.hadithNumberPlaceholder,
          hintStyle: textTheme.bodyMedium?.copyWith(
            fontSize: fourteenPx,
            color: themeColor.textSecondaryColor.withValues(alpha: 0.6),
          ),

          fillColor: fillColor ?? themeColor.primaryColor1,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: fourteenPx,
            vertical: fourteenPx,
          ),

          borderRadius: radius12,
          borderWidth: onePx,
          borderColor: resolvedBorderColor,
          enabledBorderColor: resolvedBorderColor,
          focusedBorderColor: resolvedBorderColor,
          disabledBorderColor: resolvedBorderColor.withValues(alpha: 0.3),

          focusedFillColor: fillColor ?? themeColor.primaryColor1,

          // Input formatters to allow only numbers and limit length
          inputFormatters: [
            LengthLimitingTextInputFormatter(4),
            FilteringTextInputFormatter.digitsOnly,
          ],

          // Enable validation on user interaction
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: validator,
        ),
      ),
    );
  }
}
