import 'dart:io';

import 'package:flutter/services.dart';
import 'package:one_ummah/core/static/constants.dart';
import 'package:one_ummah/core/utils/utility.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Helper class for share and report functionality
/// Following the same pattern as Quran-Majeed project
class ShareHelper {
  ShareHelper._();

  /// Shares text using the native share dialog
  static Future<void> shareText({required String text}) async {
    await catchFutureOrVoid(() async {
      if (text.isEmpty) return;
      await SharePlus.instance.share(ShareParams(text: text));
    });
  }

  /// Copies text to clipboard
  static Future<void> copyText({required String text}) async {
    await catchFutureOrVoid(() async {
      if (text.isEmpty) return;
      final ClipboardData clipboardData = ClipboardData(text: text);
      await Clipboard.setData(clipboardData);
    });
  }

  /// Reports an ayah issue via email
  static Future<void> reportAyah({
    required int surahId,
    required int ayahId,
  }) async {
    final String deviceInfo = await _getDeviceInfo();
    final String appInfo = await _getAppInfo();
    final String subject = 'Report: Surah $surahId, Ayah $ayahId [One Ummah]';
    final String body =
        '''
The problem which I am reporting:

Surah: $surahId
Ayah: $ayahId

Device Information:
$deviceInfo

App Information:
$appInfo
''';

    await _sendEmail(subject: subject, body: body);
  }

  /// Reports a general issue via email
  static Future<void> reportGeneral({String? additionalInfo}) async {
    final String deviceInfo = await _getDeviceInfo();
    final String appInfo = await _getAppInfo();
    final String subject = 'Report: General Issue [One Ummah]';
    final String body =
        '''
The problem which I am reporting:
${additionalInfo ?? ''}

Device Information:
$deviceInfo

App Information:
$appInfo
''';

    await _sendEmail(subject: subject, body: body);
  }

  /// Gets device information for reports
  static Future<String> _getDeviceInfo() async {
    try {
      return 'OS: ${Platform.operatingSystem}\n'
          'OS Version: ${Platform.operatingSystemVersion}\n';
    } catch (e) {
      return 'Unable to get device info';
    }
  }

  /// Gets app information for reports
  static Future<String> _getAppInfo() async {
    try {
      final PackageInfo packageInfo = await PackageInfo.fromPlatform();
      return 'App Version: ${packageInfo.version}\n'
          'Build Number: ${packageInfo.buildNumber}\n';
    } catch (e) {
      return 'Unable to get app info';
    }
  }

  /// Sends an email using the mailto URI scheme
  static Future<void> _sendEmail({
    required String subject,
    required String body,
    String email = reportEmailAddress,
  }) async {
    await catchFutureOrVoid(() async {
      final Uri uri = Uri(
        scheme: 'mailto',
        path: email,
        queryParameters: {'subject': subject, 'body': body},
      );
      await launchUrl(uri);
    });
  }

  /// Formats an ayah for sharing
  /// Returns a formatted string with Arabic text, translations, and reference
  static String formatAyahForSharing({
    required String arabicText,
    required String surahName,
    required int surahNumber,
    required int ayahNumber,
    List<String> translations = const [],
    List<String> translatorNames = const [],
    bool includeArabic = true,
    bool includeTranslation = true,
  }) {
    final StringBuffer buffer = StringBuffer();

    // Add invisible character for app tracking (like Quran-Majeed)
    buffer.write('\u200E');

    if (includeArabic && arabicText.isNotEmpty) {
      buffer.writeln(arabicText);
    }

    if (includeTranslation && translations.isNotEmpty) {
      for (int i = 0; i < translations.length; i++) {
        buffer.writeln();
        if (i < translatorNames.length && translatorNames[i].isNotEmpty) {
          buffer.writeln(translatorNames[i]);
          buffer.writeln();
        }
        buffer.writeln(translations[i]);
      }
    }

    buffer.writeln();
    buffer.writeln('$surahName - Ayah $ayahNumber');
    buffer.writeln();
    buffer.write('Source: One Ummah App, IRD Foundation');

    return buffer.toString();
  }
}
