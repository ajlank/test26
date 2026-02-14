import 'package:equatable/equatable.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/entities/translation_file_entity.dart';

enum TranslationType { translation, tafseer }

class TranslationFileModel extends Equatable {
  final String name;
  final String fileName;
  final String size;
  final String language;
  final String languageCode;
  final TranslationType type;
  final String link;
  final bool isDefault;

  const TranslationFileModel({
    required this.name,
    required this.fileName,
    required this.size,
    required this.language,
    required this.languageCode,
    required this.type,
    required this.link,
    this.isDefault = false,
  });

  factory TranslationFileModel.fromJson(Map<String, dynamic> json) {
    return TranslationFileModel(
      name: json['name'] as String? ?? '',
      fileName: (json['file_name'] ?? json['fileName']) as String? ?? '',
      size:
          (json['size'] is num ? json['size'].toString() : json['size'])
              as String? ??
          '',
      language: json['language'] as String? ?? '',
      languageCode:
          (json['language_code'] ?? json['languageCode']) as String? ?? '',
      type: json['type'] == 'tafseer'
          ? TranslationType.tafseer
          : TranslationType.translation,
      link: json['link'] as String? ?? '',
      isDefault:
          json['isDefault'] as bool? ??
          json['file_name'] == 'en_sahih' || json['file_name'] == 'bn_bayaan',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'fileName': fileName,
      'size': size,
      'language': language,
      'languageCode': languageCode,
      'type': type == TranslationType.tafseer ? 'tafseer' : 'translation',
      'link': link,
      'isDefault': isDefault,
    };
  }

  TranslationFileEntity toEntity() {
    return TranslationFileEntity(
      name: name,
      fileName: fileName,
      size: size,
      language: language,
      languageCode: languageCode,
      type: type,
      link: link,
      isDefault: isDefault,
    );
  }

  @override
  List<Object?> get props => [
    name,
    fileName,
    size,
    language,
    languageCode,
    type,
    link,
    isDefault,
  ];
}
