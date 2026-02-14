import 'package:flutter/material.dart';
import 'package:one_ummah/core/services/firebase/models/models.dart';

/// Utility functions for color conversion
class ColorUtils {
  /// Convert Color to hex string (without #)
  static String colorToHex(Color color) {
    return color.toARGB32().toRadixString(16).substring(2).toUpperCase();
  }

  /// Convert hex string to Color
  static Color hexToColor(String hex) {
    final cleanHex = hex.replaceAll('#', '');
    return Color(int.parse('FF$cleanHex', radix: 16));
  }

  /// Convert int color value to hex string
  static String intToHex(int colorValue) {
    return colorValue.toRadixString(16).substring(2).toUpperCase();
  }

  /// Convert hex string to int color value
  static int hexToInt(String hex) {
    final cleanHex = hex.replaceAll('#', '');
    return int.parse('FF$cleanHex', radix: 16);
  }
}

/// Mapper for bookmark folders
class FolderMapper {
  /// Convert local folder data to Firestore model
  static FsFolder toFirestore({
    required int id,
    required String name,
    required int colorValue,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return FsFolder(
      id: id.toString(),
      n: name,
      c: ColorUtils.intToHex(colorValue),
      ca: createdAt.millisecondsSinceEpoch,
      ua: updatedAt?.millisecondsSinceEpoch ?? now,
    );
  }

  /// Convert Firestore folder to local format
  static Map<String, dynamic> toLocal(FsFolder folder) {
    return {
      'id': int.tryParse(folder.id) ?? 0,
      'name': folder.name,
      'color_value': ColorUtils.hexToInt(folder.c),
      'created_at': folder.createdAt,
      'updated_at': folder.updatedAt,
    };
  }
}

/// Mapper for Quran bookmarks/pins/notes
class QuranItemMapper {
  /// Convert local Quran bookmark to Firestore model
  static FsQuranItem bookmarkToFirestore({
    required int surahId,
    required int ayahId,
    required int folderId,
    required int colorValue,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return FsQuranItem(
      s: surahId,
      a: ayahId,
      t: 'b', // bookmark
      f: folderId.toString(),
      c: ColorUtils.intToHex(colorValue),
      ca: createdAt.millisecondsSinceEpoch,
      ua: updatedAt?.millisecondsSinceEpoch ?? now,
    );
  }

  /// Convert local Quran pin to Firestore model
  static FsQuranItem pinToFirestore({
    required int surahId,
    required int ayahId,
    required int folderId,
    required int colorValue,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return FsQuranItem(
      s: surahId,
      a: ayahId,
      t: 'p', // pin
      f: folderId.toString(),
      c: ColorUtils.intToHex(colorValue),
      ca: createdAt.millisecondsSinceEpoch,
      ua: updatedAt?.millisecondsSinceEpoch ?? now,
    );
  }

  /// Convert local Quran note to Firestore model
  static FsQuranItem noteToFirestore({
    required int surahId,
    required int ayahId,
    required String noteText,
    required int colorValue,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return FsQuranItem(
      s: surahId,
      a: ayahId,
      t: 'n', // note
      c: ColorUtils.intToHex(colorValue),
      nt: noteText,
      ca: createdAt.millisecondsSinceEpoch,
      ua: updatedAt?.millisecondsSinceEpoch ?? now,
    );
  }

  /// Convert Firestore item to local bookmark format
  static Map<String, dynamic> toLocalBookmark(FsQuranItem item) {
    return {
      'surah_id': item.surahId,
      'ayah_id': item.ayahId,
      'folder_id': int.tryParse(item.folderId ?? '0') ?? 0,
      'color_value': ColorUtils.hexToInt(item.c),
      'created_at': item.createdAt,
      'updated_at': item.updatedAt,
    };
  }
}

/// Mapper for Hadith bookmarks/pins/notes
class HadithItemMapper {
  /// Convert local Hadith bookmark to Firestore model
  static FsHadithItem bookmarkToFirestore({
    required String bookName,
    required int chapterId,
    required int hadithId,
    required int folderId,
    required int colorValue,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return FsHadithItem(
      b: bookName,
      ch: chapterId,
      h: hadithId,
      t: 'b', // bookmark
      f: folderId.toString(),
      c: ColorUtils.intToHex(colorValue),
      ca: createdAt.millisecondsSinceEpoch,
      ua: updatedAt?.millisecondsSinceEpoch ?? now,
    );
  }

  /// Convert local Hadith pin to Firestore model
  static FsHadithItem pinToFirestore({
    required String bookName,
    required int chapterId,
    required int hadithId,
    required int folderId,
    required int colorValue,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return FsHadithItem(
      b: bookName,
      ch: chapterId,
      h: hadithId,
      t: 'p', // pin
      f: folderId.toString(),
      c: ColorUtils.intToHex(colorValue),
      ca: createdAt.millisecondsSinceEpoch,
      ua: updatedAt?.millisecondsSinceEpoch ?? now,
    );
  }

  /// Convert local Hadith note to Firestore model
  static FsHadithItem noteToFirestore({
    required String bookName,
    required int chapterId,
    required int hadithId,
    required String noteText,
    required int colorValue,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return FsHadithItem(
      b: bookName,
      ch: chapterId,
      h: hadithId,
      t: 'n', // note
      c: ColorUtils.intToHex(colorValue),
      nt: noteText,
      ca: createdAt.millisecondsSinceEpoch,
      ua: updatedAt?.millisecondsSinceEpoch ?? now,
    );
  }

  /// Convert Firestore item to local bookmark format
  static Map<String, dynamic> toLocalBookmark(FsHadithItem item) {
    return {
      'book_name': item.bookName,
      'chapter_id': item.chapterId,
      'hadith_id': item.hadithId,
      'folder_id': int.tryParse(item.folderId ?? '0') ?? 0,
      'color_value': ColorUtils.hexToInt(item.c),
      'created_at': item.createdAt,
      'updated_at': item.updatedAt,
    };
  }
}

/// Mapper for Dua bookmarks/pins/notes
class DuaItemMapper {
  /// Convert local Dua bookmark to Firestore model
  static FsDuaItem bookmarkToFirestore({
    required int duaId,
    required int folderId,
    required int colorValue,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return FsDuaItem(
      d: duaId,
      t: 'b', // bookmark
      f: folderId.toString(),
      c: ColorUtils.intToHex(colorValue),
      ca: createdAt.millisecondsSinceEpoch,
      ua: updatedAt?.millisecondsSinceEpoch ?? now,
    );
  }

  /// Convert local Dua pin to Firestore model
  static FsDuaItem pinToFirestore({
    required int duaId,
    required int folderId,
    required int colorValue,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return FsDuaItem(
      d: duaId,
      t: 'p', // pin
      f: folderId.toString(),
      c: ColorUtils.intToHex(colorValue),
      ca: createdAt.millisecondsSinceEpoch,
      ua: updatedAt?.millisecondsSinceEpoch ?? now,
    );
  }

  /// Convert local Dua note to Firestore model
  static FsDuaItem noteToFirestore({
    required int duaId,
    required String noteText,
    required int colorValue,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return FsDuaItem(
      d: duaId,
      t: 'n', // note
      c: ColorUtils.intToHex(colorValue),
      nt: noteText,
      ca: createdAt.millisecondsSinceEpoch,
      ua: updatedAt?.millisecondsSinceEpoch ?? now,
    );
  }

  /// Convert Firestore item to local bookmark format
  static Map<String, dynamic> toLocalBookmark(FsDuaItem item) {
    return {
      'dua_id': item.duaId,
      'folder_id': int.tryParse(item.folderId ?? '0') ?? 0,
      'color_value': ColorUtils.hexToInt(item.c),
      'created_at': item.createdAt,
      'updated_at': item.updatedAt,
    };
  }
}
