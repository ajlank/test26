import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';

class QuranUtils {
  QuranUtils._();

  static String getSurahName(int surahNumber) {
    final SurahRepository repository = locate<SurahRepository>();
    final SurahEntity? surah = repository.getSurahBySerialSync(surahNumber);
    return surah?.nameEn ?? 'Unknown Surah';
  }

  static String formatSurahAyah(int surahNumber, int ayahNumber) {
    final String surahName = getSurahName(surahNumber);
    return '$surahName: $ayahNumber';
  }

  /// Formats Surah name and Ayah number with localization support.
  /// The Surah name is localized based on app language and
  /// the Ayah number is converted to local digits (e.g., ৭ for Bengali).
  ///
  /// Example usage:
  /// ```dart
  /// String label = QuranUtils.formatSurahAyahLocalized(
  ///   surahNumber: 102,
  ///   ayahNumber: 7,
  ///   context: context,
  /// );
  /// // Returns "আত-তাকাসুর: ৭" in Bengali mode
  /// ```
  static String formatSurahAyahLocalized({
    required int surahNumber,
    required int ayahNumber,
    required BuildContext context,
  }) {
    final String surahName = getTranslatedSurahName(
      surahNumber: surahNumber,
      context: context,
    );
    final String localizedAyahNumber = ayahNumber.toLocalizedString(context);
    return '$surahName: $localizedAyahNumber';
  }

  static bool isMeccanSurah(int surahNumber) {
    final SurahRepository repository = locate<SurahRepository>();
    final SurahEntity? surah = repository.getSurahBySerialSync(surahNumber);
    return surah?.type == 'Meccan';
  }

