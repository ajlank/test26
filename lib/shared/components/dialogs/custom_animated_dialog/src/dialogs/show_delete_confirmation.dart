import 'package:one_ummah/shared/components/dialogs/custom_animated_dialog/custom_animated_dialog.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:flutter/material.dart';

void showDeleteConfirmation({
  required BuildContext context,
  required String title,
  required String message,
  required Future<void> Function() onConfirm,
  String? confirmText,
  String? cancelText,
  bool isDestructive = true,
  String customSvgIconPath = "",
  double iconSize = 170,
  DialogTransitionType animationType = DialogTransitionType.scale,
  bool overrideIconColor = true,
}) {
  final l10n = context.l10n;
  ConfirmationDialog.show(
    context: context,
    cancelButtonBgColor: Colors.transparent,
    submitButtonBgColor: Colors.transparent,
    submitButtonTextColor: Theme.of(context).colorScheme.error,
    cancelButtonFontWeight: FontWeight.bold,
    submitButtonFontWeight: FontWeight.bold,
    title: title,
    message: message,
    confirmText: confirmText ?? l10n.delete,
    isDestructive: isDestructive,
    customSvgIconPath: customSvgIconPath,
    iconSize: iconSize,
    animationType: animationType,
    onConfirm: onConfirm,
    cancelText: cancelText ?? l10n.cancel,
    overrideIconColor: overrideIconColor,
  );
}
