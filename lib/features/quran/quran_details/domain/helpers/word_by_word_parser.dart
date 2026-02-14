import 'package:one_ummah/features/quran/quran_details/domain/entities/word_by_word_entity.dart';

/// Helper class to parse Arabic text and translations into word-by-word format
///
/// This parser splits Arabic text and matches it with corresponding translations
class WordByWordParser {
  WordByWordParser._();

  static final Map<String, List<WordByWordEntity>> _parsedCache = {};

  /// Word-by-word mapping data for demo purposes
  /// In production, this should come from a database or API
  static const Map<String, List<Map<String, String>>> _wordMappings = {
    // Surah Al-Fatiha, Ayah 1
    'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ': [
      {'arabic': 'بِسْمِ', 'translation': 'In (the) name'},
      {'arabic': 'ٱللَّهِ', 'translation': '(of) Allah'},
      {'arabic': 'ٱلرَّحْمَٰنِ', 'translation': 'the Entirely Merciful'},
      {'arabic': 'ٱلرَّحِيمِ', 'translation': 'the Especially Merciful'},
    ],

    // Surah Al-Fatiha, Ayah 2
    'ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَٰلَمِينَ': [
      {'arabic': 'ٱلْحَمْدُ', 'translation': '[All] praise'},
      {'arabic': 'لِلَّهِ', 'translation': '[is due] to Allah'},
      {'arabic': 'رَبِّ', 'translation': 'Lord'},
      {'arabic': 'ٱلْعَٰلَمِينَ', 'translation': '(of) the worlds'},
    ],

    // Surah Al-Fatiha, Ayah 3
    'ٱلرَّحْمَٰنِ ٱلرَّحِيمِ': [
      {'arabic': 'ٱلرَّحْمَٰنِ', 'translation': 'The Entirely Merciful'},
      {'arabic': 'ٱلرَّحِيمِ', 'translation': 'the Especially Merciful'},
    ],

    // Surah Al-Fatiha, Ayah 4
    'مَٰلِكِ يَوْمِ ٱلدِّينِ': [
      {'arabic': 'مَٰلِكِ', 'translation': 'Master'},
      {'arabic': 'يَوْمِ', 'translation': '(of the) Day'},
      {'arabic': 'ٱلدِّينِ', 'translation': '(of) Judgment'},
    ],

    // Surah Al-Fatiha, Ayah 5
    'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ': [
      {'arabic': 'إِيَّاكَ', 'translation': 'You alone'},
      {'arabic': 'نَعْبُدُ', 'translation': 'we worship'},
      {'arabic': 'وَإِيَّاكَ', 'translation': 'and You alone'},
      {'arabic': 'نَسْتَعِينُ', 'translation': 'we ask for help'},
    ],

    // Surah Al-Fatiha, Ayah 6
    'ٱهْدِنَا ٱلصِّرَٰطَ ٱلْمُسْتَقِيمَ': [
      {'arabic': 'ٱهْدِنَا', 'translation': 'Guide us'},
      {'arabic': 'ٱلصِّرَٰطَ', 'translation': '(to) the path'},
      {'arabic': 'ٱلْمُسْتَقِيمَ', 'translation': 'the straight'},
    ],

    // Surah Al-Fatiha, Ayah 7
    'صِرَٰطَ ٱلَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ ٱلْمَغْضُوبِ عَلَيْهِمْ وَلَا ٱلضَّآلِّينَ':
        [
          {'arabic': 'صِرَٰطَ', 'translation': '(The) path'},
          {'arabic': 'ٱلَّذِينَ', 'translation': '(of) those'},
          {'arabic': 'أَنْعَمْتَ', 'translation': 'You have favored'},
          {'arabic': 'عَلَيْهِمْ', 'translation': 'upon them'},
          {'arabic': 'غَيْرِ', 'translation': 'not (of)'},
          {'arabic': 'ٱلْمَغْضُوبِ', 'translation': 'those who earned wrath'},
          {'arabic': 'عَلَيْهِمْ', 'translation': 'on them'},
          {'arabic': 'وَلَا', 'translation': 'and not (of)'},
          {'arabic': 'ٱلضَّآلِّينَ', 'translation': 'those who go astray'},
        ],

    // Surah Al-Baqarah (The Cow), Ayah 1
    'الٓمٓ': [
      {'arabic': 'الٓمٓ', 'translation': 'Alif Lam Meem'},
    ],

    // Surah Al-Baqarah, Ayah 2
    'ذَٰلِكَ ٱلْكِتَٰبُ لَا رَيْبَ ۛ فِيهِ ۛ هُدًى لِّلْمُتَّقِينَ': [
      {'arabic': 'ذَٰلِكَ', 'translation': 'This (is)'},
      {'arabic': 'ٱلْكِتَٰبُ', 'translation': 'the Book'},
      {'arabic': 'لَا', 'translation': 'no'},
      {'arabic': 'رَيْبَ', 'translation': 'doubt'},
      {'arabic': 'فِيهِ', 'translation': 'in it'},
      {'arabic': 'هُدًى', 'translation': 'a guidance'},
      {
        'arabic': 'لِّلْمُتَّقِينَ',
        'translation': 'for the conscious (of Allah)',
      },
    ],

    // Surah Al-Baqarah, Ayah 3
    'ٱلَّذِينَ يُؤْمِنُونَ بِٱلْغَيْبِ وَيُقِيمُونَ ٱلصَّلَوٰةَ وَمِمَّا رَزَقْنَٰهُمْ يُنفِقُونَ':
        [
          {'arabic': 'ٱلَّذِينَ', 'translation': 'Those who'},
          {'arabic': 'يُؤْمِنُونَ', 'translation': 'believe'},
          {'arabic': 'بِٱلْغَيْبِ', 'translation': 'in the unseen'},
          {'arabic': 'وَيُقِيمُونَ', 'translation': 'and establish'},
          {'arabic': 'ٱلصَّلَوٰةَ', 'translation': 'the prayer'},
          {'arabic': 'وَمِمَّا', 'translation': 'and from what'},
          {'arabic': 'رَزَقْنَٰهُمْ', 'translation': 'We have provided them'},
          {'arabic': 'يُنفِقُونَ', 'translation': 'they spend'},
        ],

    // Surah Al-Ikhlas (The Sincerity), Ayah 1
    'قُلْ هُوَ ٱللَّهُ أَحَدٌ': [
      {'arabic': 'قُلْ', 'translation': 'Say'},
      {'arabic': 'هُوَ', 'translation': 'He (is)'},
      {'arabic': 'ٱللَّهُ', 'translation': 'Allah'},
      {'arabic': 'أَحَدٌ', 'translation': 'the One'},
    ],

    // Surah Al-Ikhlas, Ayah 2
    'ٱللَّهُ ٱلصَّمَدُ': [
      {'arabic': 'ٱللَّهُ', 'translation': 'Allah'},
      {'arabic': 'ٱلصَّمَدُ', 'translation': 'the Eternal Refuge'},
    ],

    // Surah Al-Ikhlas, Ayah 3
    'لَمْ يَلِدْ وَلَمْ يُولَدْ': [
      {'arabic': 'لَمْ', 'translation': 'Not'},
      {'arabic': 'يَلِدْ', 'translation': 'He begets'},
      {'arabic': 'وَلَمْ', 'translation': 'and not'},
      {'arabic': 'يُولَدْ', 'translation': 'He is born'},
    ],

    // Surah Al-Ikhlas, Ayah 4
    'وَلَمْ يَكُن لَّهُۥ كُفُوًا أَحَدٌۢ': [
      {'arabic': 'وَلَمْ', 'translation': 'And not'},
      {'arabic': 'يَكُن', 'translation': 'is'},
      {'arabic': 'لَّهُۥ', 'translation': 'for Him'},
      {'arabic': 'كُفُوًا', 'translation': 'equivalent'},
      {'arabic': 'أَحَدٌۢ', 'translation': 'any one'},
    ],
  };

