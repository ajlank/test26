import 'dart:convert';
import 'dart:io';

import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Service for handling bookmark export/import file operations.
///
/// This service extracts the file handling logic for exporting bookmarks,
/// providing reusable static methods for creating, sharing, and managing
/// export files.
class BookmarkExportService {
  BookmarkExportService._();

  /// Generates a filename for bookmark exports with timestamp.
  ///
  /// Returns a filename in the format: 'dua_bookmarks_yyyy-MM-dd_HH-mm-ss.json'
  static String generateExportFileName() {
    final timestamp = DateFormat('yyyy-MM-dd_HH-mm-ss').format(DateTime.now());
    return 'dua_bookmarks_$timestamp.json';
  }

  /// Exports bookmark data to a temporary JSON file.
  ///
  /// Creates a temporary file with the provided [jsonData] encoded as JSON.
  /// Returns the file path of the created temporary file.
  ///
  /// The caller is responsible for cleaning up the file after use.
  static Future<String> exportBookmarksToFile(
    Map<String, dynamic> jsonData,
  ) async {
    final fileName = generateExportFileName();
    final tempDir = await getTemporaryDirectory();
    final tempFile = File('${tempDir.path}/$fileName');

    await tempFile.writeAsString(jsonEncode(jsonData));

    return tempFile.path;
  }

  /// Shares an exported bookmark file and deletes it after sharing.
  ///
  /// Takes the [filePath] of the file to share and an optional [subject]
  /// for the share dialog. After sharing completes, the temporary file
  /// is automatically deleted.
  static Future<void> shareExportedFile(String filePath, String subject) async {
    await SharePlus.instance.share(
      ShareParams(files: [XFile(filePath)], subject: subject),
    );

    final file = File(filePath);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
