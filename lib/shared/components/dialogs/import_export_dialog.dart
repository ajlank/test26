import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart'
    hide sixteenPx, fourPx, twentyPx;
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/dialogs/flutter_animated_dialog/src/animated_dialog.dart';

/// A shared import/export dialog widget that can be used across different features
/// (Quran collections, Dua collections, etc.).
///
/// Uses the app's primaryColor instead of feature-specific colors.
class ImportExportDialog extends StatelessWidget {
  const ImportExportDialog({
    super.key,
    required this.onImportSelected,
    required this.onExportSelected,
  });

  final VoidCallback onImportSelected;
  final VoidCallback onExportSelected;

  /// Shows the import/export dialog with animated transition.
  ///
  /// [context] - The build context
  /// [onImportSelected] - Callback when import button is tapped
  /// [onExportSelected] - Callback when export button is tapped
  static Future<void> show({
    required BuildContext context,
    required VoidCallback onImportSelected,
    required VoidCallback onExportSelected,
  }) async {
    await showAnimatedDialog<void>(
      context: context,
      builder: (_) => ImportExportDialog(
        onImportSelected: onImportSelected,
        onExportSelected: onExportSelected,
      ),
      animationType: DialogTransitionType.scale,
      curve: Curves.fastOutSlowIn,
      barrierDismissible: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final l10n = context.l10n;

    return Dialog(
      insetPadding: paddingH20,
      elevation: 0,
      shape: const RoundedRectangleBorder(borderRadius: radius10),
      child: Container(
        decoration: const BoxDecoration(borderRadius: radius6),
        height: 50.percentHeight,
        child: ClipRRect(
          child: Stack(
            children: [
              // Background SVG
              Align(
                alignment: Alignment.bottomCenter,
                child: SizedBox(
                  width: AppScreen.width,
                  height: 35.percentHeight,
                  child: SvgPicture.asset(
                    SvgPath.dialogBg,
                    width: AppScreen.width,
                    fit: BoxFit.fill,
                    colorFilter: ColorFilter.mode(
                      theme.primaryColor.withValues(alpha: 0.085),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              // Main Icon
              Align(
                alignment: Alignment.topCenter,
                child: SvgPicture.asset(
                  SvgPath.icImportExport,
                  fit: BoxFit.cover,
                  height: 40.percentWidth,
                ),
              ),
              // Content
              Padding(
                padding: EdgeInsets.only(top: sixteenPx),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      gapH16,
                      // Instruction Text
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: twentyPx,
                          vertical: fourPx,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontSize: context.headlineMediumFontSize,
                                  height: 1.5,
                                  color: theme.textTheme.bodyMedium?.color,
                                ),
                                children: [
                                  TextSpan(text: l10n.exportDialogMessage1),
                                  TextSpan(
                                    text: l10n.exportDialogExportWord,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  TextSpan(text: l10n.exportDialogMessage2),
                                ],
                              ),
                            ),

                            gapH16,

                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontSize: context.headlineMediumFontSize,
                                  height: 1.5,
                                  color: theme.textTheme.bodyMedium?.color,
                                ),
                                children: [
                                  TextSpan(text: l10n.exportDialogMessage3),
                                  TextSpan(
                                    text: l10n.exportDialogImportWord,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  TextSpan(text: l10n.exportDialogMessage4),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      gapH20,
                      // Action Buttons Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Import Button
                          InkWell(
                            onTap: () {
                              context.navigatorPop<void>();
                              onImportSelected();
                            },
                            child: Container(
                              width: 35.percentWidth,
                              alignment: Alignment.center,
                              padding: paddingV12,
                              decoration: BoxDecoration(
                                color: theme.primaryColor.withValues(
                                  alpha: 0.7,
                                ),
                                borderRadius: radius5,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    l10n.importButton,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: AppColor.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  gapW15,
                                  SvgPicture.asset(SvgPath.icImport),
                                ],
                              ),
                            ),
                          ),
                          gapW12,
                          // Export Button
                          InkWell(
                            onTap: () {
                              context.navigatorPop<void>();
                              onExportSelected();
                            },
                            child: Container(
                              alignment: Alignment.center,
                              width: 35.percentWidth,
                              padding: paddingV12,
                              decoration: BoxDecoration(
                                color: theme.primaryColor,
                                borderRadius: radius5,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    l10n.exportButton,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: AppColor.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  gapW15,
                                  SvgPicture.asset(SvgPath.icExport),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      gapH20,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
