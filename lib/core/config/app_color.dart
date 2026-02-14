import 'package:flutter/material.dart';

/// AppColor defines all color constants used throughout the application.
/// Contains light and dark theme variants for comprehensive theming support.
class AppColor {
  AppColor._();

  ///////////////////////////Light Colors///////////////////////
  // Primary color shades (12-step scale)
  static const Color primaryColorLight01 = Color(0xFFFDFEFE);
  static const Color primaryColorLight05 = Color(0xFFF4F9F7);
  static const Color primaryColorLight10 = Color(0xFFEAF2EF);
  static const Color primaryColorLight20 = Color(0xFFD4E6DF);
  static const Color primaryColorLight30 = Color(0xFFBFD9D0);
  static const Color primaryColorLight40 = Color(0xFFA9CCC0);
  static const Color primaryColorLight50 = Color(0xFF94C0B0);
  static const Color primaryColorLight60 = Color(0xFF7EB3A0);
  static const Color primaryColorLight70 = Color(0xFF69A690);
  static const Color primaryColorLight80 = Color(0xFF539981);
  static const Color primaryColorLight90 = Color(0xFF3E8D71);
  static const Color primaryColorLight100 = Color(0xFF288061);

  // Alias for primary color
  static const Color primaryColorLight = primaryColorLight100;

  // Background and surface colors
  static const Color backgroundColorLight = Color(0xFFFDFEFE);
  static const Color navbarBgLight = Color(0xFFFDFEFE);
  static const Color secondaryColorLight = Color(0xFF94C0B0);
  static const Color iconShadeColorLight = Color(0xFFD4E6DF);
  static const Color shadeColorLight = Color(0xFFEAF2EF);

  // Text Colors
  static const Color textPrimaryColorLight = Color(0xFF282E29);
  static const Color textSecondaryColorLight = Color(0xFF686D69);
  static const Color titleColorLight = Color(0xFF282E29);
  static const Color subTitleColorLight = Color(0xFF686D69);
  static const Color sectionTitleColorLight = Color(0xFF282E29);
  static const Color logoTextColorLight = Color(0xFF282E29);

  // Input Colors
  static const Color inputBackgroundColor1 = Color(0xFFF6F6F6);
  static const Color inputBackgroundColor2 = Color(0xFFE8E8E8);
  static const Color inputBackgroundSelectedColor = Color(0xFFFFFFFF);
  static const Color lightBorderColor = Color(0xFF686D69);
  static const Color darkBorderColor = Color(0xFF000000);

  // Button Colors
  static const Color primaryButtonColorLight = primaryColorLight100;
  static const Color buttonTextColorLight = Color(0xFFFBFFFB);
  static const Color secondaryButtonBgColorLight = Color(0xFFDBDBDB);
  static const Color secondaryButtonTextColorLight = Color(0xFF3D4953);

  // Incomplete/Completed state colors
  static const Color incompleteButtonBgColorLight = primaryColorLight05;
  static const Color completedButtonBgColorLight = primaryColorLight100;
  static const Color incompleteIconColorLight = Colors.black38;
  static const Color completedIconColorLight = Colors.white;
  static const Color completedTextColorLight = Colors.white;

  // Card Colors
  static const Color cardBgColorLight = Color(0xFFFFFFFF);
  static const Color cardShadowColorLight = Color(0x1A000000);

  // Gradient colors
  static const Color gradientTopColorLight = Color(0xFFEAF2EF);
  static const Color gradientBottom1ColorLight = Color(0xFFEAF2EF);
  static const Color gradientBottom2ColorLight = Color(0xFFF5F5F5);
  static const Color gradientBottom3ColorLight = Color(0xFFEAF2EF);
  static const Color mosqueTopColorLight = Color(0xFFD4E6DF);
  static const Color cloudColorLight = Color(0xFFFFFFFF);

  static const Color gradientTopLight = Color(0xFFF4F9F7);
  static const Color gradientBottomLight = Color(0xFFFDFEFE);

