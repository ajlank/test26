import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/ruqyah_sub_category/presentation/presenter/ruqyah_sub_category_ui_state.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/feedback/customizable_feedback_widget.dart';

/// Error widget for Ruqyah feature
/// Matches RuqyahError from dua-flutter-v4
class RuqyahError extends StatelessWidget {
  final RuqyahErrorState errorState;
  final VoidCallback? onRetry;
  final VoidCallback? onRefresh;
  final VoidCallback? onCheckConnection;
  final VoidCallback? onRestart;

  const RuqyahError({
    super.key,
    required this.errorState,
    this.onRetry,
    this.onRefresh,
    this.onCheckConnection,
    this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    final themeColor = context.colors;
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: padding24,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomizableFeedbackWidget(
              svgPath: SvgPath.icSearch,
              messageTitle: _getErrorTitle(locale),
              messageDescription: errorState.localizedMessage,
            ),
            if (errorState.helpMessage != null) ...[
              gapH16,
              Text(
                errorState.helpMessage!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: themeColor.subTitleColor,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            gapH24,
            if (errorState.canRetry && !errorState.hasExceededMaxRetries) ...[
              _buildActionButton(
                context: context,
                label: locale.retry,
                onPressed: onRetry,
                isPrimary: true,
              ),
              gapH12,
            ],
            _buildActionButton(
              context: context,
              label: locale.refresh,
              onPressed: onRefresh,
              isPrimary: false,
            ),
          ],
        ),
      ),
    );
  }

  String _getErrorTitle(AppLocalizations locale) {
    switch (errorState.errorContext) {
      case RuqyahErrorContext.loadingSubcategories:
        return locale.errorLoadingData;
      case RuqyahErrorContext.loadingDetails:
        return locale.errorLoadingData;
      case RuqyahErrorContext.loadingInstants:
        return locale.errorLoadingData;
      case RuqyahErrorContext.search:
        return locale.noResultsFoundTitle;
      case RuqyahErrorContext.unknown:
        return locale.errorLoadingData;
    }
  }

  Widget _buildActionButton({
    required BuildContext context,
    required String label,
    required VoidCallback? onPressed,
    required bool isPrimary,
  }) {
    final themeColor = context.colors;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary
              ? themeColor.primaryColor
              : themeColor.cardBgColor,
          foregroundColor: isPrimary
              ? Colors.white
              : themeColor.textPrimaryColor,
          padding: paddingV16,
          shape: RoundedRectangleBorder(
            borderRadius: radius12,
            side: isPrimary
                ? BorderSide.none
                : BorderSide(color: themeColor.primaryColor10),
          ),
        ),
        child: Text(label),
      ),
    );
  }
}
