import 'package:equatable/equatable.dart';
import 'package:one_ummah/shared/domain/entities/base_folder_entity.dart';

/// Entity representing a bookmark folder for organizing Hadith bookmarks
class HadithBookmarkFolderEntity extends Equatable implements BaseFolderEntity {
  /// Unique identifier for the folder
  @override
  final int id;

  /// Name of the folder
  @override
  final String name;

  /// Color value of the folder icon (use .toColor() extension in presentation layer)
  @override
  final int colorValue;

  /// Number of bookmarks in this folder
  @override
  final int bookmarkCount;

  /// Creation timestamp
  @override
  final DateTime createdAt;

  /// Whether this folder is currently selected
  @override
  final bool isSelected;

  const HadithBookmarkFolderEntity({
    required this.id,
    required this.name,
    required this.colorValue,
    this.bookmarkCount = 0,
    required this.createdAt,
    this.isSelected = false,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    colorValue,
    bookmarkCount,
    createdAt,
    isSelected,
  ];

  /// Creates a copy of this entity with the given fields replaced
  @override
  HadithBookmarkFolderEntity copyWith({
    int? id,
    String? name,
    int? colorValue,
    int? bookmarkCount,
    DateTime? createdAt,
    bool? isSelected,
  }) {
    return HadithBookmarkFolderEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      bookmarkCount: bookmarkCount ?? this.bookmarkCount,
      createdAt: createdAt ?? this.createdAt,
      isSelected: isSelected ?? this.isSelected,
    );
  }

  /// Check if this is the default Favorites folder
  bool get isFavorite {
    final lowerName = name.toLowerCase();
    return lowerName == 'favorites' || lowerName == 'favourite';
  }
}

// TODO: DEMO DATA - DELETE WHEN BACKEND READY
/// Demo data class containing sample bookmark folders for testing
class HadithBookmarkFolderDemoData {
  HadithBookmarkFolderDemoData._();

  /// Sample bookmark folders with different colors
  static final List<HadithBookmarkFolderEntity> sampleFolders = [
    HadithBookmarkFolderEntity(
      id: 1,
      name: 'Favorites',
      colorValue: 0xff66BB6A,
      bookmarkCount: 5,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    ),
    HadithBookmarkFolderEntity(
      id: 2,
      name: 'Daily Reading',
      colorValue: 0xff7986CB,
      bookmarkCount: 12,
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
    ),
    HadithBookmarkFolderEntity(
      id: 3,
      name: 'Memorization',
      colorValue: 0xff4FC3F7,
      bookmarkCount: 8,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
    ),
    HadithBookmarkFolderEntity(
      id: 4,
      name: 'Study Notes',
      colorValue: 0xffFFB74D,
      bookmarkCount: 3,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    HadithBookmarkFolderEntity(
      id: 5,
      name: 'Important Hadiths',
      colorValue: 0xffF06292,
      bookmarkCount: 14,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  /// Get folder by ID
  static HadithBookmarkFolderEntity? getFolderById(int id) {
    try {
      return sampleFolders.firstWhere((folder) => folder.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get folders containing a specific hadith (for demo purposes)
  static List<HadithBookmarkFolderEntity> getFoldersForHadith(int hadithId) {
    // This would normally query a database to find which folders contain this hadith
    // For demo, return random folders
    return sampleFolders.take(2).toList();
  }
}
