import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/names_of_allah/domain/entities/allah_name_entity.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar_widget.dart';

class AllahNameDetailPage extends StatelessWidget {
  final AllahNameEntity name;

  const AllahNameDetailPage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    final contextColor = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: contextColor.namesOfAllahBodyBgColor,
      appBar: CustomAppBar(
        title: name.transliteration,
        centerTitle: true,
        backgroundColor: contextColor.namesOfAllahBodyBgColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(twentyPixels),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Number badge
            Center(
              child: Container(
                width: fiftyPx,
                height: fiftyPx,
                decoration: BoxDecoration(
                  color: contextColor.namesOfAllahNumberCircleBgColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    name.id.toString(),
                    style: textTheme.headlineSmall?.copyWith(
                      color: contextColor.namesOfAllahNumberTextColor,
                      fontFamily: FontFamily.poppins,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
            gapH24,

            // Arabic name - large and centered
            Container(
              padding: const EdgeInsets.all(twentyFourPx),
              decoration: BoxDecoration(
                color: contextColor.namesOfAllahCardBgColor,
                borderRadius: BorderRadius.circular(sixteenPx),
              ),
              child: Text(
                name.arabic,
                style: textTheme.displayMedium?.copyWith(
                  fontFamily: FontFamily.meQuran,
                  color: contextColor.namesOfAllahNumberTextColor,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
              ),
            ),
            gapH16,

            // Transliteration
            Container(
              padding: const EdgeInsets.all(sixteenPx),
              decoration: BoxDecoration(
                color: contextColor.namesOfAllahCardBgColor,
                borderRadius: BorderRadius.circular(twelvePx),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Transliteration',
                    style: textTheme.labelMedium?.copyWith(
                      color: contextColor.subTitleColor,
                      fontFamily: FontFamily.poppins,
                    ),
                  ),
                  gapH8,
                  Text(
                    name.transliteration,
                    style: textTheme.titleLarge?.copyWith(
                      color: contextColor.textPrimaryColor,
                      fontFamily: FontFamily.poppins,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            gapH12,

            // Meaning
            Container(
              padding: const EdgeInsets.all(sixteenPx),
              decoration: BoxDecoration(
                color: contextColor.namesOfAllahCardBgColor,
                borderRadius: BorderRadius.circular(twelvePx),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Meaning',
                    style: textTheme.labelMedium?.copyWith(
                      color: contextColor.subTitleColor,
                      fontFamily: FontFamily.poppins,
                    ),
                  ),
                  gapH8,
                  Text(
                    name.meaning,
                    style: textTheme.titleMedium?.copyWith(
                      color: contextColor.textPrimaryColor,
                      fontFamily: FontFamily.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            gapH12,

            // Explanation
            Container(
              padding: const EdgeInsets.all(sixteenPx),
              decoration: BoxDecoration(
                color: contextColor.namesOfAllahCardBgColor,
                borderRadius: BorderRadius.circular(twelvePx),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Explanation',
                    style: textTheme.labelMedium?.copyWith(
                      color: contextColor.subTitleColor,
                      fontFamily: FontFamily.poppins,
                    ),
                  ),
                  gapH8,
                  Text(
                    name.explanation,
                    style: textTheme.bodyLarge?.copyWith(
                      color: contextColor.textPrimaryColor,
                      fontFamily: FontFamily.poppins,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
            gapH20Pixels,
          ],
        ),
      ),
    );
  }
}
