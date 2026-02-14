/// Book ID to author name mapping - uses book.id for reliable lookup
/// avoiding Unicode normalization issues with title-based matching
const Map<int, Map<String, String>> bookWriterMapById = {
  1: {
    'bn': 'ইমাম বুখারি',
    'en': 'Imam Bukhari',
    'ur': 'امام بخاری',
    'id': 'Imam Bukhari',
  },
  2: {
    'bn': 'ইমাম মুসলিম',
    'en': 'Imam Muslim',
    'ur': 'امام مسلم',
    'id': 'Imam Muslim',
  },
  3: {
    'bn': 'ইমাম নাসায়ী',
    'en': 'Imam an-Nasa\'i',
    'ur': 'امام نسائی',
    'id': 'Imam an-Nasa\'i',
  },
  4: {
    'bn': 'ইমাম আবু দাউদ',
    'en': 'Imam Abu Dawud',
    'ur': 'امام ابو داود',
    'id': 'Imam Abu Dawud',
  },
  5: {
    'bn': 'ইমাম তিরমিজি',
    'en': 'Imam at-Tirmidhi',
    'ur': 'امام ترمذی',
    'id': 'Imam at-Tirmidhi',
  },
  6: {
    'bn': 'ইমাম ইবনে মাজাহ',
    'en': 'Imam Ibn Majah',
    'ur': 'امام ابن ماجہ',
    'id': 'Imam Ibnu Majah',
  },
  7: {
    'bn': 'ইমাম মালিক',
    'en': 'Imam Malik',
    'ur': 'امام مالک',
    'id': 'Imam Malik',
  },
  8: {
    'bn': 'ইমাম নববী',
    'en': 'Imam an-Nawawi',
    'ur': 'امام نووی',
    'id': 'Imam an-Nawawi',
  },
  9: {
    'bn': 'ইবনে হাজার আসকালানী',
    'en': 'Ibn Hajar al-Asqalani',
    'ur': 'ابن حجر عسقلانی',
    'id': 'Ibn Hajar al-Asqalani',
  },
  10: {
    'bn': 'আল্লামা ফুয়াদ আল বাকী',
    'en': 'Allama Fuad al-Baqi',
    'ur': 'علامہ فواد الباقی',
    'id': 'Allama Fuad al-Baqi',
  },
  11: {
    'bn': 'আব্দুল হামিদ ফাইযি',
    'en': 'Abdul Hamid Faizi',
    'ur': 'عبدالحمید فیضی',
    'id': 'Abdul Hamid Faizi',
  },
  12: {
    'bn': 'আল্লামা নাসিরুদ্দিন আলবানী',
    'en': 'Shaykh al-Albani',
    'ur': 'شیخ البانی',
    'id': 'Syaikh al-Albani',
  },
  13: {
    'bn': 'আল্লামা নাসিরুদ্দিন আলবানী',
    'en': 'Shaykh al-Albani',
    'ur': 'شیخ البانی',
    'id': 'Syaikh al-Albani',
  },
  14: {
    'bn': 'আল্লামা খতীব তাবরেযী',
    'en': 'Khatib at-Tabrizi',
    'ur': 'خطیب تبریزی',
    'id': 'Khatib at-Tabrizi',
  },
  15: {
    'bn': 'ইমাম নববী',
    'en': 'Imam an-Nawawi',
    'ur': 'امام نووی',
    'id': 'Imam an-Nawawi',
  },
  16: {
    'bn': 'ইমাম বুখারি',
    'en': 'Imam Bukhari',
    'ur': 'امام بخاری',
    'id': 'Imam Bukhari',
  },
  17: {
    'bn': 'ইমাম বুখারি',
    'en': 'Imam Bukhari',
    'ur': 'امام بخاری',
    'id': 'Imam Bukhari',
  },
  18: {
    'bn': 'আল্লামা নাসিরুদ্দিন আলবানী',
    'en': 'Shaykh al-Albani',
    'ur': 'شیخ البانی',
    'id': 'Syaikh al-Albani',
  },
  19: {
    'bn': 'সঙ্কলিত হাদিস',
    'en': 'Compiled Hadith',
    'ur': 'مرتب احادیث',
    'id': 'Hadis Terkumpul',
  },
  20: {
    'bn': 'মুযাফফার বিন মুহসিন',
    'en': 'Muzaffar bin Muhsin',
    'ur': 'مظفر بن محسن',
    'id': 'Muzaffar bin Muhsin',
  },
  21: {
    'bn': 'ইমাম তিরমিযি',
    'en': 'Imam at-Tirmidhi',
    'ur': 'امام ترمذی',
    'id': 'Imam at-Tirmidhi',
  },
  22: {
    'bn': 'আল্লামা নাসিরুদ্দিন আলবানী',
    'en': 'Shaykh al-Albani',
    'ur': 'شیخ البانی',
    'id': 'Syaikh al-Albani',
  },
  23: {
    'bn': 'আহসানুল্লাহ বিন সানাউল্লাহ',
    'en': 'Ahsanullah bin Sana\'ullah',
    'ur': 'احسان اللہ بن ثناء اللہ',
    'id': 'Ahsanullah bin Sana\'ullah',
  },
  24: {
    'bn': 'আব্দুর রাজ্জাক বিন ইউসুফ',
    'en': 'Abdur Razzaq bin Yusuf',
    'ur': 'عبدالرزاق بن یوسف',
    'id': 'Abdur Razzaq bin Yusuf',
  },
  25: {
    'bn': 'সানাউল্লাহ নজির আহমদ',
    'en': 'Sanaullah Nazir Ahmad',
    'ur': 'ثناء اللہ نذیر احمد',
    'id': 'Sanaullah Nazir Ahmad',
  },
};

/// Get writer/collector name by book ID - reliable lookup without Unicode issues
String getWriterNameByBookId(int bookId, [String languageCode = 'bn']) {
  final Map<String, String>? writerNames = bookWriterMapById[bookId];
  if (writerNames == null) {
    return '';
  }

  final String langKey = languageCode == 'id' ? 'id' : languageCode;
  return writerNames[langKey] ?? writerNames['bn'] ?? '';
}