  // Feature card colors
  static const Color cardBg1ColorLight = Color(0xFF94C0B0);
  static const Color cardBg2ColorLight = Color(0xFF69A690);

  static const Color questionBankCardColorLight = Color(0xFFFFFFFF);

  // Last Read colors
  static const Color lastReadFillColorLight = Color(0xFF4989E9);
  static const Color lastReadShadeColorLight = Color(0xFFE0EDF8);
  static const Color lastReadBorderColorLight = Color(0xFFC9DEF6);

  // Self Ruqyah colors
  static const Color selfRuqyahFillColorLight = Color(0xFF288061);
  static const Color selfRuqyahShadeColorLight = Color(0xFFEAF2EF);
  static const Color selfRuqyahBorderColorLight = Color(0xFFD4E6DF);

  // Books colors
  static const Color booksFillColorLight = Color(0xFFC36839);
  static const Color booksShadeColorLight = Color(0xFFDCF0E1);
  static const Color booksBorderColorLight = Color(0xFFC2E4CB);

  // Prayer Times colors
  static const Color prayerTimesFillColorLight = Color(0xFF8450EC);
  static const Color prayerTimesShadeColorLight = Color(0xFFE9E6F9);
  static const Color prayerTimesBorderColorLight = Color(0xFFDAD1F7);

  // Other Apps colors
  static const Color otherAppsFillColorLight = Color(0xFF277BC0);
  static const Color otherAppsShadeColorLight = Color(0xFFDBEBF2);
  static const Color otherAppsBorderColorLight = Color(0xFFC0DAEB);

  // Support Us colors
  static const Color supportUsFillColorLight = Color(0xFFE0144C);
  static const Color supportUsShadeColorLight = Color(0xFFF7DCE1);
  static const Color supportUsBorderColorLight = Color(0xFFF4BECB);

  // Audio colors
  static const Color audioFillColorLight = Color(0xFFFF6B35);
  static const Color audioShadeColorLight = Color(0xFFFFE8DD);
  static const Color audioBorderColorLight = Color(0xFFFFD1C1);

  // Video colors
  static const Color videoFillColorLight = Color(0xFFE91E63);
  static const Color videoShadeColorLight = Color(0xFFFCE4EC);
  static const Color videoBorderColorLight = Color(0xFFF8BBD9);

  // Tasbih colors
  static const Color tasbihFillColorLight = Color(0xFF17B9A6);
  static const Color tasbihShadeColorLight = Color(0xFFE0F7F4);
  static const Color tasbihBorderColorLight = Color(0xFFB2EBE5);

  ///////////////////////////Dark Colors///////////////////////
  // Primary color shades (12-step scale)
  static const Color primaryColorDark100 = Color(0xFF288061);
  static const Color primaryColorDark90 = Color(0xFF247357);
  static const Color primaryColorDark80 = Color(0xFF20664E);
  static const Color primaryColorDark70 = Color(0xFF1C5A44);
  static const Color primaryColorDark60 = Color(0xFF184D3A);
  static const Color primaryColorDark50 = Color(0xFF144031);
  static const Color primaryColorDark40 = Color(0xFF103327);
  static const Color primaryColorDark30 = Color(0xFF0C261D);
  static const Color primaryColorDark20 = Color(0xFF081A13);
  static const Color primaryColorDark10 = Color(0xFF040D0A);
  static const Color primaryColorDark05 = Color(0xFF020605);
  static const Color primaryColorDark01 = Color(0xFF000101);

  // Alias for primary color
  static const Color primaryColorDark = primaryColorDark100;

  // Background and surface colors
  static const Color backgroundColorDark = Color(0xFF000101);
  static const Color navbarBgDark = Color(0xFF040D0A);
  static const Color secondaryColorDark = Color(0xFF94C0B0);
  static const Color iconShadeColorDark = Color(0xFF081A13);
  static const Color shadeColorDark = Color(0xFF040D0A);

