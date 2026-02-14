import 'package:one_ummah/data/service/database/database_service.dart';
import 'package:one_ummah/features/quran/quran_details/data/services/translation_loader_service.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/word_by_word_entity.dart';

class AyahMapper {
  AyahMapper._();

  static AyahEntity fromDatabaseData(
    AyahDatabaseTableData data, {
    required String uthmaniText,
    List<WordByWordEntity> wordByWordData = const [],
    String? customTranslation,
    List<TranslationData> additionalTranslations = const [],
  }) {
    return AyahEntity(
      id: data.id,
      surahNumber: data.surahId,
      ayahNumber: data.ayahId,
      arabicText: uthmaniText,
      translation: customTranslation ?? '',
      additionalTranslations: additionalTranslations,
      juzNumber: data.juz,
      hizbNumber: _parseHizbNumber(data.hijb),
      pageNumber: data.page,
      wordByWordData: wordByWordData,
    );
  }

  static int _parseHizbNumber(String hijb) {
    final parts = hijb.split('/');
    return int.tryParse(parts.first) ?? 1;
  }
}
