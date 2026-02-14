class HadithBookmarkEntity {
  final int id;
  final int hadithId;
  final String bookName;
  final int chapterId;
  final int folderId;
  final String folderName;
  final int folderColorValue;
  final DateTime createdAt;

  const HadithBookmarkEntity({
    required this.id,
    required this.hadithId,
    required this.bookName,
    required this.chapterId,
    required this.folderId,
    required this.folderName,
    required this.folderColorValue,
    required this.createdAt,
  });

  HadithBookmarkEntity copyWith({
    int? id,
    int? hadithId,
    String? bookName,
    int? chapterId,
    int? folderId,
    String? folderName,
    int? folderColorValue,
    DateTime? createdAt,
  }) {
    return HadithBookmarkEntity(
      id: id ?? this.id,
      hadithId: hadithId ?? this.hadithId,
      bookName: bookName ?? this.bookName,
      chapterId: chapterId ?? this.chapterId,
      folderId: folderId ?? this.folderId,
      folderName: folderName ?? this.folderName,
      folderColorValue: folderColorValue ?? this.folderColorValue,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
