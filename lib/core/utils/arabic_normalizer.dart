class ArabicNormalizer {
  ArabicNormalizer._();

  static const Map<String, String> _diacriticsMap = {
    '\u064B': '',
    '\u064C': '',
    '\u064D': '',
    '\u064E': '',
    '\u064F': '',
    '\u0650': '',
    '\u0651': '',
    '\u0652': '',
    '\u0653': '',
    '\u0654': '',
    '\u0655': '',
    '\u0656': '',
    '\u0657': '',
    '\u0658': '',
    '\u0670': '',
    '\u06D6': '',
    '\u06D7': '',
    '\u06D8': '',
    '\u06D9': '',
    '\u06DA': '',
    '\u06DB': '',
    '\u06DC': '',
    '\u06DD': '',
    '\u06DE': '',
    '\u06DF': '',
    '\u06E0': '',
    '\u06E1': '',
    '\u06E2': '',
    '\u06E3': '',
    '\u06E4': '',
    '\u06E5': '',
    '\u06E6': '',
    '\u06E7': '',
    '\u06E8': '',
    '\u06E9': '',
    '\u06EA': '',
    '\u06EB': '',
    '\u06EC': '',
    '\u06ED': '',
  };

  static const Map<String, String> _letterStandardizationMap = {
    '\u0622': '\u0627',
    '\u0623': '\u0627',
    '\u0625': '\u0627',
    '\u0671': '\u0627',

    '\u0649': '\u064A',
    '\u06CC': '\u064A',
    '\u06CD': '\u064A',
    '\u06CE': '\u064A',

    '\u06C1': '\u0647',
    '\u06C2': '\u0647',
    '\u06BE': '\u0647',

    '\u06A9': '\u0643',
    '\u06AA': '\u0643',
    '\u06AB': '\u0643',

    '\u0624': '\u0648',
    '\u06C4': '\u0648',
    '\u06C5': '\u0648',

    '\u06C3': '\u062A',
    '\u06C0': '\u062A',

    '\u06F0': '\u0030',
    '\u06F1': '\u0031',
    '\u06F2': '\u0032',
    '\u06F3': '\u0033',
    '\u06F4': '\u0034',
    '\u06F5': '\u0035',
    '\u06F6': '\u0036',
    '\u06F7': '\u0037',
    '\u06F8': '\u0038',
    '\u06F9': '\u0039',

    '\u0660': '\u0030',
    '\u0661': '\u0031',
    '\u0662': '\u0032',
    '\u0663': '\u0033',
    '\u0664': '\u0034',
    '\u0665': '\u0035',
    '\u0666': '\u0036',
    '\u0667': '\u0037',
    '\u0668': '\u0038',
    '\u0669': '\u0039',
  };

  static String removeDiacritics(String text) {
    if (text.isEmpty) return text;

    String result = text;

    for (final entry in _diacriticsMap.entries) {
      result = result.replaceAll(entry.key, entry.value);
    }

    return result;
  }

  static String standardizeLetters(String text) {
    if (text.isEmpty) return text;

    String result = text;

    for (final entry in _letterStandardizationMap.entries) {
      result = result.replaceAll(entry.key, entry.value);
    }

    return result;
  }

  static String normalizeWhitespace(String text) {
    if (text.isEmpty) return text;

    return text
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim()
        .replaceAll('؟', '?')
        .replaceAll('،', ',')
        .replaceAll('؛', ';')
        .replaceAll('٪', '%')
        .replaceAll('\u200C', '')
        .replaceAll('\u200D', '')
        .replaceAll('\u200E', '')
        .replaceAll('\u200F', '')
        .replaceAll('\u202A', '')
        .replaceAll('\u202B', '')
        .replaceAll('\u202C', '')
        .replaceAll('\u202D', '')
        .replaceAll('\u202E', '')
        .replaceAll('\u2066', '')
        .replaceAll('\u2067', '')
        .replaceAll('\u2068', '')
        .replaceAll('\u2069', '');
  }

  static String normalize(String text) {
    if (text.isEmpty) return text;

    String result = text;

    result = removeDiacritics(result);
    result = standardizeLetters(result);
    result = normalizeWhitespace(result);

    result = result.toLowerCase();

    return result;
  }

  static String normalizeForSearch(String text) {
    if (text.isEmpty) return text;

    String result = normalize(text);

    final stopWords = [
      'في',
      'من',
      'الي',
      'علي',
      'عن',
      'مع',
      'بعد',
      'قبل',
      'حتي',
      'لكن',
      'او',
      'ام',
      'ان',
      'ان',
      'كان',
      'كانت',
      'يكون',
      'تكون',
      'هذا',
      'هذه',
      'ذلك',
      'تلك',
      'الذي',
      'التي',
      'الذين',
      'اللذان',
      'اللتان',
      'اللواتي',
      'اللائي',
    ];

    for (final stopWord in stopWords) {
      result = result.replaceAll(' $stopWord ', ' ');

      if (result.startsWith('$stopWord ')) {
        result = result.substring(stopWord.length + 1);
      }
      if (result.endsWith(' $stopWord')) {
        result = result.substring(0, result.length - stopWord.length - 1);
      }

      if (result == stopWord) {
        result = '';
      }
    }

    result = result.replaceAll(RegExp(r'\s+'), ' ').trim();

    return result;
  }

  static bool containsArabic(String text) {
    if (text.isEmpty) return false;

    for (int i = 0; i < text.length; i++) {
      final codeUnit = text.codeUnitAt(i);

      if ((codeUnit >= 0x0600 && codeUnit <= 0x06FF) ||
          (codeUnit >= 0x0750 && codeUnit <= 0x077F)) {
        return true;
      }
    }

    return false;
  }
}
