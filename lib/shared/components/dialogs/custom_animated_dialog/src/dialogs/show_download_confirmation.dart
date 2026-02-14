import 'package:one_ummah/shared/components/dialogs/custom_animated_dialog/custom_animated_dialog.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:flutter/material.dart';

/// Shows a download confirmation dialog with consistent styling.
///
/// Returns `true` if the user confirmed the download, `false` otherwise.
Future<bool> showDownloadConfirmation({
  required BuildContext context,
  required String title,
  required String message,
  String? confirmText,
  String? cancelText,
  String customSvgIconPath = "",
  double iconSize = 48,
  DialogTransitionType animationType = DialogTransitionType.scale,
}) async {
  final l10n = context.l10n;
  final theme = Theme.of(context);

  final result = await ConfirmationDialog.show(
    context: context,
    cancelButtonBgColor: Colors.transparent,
    submitButtonBgColor: Colors.transparent,
    submitButtonTextColor: theme.colorScheme.primary,
    cancelButtonFontWeight: FontWeight.bold,
    submitButtonFontWeight: FontWeight.bold,
    title: title,
    message: message,
    confirmText: confirmText ?? l10n.download,
    isDestructive: false,
    customSvgIconPath: customSvgIconPath.isEmpty
        ? SvgPath.iconBook
        : customSvgIconPath,
    iconSize: iconSize,
    animationType: animationType,
    onConfirm: () {},
    cancelText: cancelText ?? l10n.cancel,
    overrideIconColor: false,
  );

  return result == true;
}
