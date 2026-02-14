import 'package:one_ummah/core/theme/font_family.dart';

/// Enum representing Arabic font script types
enum ArabicFontScript { uthmani, indoPak }

/// Enum representing all available Arabic fonts
enum ArabicFonts {
  // Uthmani/Madani fonts
  kfgqHafs,
  meQuran,
  amiriQuran,
  alQalamQuranMajeed,
  lateef,
  uthmani,
  kitabRegular,
  husrevHatti,
  digitalKhattQuranic,
  digitalKhattV2,

  // IndoPak/Asian fonts
  indoPakNastaleeq,
  digitalKhattIndoPak,
  notoNastaliqUrdu,
  notoKufiArabic,
}

/// Extension to get font properties
extension ArabicFontsExtension on ArabicFonts {
  /// Get the FontFamily constant for this font
  String get fontFamily =>
      arabicFontToFontFamilyMap[this] ?? FontFamily.amiriQuran;

  /// Get the display name for this font
  String get displayName => arabicFontToNameMap[this] ?? 'Unknown';

  /// Check if this is an Uthmani font
  bool get isUthmani => uthmaniMadaniFonts.contains(this);

  /// Check if this is an IndoPak font
  bool get isIndoPak => indoPakAsianFonts.contains(this);
}

/// List of Uthmani/Madani fonts
const List<ArabicFonts> uthmaniMadaniFonts = [
  ArabicFonts.kfgqHafs,
  ArabicFonts.meQuran,
  ArabicFonts.amiriQuran,
  ArabicFonts.alQalamQuranMajeed,
  ArabicFonts.lateef,
  ArabicFonts.uthmani,
  ArabicFonts.kitabRegular,
  ArabicFonts.husrevHatti,
  ArabicFonts.digitalKhattQuranic,
  ArabicFonts.digitalKhattV2,
];

/// List of IndoPak/Asian fonts
const List<ArabicFonts> indoPakAsianFonts = [
  ArabicFonts.indoPakNastaleeq,
  ArabicFonts.digitalKhattIndoPak,
  ArabicFonts.notoNastaliqUrdu,
  ArabicFonts.notoKufiArabic,
];

/// Map from ArabicFonts enum to FontFamily constant
const Map<ArabicFonts, String> arabicFontToFontFamilyMap = {
  // Uthmani fonts
  ArabicFonts.kfgqHafs: FontFamily.kfgqHafs,
  ArabicFonts.meQuran: FontFamily.meQuran,
  ArabicFonts.amiriQuran: FontFamily.amiriQuran,
  ArabicFonts.alQalamQuranMajeed: FontFamily.alQalamQuranMajeed,
  ArabicFonts.lateef: FontFamily.lateef,
  ArabicFonts.uthmani: FontFamily.uthmani,
  ArabicFonts.kitabRegular: FontFamily.kitabRegular,
  ArabicFonts.husrevHatti: FontFamily.husrevHatti,
  ArabicFonts.digitalKhattQuranic: FontFamily.digitalKhattQuranic,
  ArabicFonts.digitalKhattV2: FontFamily.digitalKhattV2,
  // IndoPak fonts
  ArabicFonts.indoPakNastaleeq: FontFamily.indoPakNastaleeq,
  ArabicFonts.digitalKhattIndoPak: FontFamily.digitalKhattIndoPak,
  ArabicFonts.notoNastaliqUrdu: FontFamily.notoNastaliqUrdu,
  ArabicFonts.notoKufiArabic: FontFamily.notoKufiArabic,
};

/// Map from ArabicFonts enum to display name
const Map<ArabicFonts, String> arabicFontToNameMap = {
  // Uthmani fonts
  ArabicFonts.kfgqHafs: 'KFGQ Hafs',
  ArabicFonts.meQuran: 'Me Quran',
  ArabicFonts.amiriQuran: 'Amiri Quran',
  ArabicFonts.alQalamQuranMajeed: 'Al Qalam Quran Majeed',
  ArabicFonts.lateef: 'Lateef',
  ArabicFonts.uthmani: 'Uthmani',
  ArabicFonts.kitabRegular: 'Kitab Regular',
  ArabicFonts.husrevHatti: 'Husrev Hatti',
  ArabicFonts.digitalKhattQuranic: 'Digital Khatt Quranic',
  ArabicFonts.digitalKhattV2: 'Digital Khatt V2',
  // IndoPak fonts
  ArabicFonts.indoPakNastaleeq: 'IndoPak Nastaleeq',
  ArabicFonts.digitalKhattIndoPak: 'Digital Khatt IndoPak',
  ArabicFonts.notoNastaliqUrdu: 'Noto Nastaliq Urdu',
  ArabicFonts.notoKufiArabic: 'Noto Kufi Arabic',
};

/// Get ArabicFonts enum from display name
ArabicFonts? arabicFontFromName(String name) {
  for (final entry in arabicFontToNameMap.entries) {
    if (entry.value == name) {
      return entry.key;
    }
  }
  return null;
}

/// Get font family from display name
String getFontFamilyFromName(String name) {
  final font = arabicFontFromName(name);
  if (font != null) {
    return arabicFontToFontFamilyMap[font] ?? FontFamily.amiriQuran;
  }
  return FontFamily.amiriQuran;
}
