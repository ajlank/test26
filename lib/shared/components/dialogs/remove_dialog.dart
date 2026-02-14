import 'package:flutter/material.dart';

import 'package:one_ummah/core/config/app_screen.dart' show DeviceExt;
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/buttons/action_button.dart';
import 'package:one_ummah/shared/components/dialogs/flutter_animated_dialog/src/animated_dialog.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// A dialog for confirming delete/remove actions with a visual illustration.
///
/// Displays a delete illustration, title, warning message, and Cancel/Delete
/// action buttons. Matches the design from Quran-Majeed.
class RemoveDialog extends StatelessWidget {
  const RemoveDialog({
    super.key,
    required this.title,
    this.description,
    required this.onRemove,
  });

  final String title;
  final String? description;
  final Future<void> Function() onRemove;

  /// Shows the RemoveDialog with scale animation.
  ///
  /// Returns `true` if the user confirmed deletion, `false` or `null` otherwise.
  static Future<bool?> show({
    required BuildContext context,
    required String title,
    String? description,
    required Future<void> Function() onRemove,
  }) async {
    return showAnimatedDialog<bool>(
      context: context,
      builder: (_) => RemoveDialog(
        title: title,
        description: description,
        onRemove: onRemove,
      ),
      animationType: DialogTransitionType.scale,
      curve: Curves.fastOutSlowIn,
      barrierDismissible: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppThemeColor themeColor = context.colors;

    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: twentyPx),
      elevation: 0,
      backgroundColor: themeColor.backgroundColor,
      shape: const RoundedRectangleBorder(borderRadius: radius20),
      child: ClipRRect(
        borderRadius: radius12,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgImage(
              SvgPath.icDeleteIllustration,
              height: 50.percentWidth,
              width: double.infinity,
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: eighteenPx,
                    ),
                  ),
                ),
                Text(
                  description ?? "You won't be able to recover this file",
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: themeColor.subTitleColor,
                    height: 1.8,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                gapH15,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ActionButton(
                      buttonText: context.l10n.cancel,
                      width: 130,
                      isFocused: false,
                      theme: theme,
                      color: themeColor.subTitleColor,
                      onTap: () => Navigator.of(context).pop(false),
                    ),
                    gapW15,
                    ActionButton(
                      buttonText: context.l10n.delete,
                      isError: true,
                      color: theme.colorScheme.error,
                      width: 130,
                      theme: theme,
                      onTap: () async {
                        if (context.mounted) context.navigatorPop<void>();
                        await onRemove();
                      },
                    ),
                  ],
                ),
                gapH20,
              ],
            ),
          ],
        ),
      ),
    );
  }
}
