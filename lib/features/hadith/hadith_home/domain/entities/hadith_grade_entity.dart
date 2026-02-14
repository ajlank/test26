import 'package:equatable/equatable.dart';

/// Entity representing a hadith grade (Sahih, Hasan, Daif, etc.)
/// Contains label, detailed description, and associated color
class HadithGradeEntity extends Equatable {
  final int id;
  final String nameBn;
  final String? descriptionBn;
  final String nameEn;
  final String? descriptionEn;
  final String? colorHex;

  const HadithGradeEntity({
    required this.id,
    required this.nameBn,
    this.descriptionBn,
    required this.nameEn,
    this.descriptionEn,
    this.colorHex,
  });

  /// Get name based on language code
  String getName(String languageCode) {
    return languageCode == 'bn' ? nameBn : nameEn;
  }

  /// Get description based on language code
  String? getDescription(String languageCode) {
    return languageCode == 'bn' ? descriptionBn : descriptionEn;
  }

  /// Legacy getters for compatibility
  String get label => nameEn;
  String get details => descriptionEn ?? '';

  @override
  List<Object?> get props => [
    id,
    nameBn,
    descriptionBn,
    nameEn,
    descriptionEn,
    colorHex,
  ];
}
