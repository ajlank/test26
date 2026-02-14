import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/widgets/zakat_card_container.dart';
import 'package:one_ummah/shared/external_libs/custom_library/submit_button.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class ZakatFormTemplate extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Widget> fields;
  final VoidCallback onNext;

  const ZakatFormTemplate({
    super.key,
    required this.title,
    required this.subtitle,
    required this.fields,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final themeColor = context.colors;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          Container(
            color: themeColor.cardBgColor,
            width: double.infinity,
            padding: const EdgeInsets.only(
              top: sixteenPx,
              bottom: twentyPx,
              left: twentyPx,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: seventeenPx,
                    fontWeight: FontWeight.w600,
                    color: themeColor.titleColor,
                  ),
                ),
                gapH8,
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: fourteenPx,
                    color: themeColor.subTitleColor,
                  ),
                ),
              ],
            ),
          ),

          gapH24,

          // Fields Card
          Padding(
            padding: paddingH12,
            child: ZakatCardContainer(
              margin: EdgeInsets.zero,
              child: Column(
                children: [
                  ...fields,
                  gapH4,
                  SubmitButton(
                    onTap: onNext,
                    title: 'Next',
                    svgPicture: const SvgImage(SvgPath.icNext),
                    buttonColor: themeColor.primaryColor,
                    buttonRadius: sixPx,
                    textColor: themeColor.primaryColor1,
                    svgPictureRight: true,
                  ),
                ],
              ),
            ),
          ),
          // Extra bottom space
          gapH32,
        ],
      ),
    );
  }
}
