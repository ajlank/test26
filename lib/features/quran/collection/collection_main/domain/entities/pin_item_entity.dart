import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Entity representing an individual pinned ayah
class PinItemEntity extends Equatable {
  /// Surah number (1-indexed)
  final int surahNumber;

  /// Ayah number (1-indexed)
  final int ayahNumber;

  /// Name of the folder this pin belongs to
  final String folderName;

  /// Color of the folder
  final Color folderColor;

  /// Folder ID
  final int folderId;

  /// Creation timestamp
  final DateTime createdAt;

  const PinItemEntity({
    required this.surahNumber,
    required this.ayahNumber,
    required this.folderName,
    required this.folderColor,
    required this.folderId,
    required this.createdAt,
  });

  /// Unique key for this pin
  String get key => '$surahNumber:$ayahNumber';

  @override
  List<Object?> get props => [
    surahNumber,
    ayahNumber,
    folderName,
    folderColor,
    folderId,
    createdAt,
  ];

  PinItemEntity copyWith({
    int? surahNumber,
    int? ayahNumber,
    String? folderName,
    Color? folderColor,
    int? folderId,
    DateTime? createdAt,
  }) {
    return PinItemEntity(
      surahNumber: surahNumber ?? this.surahNumber,
      ayahNumber: ayahNumber ?? this.ayahNumber,
      folderName: folderName ?? this.folderName,
      folderColor: folderColor ?? this.folderColor,
      folderId: folderId ?? this.folderId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
