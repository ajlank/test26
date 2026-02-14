import 'package:equatable/equatable.dart';
import 'package:one_ummah/shared/domain/entities/base_folder_entity.dart';

/// Entity representing a pin folder for organizing Hadith pins
class HadithPinFolderEntity extends Equatable implements BaseFolderEntity {
  /// Unique identifier for the folder
  @override
  final int id;

  /// Name of the folder
  @override
  final String name;

  /// Color value of the folder icon (stored as int, convert to Color in presentation layer)
  @override
  final int colorValue;

  /// Number of pins in this folder
  final int pinCount;

  /// Implements bookmarkCount from BaseFolderEntity (returns pinCount for pin folders)
  @override
  int get bookmarkCount => pinCount;

  /// Creation timestamp
  @override
  final DateTime createdAt;

  /// Whether this folder is currently selected
  @override
  final bool isSelected;

  const HadithPinFolderEntity({
    required this.id,
    required this.name,
    required this.colorValue,
    this.pinCount = 0,
    required this.createdAt,
    this.isSelected = false,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    colorValue,
    pinCount,
    createdAt,
    isSelected,
  ];

  /// Creates a copy of this entity with the given fields replaced
  @override
  HadithPinFolderEntity copyWith({
    int? id,
    String? name,
    int? colorValue,
    int? bookmarkCount,
    DateTime? createdAt,
    bool? isSelected,
  }) {
    return HadithPinFolderEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      pinCount: bookmarkCount ?? pinCount,
      createdAt: createdAt ?? this.createdAt,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}

// TODO: DEMO DATA - DELETE WHEN BACKEND READY
/// Demo data class containing sample pin folders for testing
class HadithPinFolderDemoData {
  HadithPinFolderDemoData._();

  /// Sample pin folders with different colors
  static final List<HadithPinFolderEntity> sampleFolders = [
    HadithPinFolderEntity(
      id: 1,
      name: 'Important Hadiths',
      colorValue: 0xffEF5350,
      pinCount: 8,
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
    ),
    HadithPinFolderEntity(
      id: 2,
      name: 'Quick Reference',
      colorValue: 0xff42A5F5,
      pinCount: 12,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
    ),
    HadithPinFolderEntity(
      id: 3,
      name: 'Study Notes',
      colorValue: 0xff9C27B0,
      pinCount: 5,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    HadithPinFolderEntity(
      id: 4,
      name: 'Daily Reminder',
      colorValue: 0xff26A69A,
      pinCount: 6,
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
    HadithPinFolderEntity(
      id: 5,
      name: 'Research',
      colorValue: 0xffFFA726,
      pinCount: 9,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  /// Get folder by ID
  static HadithPinFolderEntity? getFolderById(int id) {
    try {
      return sampleFolders.firstWhere((folder) => folder.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get folders containing a specific hadith (for demo purposes)
  static List<HadithPinFolderEntity> getFoldersForHadith(int hadithId) {
    // This would normally query a database to find which folders contain this hadith
    // For demo, return random folders
    return sampleFolders.take(2).toList();
  }
}
