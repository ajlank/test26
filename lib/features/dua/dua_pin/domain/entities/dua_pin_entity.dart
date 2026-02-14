/// Entity representing a pinned Dua item
class DuaPinEntity {
  final int id;
  final int duaId;
  final int folderId;
  final String folderName;
  final int folderColorValue;
  final DateTime createdAt;

  const DuaPinEntity({
    required this.id,
    required this.duaId,
    required this.folderId,
    required this.folderName,
    required this.folderColorValue,
    required this.createdAt,
  });

  DuaPinEntity copyWith({
    int? id,
    int? duaId,
    int? folderId,
    String? folderName,
    int? folderColorValue,
    DateTime? createdAt,
  }) {
    return DuaPinEntity(
      id: id ?? this.id,
      duaId: duaId ?? this.duaId,
      folderId: folderId ?? this.folderId,
      folderName: folderName ?? this.folderName,
      folderColorValue: folderColorValue ?? this.folderColorValue,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
