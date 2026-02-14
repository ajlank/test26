import 'package:one_ummah/data/service/database/database_service.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/word_by_word_entity.dart';

class WordByWordMapper {
  WordByWordMapper._();

  static WordByWordEntity fromDatabaseData(
    WordByWordDatabaseTableData data, {
    bool useUthmani = true,
    String language = 'English',
  }) {
    // Select translation based on language
    final translation = language == 'Bengali'
        ? (data.bn ?? data.en ?? '')
        : (data.en ?? '');

    return WordByWordEntity(
      position: (data.word ?? 0) - 1,
      arabicText: _extractArabicText(
        useUthmani ? data.uthmaniAnnotation : data.indopakAnnotation,
      ),
      translation: translation,
      annotationJson: useUthmani
          ? data.uthmaniAnnotation
          : data.indopakAnnotation,
    );
  }

  static String _extractArabicText(String? annotation) {
    if (annotation == null || annotation.isEmpty) return '';

    final trimmed = annotation.trim();
    if (trimmed.startsWith('{')) {
      try {
        final regex = RegExp(r'"w"\s*:\s*"([^"]+)"');
        final match = regex.firstMatch(trimmed);
        if (match != null) {
          return match.group(1) ?? '';
        }
      } catch (e) {
        return trimmed;
      }
    }

    return trimmed;
  }

  static List<WordByWordEntity> fromDatabaseDataList(
    List<WordByWordDatabaseTableData> dataList, {
    bool useUthmani = true,
    String language = 'English',
  }) {
    return dataList
        .map((data) => fromDatabaseData(
              data,
              useUthmani: useUthmani,
              language: language,
            ))
        .toList();
  }
}
