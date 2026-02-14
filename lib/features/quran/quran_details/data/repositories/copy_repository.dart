import 'package:flutter/services.dart';
import 'package:one_ummah/core/constants/string_constants.dart';
import 'package:one_ummah/data/service/database/quran_database_service.dart';
import 'package:one_ummah/features/quran/quran_details/data/mappers/word_by_word_mapper.dart';
import 'package:one_ummah/features/quran/quran_details/data/services/translation_loader_service.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/copy_entity.dart';

class CopyRepository {
  final QuranDatabaseService _databaseService;
  final TranslationLoaderService _translationLoader;

  CopyRepository(this._databaseService, this._translationLoader);

  Future<CopyEntity> getAyahsForCopy({
    required int startAyah,
    required int endAyah,
    required int surahId,
    required CopyType copyType,
    required String surahName,
  }) async {
    final database = await _databaseService.getDatabaseAsync();
    final List<String> arabicTexts = [];
    final List<List<TranslationData>> translations = [];

    for (int ayahNumber = startAyah; ayahNumber <= endAyah; ayahNumber++) {
      final wordDbData = await database.getWordsByAyah(
        surahId: surahId,
        ayahId: ayahNumber,
      );

      final words = WordByWordMapper.fromDatabaseDataList(
        wordDbData,
        useUthmani: true,
      );
      final arabicText = words.map((w) => w.arabicText).join(' ');
      arabicTexts.add(arabicText);

      final ayahTranslations = await _translationLoader.getTranslationsForAyah(
        surahId: surahId,
        ayahId: ayahNumber,
      );

      final defaultTranslation = await _getDefaultTranslation(
        surahId,
        ayahNumber,
      );
      if (defaultTranslation != null) {
        translations.add([
          TranslationData(
            fileName: 'default',
            text: defaultTranslation,
            name: 'Default',
          ),
          ...ayahTranslations,
        ]);
      } else {
        translations.add(ayahTranslations);
      }
    }

    if (copyType == CopyType.normalCopy) {
      final combinedString = _makeShareableString(
        surahId: surahId,
        startAyahId: startAyah,
        endAyahId: endAyah,
        arabicAyahs: arabicTexts,
        surahName: surahName,
        translations: translations,
        shareWithArabicText: true,
        shareWithTranslation: true,
      );

      return CopyEntity(
        arabicText: combinedString,
        translationText: combinedString,
        copyType: copyType,
        startAyah: startAyah,
        endAyah: endAyah,
        surahName: surahName,
      );
    }

    final shareableString = _makeShareableString(
      surahId: surahId,
      startAyahId: startAyah,
      endAyahId: endAyah,
      arabicAyahs: arabicTexts,
      surahName: surahName,
      translations: translations,
      shareWithArabicText: copyType == CopyType.arabicCopy,
      shareWithTranslation: copyType == CopyType.translationCopy,
    );

    return CopyEntity(
      arabicText: copyType == CopyType.arabicCopy ? shareableString : '',
      translationText: copyType == CopyType.translationCopy
          ? shareableString
          : '',
      copyType: copyType,
      startAyah: startAyah,
      endAyah: endAyah,
      surahName: surahName,
    );
  }

  Future<String?> _getDefaultTranslation(int surahId, int ayahId) async {
    try {
      final database = await _databaseService.getDatabaseAsync();
      final ayahs = await database.getAyahsBySurahId(surahId);
      final ayah = ayahs.firstWhere(
        (a) => a.ayahId == ayahId,
        orElse: () => throw Exception('Ayah not found'),
      );
      return ayah.trEn;
    } catch (_) {
      return null;
    }
  }

  String _makeShareableString({
    required int surahId,
    required int startAyahId,
    required int endAyahId,
    required List<String> arabicAyahs,
    required String surahName,
    required List<List<TranslationData>> translations,
    required bool shareWithArabicText,
    required bool shareWithTranslation,
  }) {
    final StringBuffer buffer = StringBuffer();
    final bool hasMultipleTranslations =
        translations.isNotEmpty && translations.first.length > 1;

    buffer.writeln(surahName);
    buffer.writeln();

    for (int i = 0; i < arabicAyahs.length; i++) {
      final ayahNumber = startAyahId + i;

      if (shareWithArabicText && shareWithTranslation) {
        buffer.writeln('($ayahNumber) ${arabicAyahs[i]}');
        buffer.writeln();

        if (i < translations.length) {
          for (int j = 0; j < translations[i].length; j++) {
            if (hasMultipleTranslations) {
              buffer.writeln(translations[i][j].name);
            }
            buffer.writeln(translations[i][j].text);
            if (j < translations[i].length - 1) buffer.writeln();
          }
        }
      } else {
        if (shareWithArabicText) {
          buffer.writeln('($ayahNumber) ${arabicAyahs[i]}');
        }

        if (shareWithTranslation && i < translations.length) {
          for (int j = 0; j < translations[i].length; j++) {
            if (hasMultipleTranslations) {
              buffer.writeln(translations[i][j].name);
            }
            buffer.writeln(translations[i][j].text);
            if (j < translations[i].length - 1) buffer.writeln();
          }
        }
      }

      if (i < arabicAyahs.length - 1) buffer.writeln();
    }

    buffer.writeln();
    buffer.writeln(StringConstants.sourceAttribution);

    return buffer.toString();
  }

  Future<void> copyToClipboard(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
  }
}