  /// Returns the translated/localized Surah name based on the app's current language.
  /// Uses the localization files (.arb) to get the translated name.
  ///
  /// Example usage:
  /// ```dart
  /// String surahName = QuranUtils.getTranslatedSurahName(
  ///   surahNumber: 1,
  ///   context: context,
  /// );
  /// ```
  static String getTranslatedSurahName({
    required int surahNumber,
    required BuildContext context,
  }) {
    final l10n = context.l10n;
    switch (surahNumber) {
      case 1:
        return l10n.alFatihah;
      case 2:
        return l10n.alBaqarah;
      case 3:
        return l10n.aleImran;
      case 4:
        return l10n.anNisa;
      case 5:
        return l10n.alMaidah;
      case 6:
        return l10n.alAnam;
      case 7:
        return l10n.alAraf;
      case 8:
        return l10n.alAnfal;
      case 9:
        return l10n.atTawbah;
      case 10:
        return l10n.yunus;
      case 11:
        return l10n.hud;
      case 12:
        return l10n.yusuf;
      case 13:
        return l10n.arRad;
      case 14:
        return l10n.ibrahim;
      case 15:
        return l10n.alHijr;
      case 16:
        return l10n.anNahl;
      case 17:
        return l10n.alIsra;
      case 18:
        return l10n.alKahf;
      case 19:
        return l10n.maryam;
      case 20:
        return l10n.taha;
      case 21:
        return l10n.alAnbiya;
      case 22:
        return l10n.alHajj;
      case 23:
        return l10n.alMuminun;
      case 24:
        return l10n.anNur;
      case 25:
        return l10n.alFurqan;
      case 26:
        return l10n.ashShuara;
      case 27:
        return l10n.anNaml;
      case 28:
        return l10n.alQasas;
      case 29:
        return l10n.alAnkabut;
      case 30:
        return l10n.arRum;
      case 31:
        return l10n.luqman;
      case 32:
        return l10n.asSajdah;
      case 33:
        return l10n.alAhzab;
      case 34:
        return l10n.saba;
      case 35:
        return l10n.fatir;
      case 36:
        return l10n.yasin;
      case 37:
        return l10n.asSaffat;
      case 38:
        return l10n.sad;
      case 39:
        return l10n.azZumar;
      case 40:
        return l10n.ghafir;
      case 41:
        return l10n.fussilat;
      case 42:
        return l10n.ashShura;
      case 43:
        return l10n.azZukhruf;
      case 44:
        return l10n.adDukhan;
      case 45:
        return l10n.alJathiyah;
      case 46:
        return l10n.alAhqaf;
      case 47:
        return l10n.muhammad;
      case 48:
        return l10n.alFath;
      case 49:
        return l10n.alHujurat;
      case 50:
        return l10n.qaf;
      case 51:
        return l10n.adhDhariyat;
      case 52:
        return l10n.atTur;
      case 53:
        return l10n.anNajm;
      case 54:
        return l10n.alQamar;
      case 55:
        return l10n.arRahman;
      case 56:
        return l10n.alWaqiah;
      case 57:
        return l10n.alHadid;
      case 58:
        return l10n.alMujadilah;
      case 59:
        return l10n.alHashr;
      case 60:
        return l10n.alMumtahanah;
      case 61:
        return l10n.asSaff;
      case 62:
        return l10n.alJumuah;
      case 63:
        return l10n.alMunafiqun;
      case 64:
        return l10n.atTaghabun;
      case 65:
        return l10n.atTalaq;
      case 66:
        return l10n.atTahrim;
      case 67:
        return l10n.alMulk;
      case 68:
        return l10n.alQalam;
      case 69:
        return l10n.alHaqqah;
      case 70:
        return l10n.alMaarij;
      case 71:
        return l10n.nuh;
      case 72:
        return l10n.alJinn;
      case 73:
        return l10n.alMuzzammil;
      case 74:
        return l10n.alMuddaththir;
      case 75:
        return l10n.alQiyamah;
      case 76:
        return l10n.alInsan;
      case 77:
        return l10n.alMursalat;
      case 78:
        return l10n.anNaba;
      case 79:
        return l10n.anNaziat;
      case 80:
        return l10n.abasa;
      case 81:
        return l10n.atTakwir;
      case 82:
        return l10n.alInfitar;
      case 83:
        return l10n.alMutaffifin;
      case 84:
        return l10n.alInshiqaq;
      case 85:
        return l10n.alBuruj;
      case 86:
        return l10n.atTariq;
      case 87:
        return l10n.alAla;
      case 88:
        return l10n.alGhashiyah;
      case 89:
        return l10n.alFajr;
      case 90:
        return l10n.alBalad;
      case 91:
        return l10n.ashShams;
      case 92:
        return l10n.alLail;
      case 93:
        return l10n.adDuha;
      case 94:
        return l10n.ashSharh;
      case 95:
        return l10n.atTin;
      case 96:
        return l10n.alAlaq;
      case 97:
        return l10n.alQadr;
      case 98:
        return l10n.alBayyinah;
      case 99:
        return l10n.azZalzalah;
      case 100:
        return l10n.alAdiyat;
      case 101:
        return l10n.alQariah;
      case 102:
        return l10n.atTakathur;
      case 103:
        return l10n.alAsr;
      case 104:
        return l10n.alHumazah;
      case 105:
        return l10n.alFil;
      case 106:
        return l10n.quraish;
      case 107:
        return l10n.alMaun;
      case 108:
        return l10n.alKawthar;
      case 109:
        return l10n.alKafirun;
      case 110:
        return l10n.anNasr;
      case 111:
        return l10n.alMasad;
      case 112:
        return l10n.alIkhlas;
      case 113:
        return l10n.alFalaq;
      case 114:
        return l10n.anNas;
      default:
        return 'Surah $surahNumber';
    }
  }

  /// Returns the meaning of a Surah based on the app's current language.
  /// Uses the database fields (meaning, meaningBn) based on current locale.
  ///
  /// Example usage:
  /// ```dart
  /// String meaning = QuranUtils.getMeaningOfSurah(
  ///   surah: surah,
  ///   context: context,
  /// );
  /// ```
  static String getMeaningOfSurah({
    required SurahEntity surah,
    required BuildContext context,
  }) {
    if (context.isBengali) {
      return surah.meaningBn;
    }
    return surah.meaning;
  }

  /// Returns the localized Surah type (Meccan/Medinan).
  ///
  /// Example usage:
  /// ```dart
  /// String type = QuranUtils.getLocalizedSurahType(
  ///   type: surah.type,
  ///   context: context,
  /// );
  /// ```
  static String getLocalizedSurahType({
    required String type,
    required BuildContext context,
  }) {
    final l10n = context.l10n;
    if (type.toLowerCase() == 'meccan') {
      return l10n.meccan;
    } else {
      return l10n.medinan;
    }
  }
}
