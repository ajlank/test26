import 'package:equatable/equatable.dart';
import 'package:one_ummah/features/settings/translation_selection/data/models/translation_file_model.dart';

class TranslationFileEntity extends Equatable {
  final String name;
  final String fileName;
  final String size;
  final String language;
  final String languageCode;
  final TranslationType type;
  final String link;
  final bool isDefault;

  const TranslationFileEntity({
    required this.name,
    required this.fileName,
    required this.size,
    required this.language,
    required this.languageCode,
    required this.type,
    required this.link,
    this.isDefault = false,
  });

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
