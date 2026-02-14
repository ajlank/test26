import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_grade_entity.dart';
import 'package:one_ummah/features/hadith/shared/utils/hadith_color_utils.dart';
import 'package:one_ummah/shared/components/dialogs/custom_animated_dialog/custom_animated_dialog.dart';

/// Dialog widget to display hadith grade information
/// Displays grade name, description, and conditions from database
class DailyHadithGradeDetailsDialog extends StatelessWidget {
  const DailyHadithGradeDetailsDialog({
    super.key,
    required this.grade,
    required this.languageCode,
  });

  final HadithGradeEntity grade;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final TextTheme textTheme = theme.textTheme;

    final String gradeName = grade.getName(languageCode);
    final String? gradeDescription = grade.getDescription(languageCode);

    return Dialog(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(twentyPx),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: eighteenPx),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: fifteenPx,
          vertical: twentyPx,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SvgPicture.asset(
                  SvgPath.icStar,
                  height: twentySevenPx,
                  width: twentySevenPx,
                  colorFilter: ColorFilter.mode(
                    grade.colorHex.toColorOrDefault(),
                    BlendMode.srcIn,
                  ),
                ),
                gapW20,
                Expanded(
                  child: Text(
                    gradeName,
                    style: textTheme.titleLarge?.copyWith(
                      fontSize: context.headlineMediumFontSize,
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                InkWell(
                  onTap: () => context.navigatorPop<void>(),
                  borderRadius: radius8,
                  child: Padding(
                    padding: EdgeInsets.all(fivePx),
                    child: Icon(Icons.close, color: theme.iconTheme.color),
                  ),
                ),
              ],
            ),
            if (gradeDescription != null && gradeDescription.isNotEmpty) ...[
              gapH20,
              Text(
                gradeDescription,
                style: textTheme.bodyMedium?.copyWith(
                  fontSize: context.bodyMediumFontSize,
                  height: 1.5,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Show the dialog with grade data
  static Future<void> show({
    required BuildContext context,
    required HadithGradeEntity grade,
    String languageCode = 'en',
  }) async {
    if (!context.mounted) return;

    await showAnimatedDialog<void>(
      context: context,
      builder: (_) => DailyHadithGradeDetailsDialog(
        grade: grade,
        languageCode: languageCode,
      ),
      animationType: DialogTransitionType.scale,
      curve: Curves.fastOutSlowIn,
      barrierDismissible: true,
    );
  }
}
