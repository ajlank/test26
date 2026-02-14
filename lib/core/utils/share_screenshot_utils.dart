import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Utility class for capturing and sharing screenshots of widgets.
///
/// Usage:
/// 1. Wrap the widget you want to capture with a RepaintBoundary and a GlobalKey
/// 2. Call [shareScreenshot] with the GlobalKey to capture and share
///
/// Example:
/// ```dart
/// final GlobalKey _screenshotKey = GlobalKey();
///
/// RepaintBoundary(
///   key: _screenshotKey,
///   child: YourWidget(),
/// )
///
/// // To share:
/// await ShareScreenshotUtils.shareScreenshot(screenshotKey: _screenshotKey);
/// ```
class ShareScreenshotUtils {
  ShareScreenshotUtils._();

  /// Captures a screenshot of the widget associated with [screenshotKey]
  /// and shares it using the native share dialog.
  ///
  /// Returns `true` if the screenshot was successfully captured and shared,
  /// `false` otherwise.
  static Future<bool> shareScreenshot({
    required GlobalKey screenshotKey,
  }) async {
    try {
      final BuildContext? currentContext = screenshotKey.currentContext;
      if (currentContext == null) {
        return false;
      }

      if (!currentContext.mounted) {
        return false;
      }

      final RenderRepaintBoundary? boundary =
          currentContext.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) {
        return false;
      }

      // Wait for the boundary to be ready for capture
      // This is needed when the widget was just built
      if (boundary.debugNeedsPaint) {
        await Future.delayed(const Duration(milliseconds: 20));
      }

      // Convert boundary to image with 3x pixel ratio for high quality
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);

      // Convert to PNG bytes
      final ByteData? byteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );
      if (byteData == null) {
        return false;
      }

      // Get temporary directory path
      final Directory tempDir = await getTemporaryDirectory();
      final String screenshotDir = '${tempDir.path}/screenshots';

      // Create screenshots directory if it doesn't exist
      final Directory dir = Directory(screenshotDir);
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }

      // Generate unique filename using timestamp
      final String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      final String filePath = '$screenshotDir/hadith_$timestamp.png';

      // Write file
      final File file = File(filePath);
      await file.writeAsBytes(byteData.buffer.asUint8List());

      // Share via SharePlus
      final XFile shareableFile = XFile(file.path);
      await SharePlus.instance.share(
        ShareParams(files: [shareableFile], text: 'Shared from One Ummah'),
      );

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Captures a screenshot and returns the file path without sharing.
  /// Useful when you need to process the image before sharing.
  static Future<String?> captureScreenshot({
    required GlobalKey screenshotKey,
  }) async {
    try {
      final BuildContext? currentContext = screenshotKey.currentContext;
      if (currentContext == null || !currentContext.mounted) {
        return null;
      }

      final RenderRepaintBoundary? boundary =
          currentContext.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) {
        return null;
      }

      if (boundary.debugNeedsPaint) {
        await Future.delayed(const Duration(milliseconds: 20));
      }

      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final ByteData? byteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );
      if (byteData == null) {
        return null;
      }

      final Directory tempDir = await getTemporaryDirectory();
      final String screenshotDir = '${tempDir.path}/screenshots';

      final Directory dir = Directory(screenshotDir);
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }

      final String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      final String filePath = '$screenshotDir/hadith_$timestamp.png';

      final File file = File(filePath);
      await file.writeAsBytes(byteData.buffer.asUint8List());

      return filePath;
    } catch (e) {
      return null;
    }
  }

  /// Cleans up old screenshot files from the temporary directory.
  /// Call this periodically to free up storage space.
  static Future<void> cleanupScreenshots({
    Duration maxAge = const Duration(days: 1),
  }) async {
    try {
      final Directory tempDir = await getTemporaryDirectory();
      final String screenshotDir = '${tempDir.path}/screenshots';
      final Directory dir = Directory(screenshotDir);

      if (!await dir.exists()) return;

      final DateTime cutoffTime = DateTime.now().subtract(maxAge);
      await for (final FileSystemEntity entity in dir.list()) {
        if (entity is File) {
          final FileStat stat = await entity.stat();
          if (stat.modified.isBefore(cutoffTime)) {
            await entity.delete();
          }
        }
      }
    } catch (e) {
      // Error during cleanup
    }
  }
}
