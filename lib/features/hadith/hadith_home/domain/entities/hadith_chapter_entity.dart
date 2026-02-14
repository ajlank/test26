import 'package:equatable/equatable.dart';

/// Entity representing a Chapter within a Hadith Book
class HadithChapterEntity extends Equatable {
  final int chapterId;
  final String title;
  final String? hadisRange;

  const HadithChapterEntity({
    required this.chapterId,
    required this.title,
    this.hadisRange,
  });

  /// Parse hadis range to get start and end numbers
  /// Handles both ASCII (0-9) and Bengali (০-৯) numerals
  (int?, int?) getHadisRangeNumbers() {
    if (hadisRange == null || hadisRange!.isEmpty) {
      return (null, null);
    }

    // Convert Bengali numerals to ASCII numerals
    String normalized = _convertBengaliToAsciiNumerals(hadisRange!);

    final parts = normalized.split('-').map((s) => s.trim()).toList();
    if (parts.length == 2) {
      final start = int.tryParse(parts[0].replaceAll(RegExp(r'[^\d]'), ''));
      final end = int.tryParse(parts[1].replaceAll(RegExp(r'[^\d]'), ''));
      return (start, end);
    }
    return (null, null);
  }

  /// Converts Bengali numerals (০-৯) to ASCII numerals (0-9)
  static String _convertBengaliToAsciiNumerals(String text) {
    const bengaliDigits = '০১২৩৪৫৬৭৮৯';
    const asciiDigits = '0123456789';
    String result = text;
    for (int i = 0; i < bengaliDigits.length; i++) {
      result = result.replaceAll(bengaliDigits[i], asciiDigits[i]);
    }
    return result;
  }

  @override
  List<Object?> get props => [chapterId, title, hadisRange];
}
