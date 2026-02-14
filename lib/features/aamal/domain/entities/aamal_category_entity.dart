import 'package:equatable/equatable.dart';

/// Represents a category for organizing aamal tasks
class AamalCategoryEntity extends Equatable {
  final int id;
  final String nameEn;
  final String nameBn;
  final String? icon;
  final int? colorValue;
  final int sortOrder;
  final bool isSystem;

  const AamalCategoryEntity({
    required this.id,
    required this.nameEn,
    required this.nameBn,
    this.icon,
    this.colorValue,
    this.sortOrder = 0,
    this.isSystem = false,
  });

  /// Get the name based on the current language code
  String getName(String languageCode) {
    return languageCode == 'bn' ? nameBn : nameEn;
  }

  @override
  List<Object?> get props => [
        id,
        nameEn,
        nameBn,
        icon,
        colorValue,
        sortOrder,
        isSystem,
      ];
}
