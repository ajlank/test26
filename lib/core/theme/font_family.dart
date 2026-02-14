class FontFamily {
  FontFamily._();

  // UI Fonts
  static const String poppins = 'Poppins';
  static const String inter = 'Inter';
  static const String koho = 'Koho';
  static const String hindSiliguri = 'HindSiliguri';
  static const String kalpurush = 'Kalpurush';

  // Uthmani/Madani Fonts
  static const String alQalamQuranMajeed = 'AlQalamQuranMajeed';
  static const String amiriQuran = 'AmiriQuran';
  static const String kfgqHafs = 'KFGQHafs';
  static const String kitabRegular = 'KitabRegular';
  static const String lateef = 'Lateef';
  static const String meQuran = 'MeQuran';
  static const String uthmani = 'Uthmani';
  static const String digitalKhattQuranic = 'DigitalKhattQuranic';
  static const String digitalKhattV2 = 'DigitalKhattV2';
  static const String husrevHatti = 'HusrevHatti';

  // IndoPak/Asian Fonts
  static const String indoPakNastaleeq = 'IndoPakNastaleeq';
  static const String digitalKhattIndoPak = 'DigitalKhattIndoPak';
  static const String notoNastaliqUrdu = 'NotoNastaliqUrdu';
  static const String notoKufiArabic = 'NotoKufiArabic';

  // Special Fonts
  static const String surahName = 'SurahName';
}

// Dynamic app font selector to allow switching fonts by language.
// Default to Poppins; update at runtime based on current locale.
class DynamicFonts {
  DynamicFonts._();

  // Primary font that can be changed dynamically based on locale
  static String primary = FontFamily.poppins;

  // Can be changed based on locale or user preference
  static String get arabic => FontFamily.indoPakNastaleeq;
  static String get bangla => FontFamily.kalpurush;

  // Get font based on locale
  static String getFontForLocale(String languageCode) {
    switch (languageCode) {
      case 'bn':
        return FontFamily.kalpurush;
      case 'ar':
        return FontFamily.kfgqHafs;
      default:
        return FontFamily.poppins;
    }
  }
}