  // Text Colors
  static const Color textPrimaryColorDark = Color(0xFF94C0B0);
  static const Color textSecondaryColorDark = Color(0xFF7EB3A0);
  static const Color titleColorDark = Color(0xFF94C0B0);
  static const Color subTitleColorDark = Color(0xFF7EB3A0);
  static const Color sectionTitleColorDark = Color(0xFFFFFFFF);
  static const Color logoTextColorDark = Color(0xFFFFFFFF);

  // Button Colors
  static const Color primaryButtonColorDark = Color(0xFF040D0A);
  static const Color buttonTextColorDark = Color(0xFFFDFEFE);
  static const Color secondaryButtonBgColorDark = Color(0xFF103327);
  static const Color secondaryButtonTextColorDark = Color(0xFF94C0B0);

  // Incomplete/Completed state colors
  static const Color incompleteButtonBgColorDark = primaryColorDark10;
  static const Color completedButtonBgColorDark = primaryColorDark40;
  static const Color incompleteIconColorDark = Colors.white24;
  static const Color completedIconColorDark = Colors.white;
  static const Color completedTextColorDark = Colors.white;

  // Card Colors
  static const Color cardBgColorDark = Color(0xFF040D0A);
  static const Color cardShadowColorDark = Color(0x40000000);

  ///////////////////////////Common Colors///////////////////////
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color hardBlue = Color(0xFF337FEF);
  static const Color transparent = Colors.transparent;

  // Alpha variants
  static const Color black87 = Colors.black87;
  static const Color black54 = Colors.black54;
  static const Color black38 = Colors.black38;
  static const Color white24 = Colors.white24;

  // Grey shades
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey600 = Color(0xFF757575);

  // Semantic Colors
  static const Color successColor = Color(0xFF4CAF50);
  static const Color errorColor = Color(0xFFE53935);
  static const Color warningColor = Color(0xFFFFA726);
  static const Color infoColor = Color(0xFF29B6F6);

  // Hadith grade colors
  static const Color hadithSahihColor = Color(
    0xFF4CAF50,
  ); // Green for authentic
  static const Color hadithHasanColor = Color(0xFFFFA726); // Orange for good
  static const Color hadithDaifColor = Color(0xFFE53935); // Red for weak
  static const Color hadithUnknownColor = Color(0xFF9E9E9E); // Grey for unknown

  // Hadith grade colors - Darker variants for better contrast with white text
  static const Color hadithSahihColorDark = Color(0xFF2E7D32); // Dark green
  static const Color hadithHasanColorDark = Color(0xFFEF6C00); // Dark orange
  static const Color hadithDaifColorDark = Color(0xFFC62828); // Dark red

  // Text colors (for app_text_styles)
  static const Color darkTextColor = Color(0xFF2F3E35);
  static const Color mutedTextColor = Color(0xFF6B7280);

  // Overlay colors
  static const Color overlayDark = Color(0xBF000000); // black with 0.75 alpha
  static const Color overlayLight = Color(0x33000000); // black with 0.2 alpha
  static const Color dialogBarrierColor = Colors.black54;

  // Share Button Gradients
  static const List<Color> shareButtonGradients = [
    Color(0xFF288061),
    Color(0xFF94C0B0),
  ];

  // Support Us Theme Colors (for Support Us feature)
  static const Color supportUsPrimaryGreen = Color(0xFF1C5A44);
  static const Color supportUsButtonGreen = Color(0xFF288061);
  static const Color supportUsLightGreenBackground = Color(0xFFEAF2EF);
  static const Color supportUsIconBackground = Color(0xFFF4F9F7);
  static const Color supportUsBulletColor = Color(0xFF94C0B0);
  static const Color supportUsBackgroundColor = Color(0xFFFDFEFE);
  static const Color supportUsTextColor = Color(0xFF4B5563);
  static const Color supportUsTextDark = Color(0xFF1F2937);
  static const Color supportUsTextLight = Color(0xFF6B7280);

