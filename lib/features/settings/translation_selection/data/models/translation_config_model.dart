import 'package:equatable/equatable.dart';
import 'package:one_ummah/features/settings/translation_selection/data/models/translation_file_model.dart';

class TranslationConfigModel extends Equatable {
  final Map<String, List<TranslationFileModel>> translations;
  final Map<String, List<TranslationFileModel>> tafseers;

  const TranslationConfigModel({
    required this.translations,
    required this.tafseers,
  });

  factory TranslationConfigModel.fromJson(Map<String, dynamic> json) {
    Map<String, List<TranslationFileModel>> translations = {};
    Map<String, List<TranslationFileModel>> tafseers = {};

    if (json['trans'] != null) {
      final transMap = json['trans'] as Map<String, dynamic>;
      transMap.forEach((languageCode, items) {
        if (items is List) {
          translations[languageCode] = items
              .map(
                (item) => TranslationFileModel.fromJson({
                  ...item as Map<String, dynamic>,
                  'type': 'translation',
                }),
              )
              .toList();
        }
      });
    }

    if (json['tafsir'] != null || json['tafseer'] != null) {
      final tafseerMap =
          (json['tafsir'] ?? json['tafseer']) as Map<String, dynamic>;
      tafseerMap.forEach((languageCode, items) {
        if (items is List) {
          tafseers[languageCode] = items
              .map(
                (item) => TranslationFileModel.fromJson({
                  ...item as Map<String, dynamic>,
                  'type': 'tafseer',
                }),
              )
              .toList();
        }
      });
    }

    return TranslationConfigModel(
      translations: translations,
      tafseers: tafseers,
    );
  }

  List<TranslationFileModel> getAllTranslations() {
    return translations.values.expand((list) => list).toList();
  }

  List<String> getLanguageCodes() {
    return translations.keys.toList()..sort();
  }

  List<TranslationFileModel> getTranslationsForLanguage(String languageCode) {
    return translations[languageCode] ?? [];
  }

  @override
  List<Object?> get props => [translations, tafseers];
}
