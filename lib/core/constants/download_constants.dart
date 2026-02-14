/// Constants for database download URLs and configuration
class DownloadConstants {
  DownloadConstants._();

  /// Base URL for downloading databases
  static const String baseUrl = 'https://download.quranmazid.com/one-ummah';

  /// Main database files
  static const String quranDbUrl = '$baseUrl/quran.zip';
  static const String duaDbUrl = '$baseUrl/dua.zip';
  static const String hadithDbUrl = '$baseUrl/hadith.zip';
  static const String allahNamesDbUrl = '$baseUrl/allah_names.zip';

  /// Bangla hadith book database base URL
  static const String banglaHadithBaseUrl = '$baseUrl/hadith-dbs/bangla';

  /// Bangla hadith book database URLs
  static const String bnBukhariUrl = '$banglaHadithBaseUrl/bn_bukhari.zip';
  static const String bnMuslimUrl = '$banglaHadithBaseUrl/bn_muslim.zip';
  static const String bnNasaiUrl = '$banglaHadithBaseUrl/bn_nasai.zip';
  static const String bnAbuDawudUrl = '$banglaHadithBaseUrl/bn_abu-dawud.zip';
  static const String bnTirmidhiUrl = '$banglaHadithBaseUrl/bn_tirmidhi.zip';
  static const String bnIbnMajahUrl = '$banglaHadithBaseUrl/bn_ibn-majah.zip';

  /// List of all Bangla hadith book URLs
  static const List<String> banglaHadithBookUrls = [
    bnBukhariUrl,
    bnMuslimUrl,
    bnNasaiUrl,
    bnAbuDawudUrl,
    bnTirmidhiUrl,
    bnIbnMajahUrl,
  ];

  /// English hadith book database base URL
  static const String englishHadithBaseUrl = 'https://download.quranmazid.com/hadith_dbs/en';

  /// English hadith book database URLs
  static const String enBukhariUrl = '$englishHadithBaseUrl/en_bukhari.zip';
  static const String enMuslimUrl = '$englishHadithBaseUrl/en_muslim.zip';
  static const String enNasaiUrl = '$englishHadithBaseUrl/en_nasai.zip';
  static const String enAbuDawudUrl = '$englishHadithBaseUrl/en_abu-dawud.zip';
  static const String enTirmidhiUrl = '$englishHadithBaseUrl/en_tirmidhi.zip';
  static const String enIbnMajahUrl = '$englishHadithBaseUrl/en_ibn-majah.zip';

  /// List of all English hadith book URLs
  static const List<String> englishHadithBookUrls = [
    enBukhariUrl,
    enMuslimUrl,
    enNasaiUrl,
    enAbuDawudUrl,
    enTirmidhiUrl,
    enIbnMajahUrl,
  ];

  /// Database file names
  static const String quranDbFileName = 'quran.sqlite';
  static const String duaDbFileName = 'dua.sqlite';
  static const String hadithDbFileName = 'hadith.sqlite';
  static const String allahNamesDbFileName = 'allah_names.sqlite';

  /// Bangla hadith book file names
  static const List<String> banglaHadithBookFileNames = [
    'bn_bukhari.sqlite',
    'bn_muslim.sqlite',
    'bn_nasai.sqlite',
    'bn_abu-dawud.sqlite',
    'bn_tirmidhi.sqlite',
    'bn_ibn-majah.sqlite',
  ];

  /// English hadith book file names
  static const List<String> englishHadithBookFileNames = [
    'en_bukhari.sqlite',
    'en_muslim.sqlite',
    'en_nasai.sqlite',
    'en_abu-dawud.sqlite',
    'en_tirmidhi.sqlite',
    'en_ibn-majah.sqlite',
  ];

  /// Download timeout in milliseconds
  static const int downloadTimeoutMs = 5 * 60 * 1000; // 5 minutes

  /// Connection timeout in milliseconds
  static const int connectionTimeoutMs = 30 * 1000; // 30 seconds
}
