/// Enum representing the type of copy operation
enum CopyType {
  /// Copy both Arabic text and translation
  normalCopy,

  /// Copy only the translation text
  translationCopy,

  /// Copy only the Arabic text
  arabicCopy,
}

/// Entity representing a copy operation result
class CopyEntity {
  final String arabicText;
  final String translationText;
  final CopyType copyType;
  final int startAyah;
  final int endAyah;
  final String surahName;

  const CopyEntity({
    required this.arabicText,
    required this.translationText,
    required this.copyType,
    required this.startAyah,
    required this.endAyah,
    required this.surahName,
  });

  /// Returns the formatted text based on the copy type
  String get formattedText {
    switch (copyType) {
      case CopyType.normalCopy:
        return arabicText;
      case CopyType.translationCopy:
        return translationText;
      case CopyType.arabicCopy:
        return arabicText;
    }
  }
}