  // Hadith App Background
  static const Color hadithAppBackgroundColor = Color(0xFFF5F5F5);

  // Task Card Colors
  static const Color taskCardOrange = Color(0xFFFECA6E);
  static const Color taskCardGreen = Color(0xFF7CEDA3);
  static const Color taskCardPurple = Color(0xFFA19AFC);
  static const Color taskCardYellow = Color(0xFFFFEAA8);
  static const Color taskCardRed = Color(0xFFFAB0A0);
  static const Color taskCardBlue = Color(0xFF74B9FF);

  // Info section background colors
  static const Color taskCardInfoBgLight = Color(
    0x12000000,
  ); // ~7% opacity black
  static const Color taskCardInfoBgDark = Color(
    0x1AFFFFFF,
  ); // ~10% opacity white

  // Home App Bar
  static const Color homeAppBarBgColor = Color(0xFF06985C);
  static const Color homePrayerTimeColor = Color(0xFFF8F6D2);
  // Names of Allah colors (Light)
  static const Color namesOfAllahIconColorLight = Color(0xFF3D4953);
  static const Color namesOfAllahBodyBgColorLight = Color(0xFFF4F4F4);
  static const Color namesOfAllahNumberCircleBgColorLight = Color(0xFFEBF7F3);
  static const Color namesOfAllahNumberTextColorLight = Color(0xFF36B084);
  static const Color namesOfAllahCardBgColorLight = Color(0xFFFFFFFF);

  //names of Allah color Dark
  static const Color namesOfAllahIconColorDark = Color(0xFFB0BEC5);
  static const Color namesOfAllahBodyBgColorDark = Color(0xFF1A1A1A);
  static const Color namesOfAllahNumberCircleBgColorDark = Color(0xFF1C3A2E);
  static const Color namesOfAllahNumberTextColorDark = Color(0xFF4CAF82);
  static const Color namesOfAllahCardBgColorDark = Color(0xFF2A2A2A);

  //hajj videos color

  //video color
  static const Color videoCardColor = Color(0xFFD8D8D8);
  static const Color liveTitle = Color(0xFFFF1313);
  static const Color timerBg = Color(0xFF323B39);
  static const Color appBarTitleColor = Color(0xFF3D4953);

  // Hajj Videos Colors
  static const Color hajjVideosScaffoldBgLight = Color(0xFFF9F9F9);
  static const Color hajjVideosPrimaryTextLight = Color(0xFF2D3748);
  static const Color hajjVideosPlaceholderBgLight = Color(0xFF4A4A4A);
  static const Color hajjVideosSubtitleLight = Color(0xFF545E67);
  static const Color hajjVideosControllerBgLight = Color(0xFF202C2A);
  static const Color hajjVideosProgressBgLight = Color(0x66FFFFFF);

  // Hadith Import/Export
  static const Color hadithImportButtonColor = Color(0xFFD88913);

  // Hadith Hex Color (for subcategory/chapter hexagonal badges)
  static const Color hadithHexColor = Color(0xff1AA483);

  // Dua Circle Colors (hadith colors)
  static const Color duaCircleBgColor = Color(0xFFF2F9EF);
  static const Color duaCircleBorderColor = Color(0xFFE1EBE1);
  static const Color duaCircleTextColor = Color(0xFF417360);

  // Quran colors
  static const Color quranPrimaryColor = Color(0xFF37B086);

  // Tafsir Speed Dial Button Colors
  static const Color tafsirNoteButtonColor = Color(0xFF4CAF50); // Green (sobuj)
  static const Color tafsirCopyButtonColor = Color(
    0xFFFFC107,
  ); // Yellow (holud)
  static const Color tafsirShareButtonColor = Color(0xFF2196F3); // Blue (nil)
  static const Color tafsirButtonIconColor = Color(0xFFFFFFFF); // White (sada)
  static const Color salahColorLight = Color(0xFFffd671);
}
