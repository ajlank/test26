import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_language_service.dart';
import '../models/content_card_theme.dart';

class ContentCardNarrator extends StatelessWidget {
  final String narratorText;

  final ContentCardTheme theme;

  const ContentCardNarrator({
    super.key,
    required this.narratorText,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    // Get the hadith language service to determine the current language
    final hadithLanguageService = locate<HadithLanguageService>();

    // If Bengali, append "থেকে বর্ণিত" (narrated by) to the narrator text
    // For English, the narrator text already contains "narrated by" from the database
    final displayText = hadithLanguageService.isBengali
        ? '$narratorText থেকে বর্ণিতঃ'
        : narratorText;

    return Padding(
      padding: theme.contentPadding,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          displayText,
          style: theme.narratorStyle.copyWith(fontWeight: FontWeight.w600),
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.left,
        ),
      ),
    );
  }
}
