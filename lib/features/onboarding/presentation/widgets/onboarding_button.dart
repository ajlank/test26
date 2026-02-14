import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// A reusable button widget for onboarding screens.
///
/// Features:
/// - Primary color background
/// - White text
/// - Full width with rounded corners
/// - Customizable text and callback
class OnboardingButton extends StatelessWidget {
  /// The text displayed on the button.
  final String text;

  /// Callback triggered when the button is pressed.
  final VoidCallback? onPressed;

  /// Whether the button is enabled.
  final bool isEnabled;

  /// Whether to show a loading indicator.
  final bool isLoading;

  const OnboardingButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isEnabled = true,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor colors = context.colors;

    return SizedBox(
      width: double.infinity,
      height: fiftySixPx,
      child: ElevatedButton(
        onPressed: isEnabled && !isLoading ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primaryColor,
          foregroundColor: colors.buttonTextColor,
          disabledBackgroundColor: colors.primaryColor.withValues(alpha: 0.5),
          disabledForegroundColor: colors.buttonTextColor.withValues(
            alpha: 0.7,
          ),
          shape: RoundedRectangleBorder(borderRadius: radius12),
          elevation: 0,
        ),
        child: isLoading
            ? SizedBox(
                width: twentyFourPx,
                height: twentyFourPx,
                child: CircularProgressIndicator(
                  strokeWidth: twoPx,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    colors.buttonTextColor,
                  ),
                ),
              )
            : Text(
                text,
                style: context.textTheme.titleMedium?.copyWith(
                  color: isEnabled
                      ? colors.buttonTextColor
                      : colors.buttonTextColor.withValues(alpha: 0.7),
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }
}