  /// Parse Arabic text into word-by-word entities
  ///
  /// Returns null if no mapping is found for the given Arabic text
  static List<WordByWordEntity>? parseAyah(String arabicText) {
    final cached = _parsedCache[arabicText];
    if (cached != null) return cached;

    // Check if mapping exists for this Arabic text
    final List<Map<String, String>>? mapping = _wordMappings[arabicText];

    if (mapping == null) {
      return null; // No word-by-word data available
    }

    // Convert mapping to WordByWordEntity list
    return mapping.asMap().entries.map((entry) {
      final int position = entry.key;
      final Map<String, String> wordData = entry.value;

      return WordByWordEntity(
        position: position,
        arabicText: wordData['arabic']!,
        translation: wordData['translation']!,
      );
    }).toList();
  }

  /// Fallback: Split Arabic text by spaces
  ///
  /// This is a simple fallback that just splits the Arabic text
  /// without matching translations. Use only when no mapping exists.
  static List<WordByWordEntity> parseAyahSimple(String arabicText) {
    final List<String> words = arabicText.split(' ');

    return words.asMap().entries.map((entry) {
      return WordByWordEntity(
        position: entry.key,
        arabicText: entry.value,
        translation:
            '', // Empty placeholder - detailed translation not available
      );
    }).toList();
  }

  /// Check if word-by-word data is available for given Arabic text
  static bool hasWordByWordData(String arabicText) {
    return _wordMappings.containsKey(arabicText);
  }

  static List<WordByWordEntity> getWords(String arabicText) {
    final cached = _parsedCache[arabicText];
    if (cached != null) return cached;

    final mapped = parseAyah(arabicText);
    if (mapped != null) {
      return _cacheWords(arabicText, mapped);
    }

    final fallback = parseAyahSimple(arabicText);
    return _cacheWords(arabicText, fallback);
  }

  static List<WordByWordEntity> _cacheWords(
    String arabicText,
    List<WordByWordEntity> words,
  ) {
    final cached = List<WordByWordEntity>.unmodifiable(
      words.map((w) => w.copyWith()),
    );
    _parsedCache[arabicText] = cached;
    return cached;
  }
}
