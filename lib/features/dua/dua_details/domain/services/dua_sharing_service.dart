import 'package:flutter/services.dart';
import 'package:one_ummah/core/constants/string_constants.dart';
import 'package:share_plus/share_plus.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

/// Enum for copy/share content scope options
enum FormattedDuaContentScope {
  /// All content - everything available
  all,

  /// Only Arabic text
  arabicOnly,

  /// Only translation text
  translationOnly,

  /// Arabic and translation
  arabicAndTranslation,

  /// Full copy - name, content, arabic, transliteration, translation, note, reference
  fullCopy,
}

/// Service for formatting, copying, and sharing duas
class DuaSharingService {
  const DuaSharingService._();

  /// Format duas for sharing based on the scope
  static String formatDuas({
    required List<DuaEntity> duas,
    FormattedDuaContentScope scope = FormattedDuaContentScope.all,
  }) {
    if (duas.isEmpty) {
      return '';
    }

    final includeArabic =
        scope == FormattedDuaContentScope.all ||
        scope == FormattedDuaContentScope.arabicOnly ||
        scope == FormattedDuaContentScope.arabicAndTranslation ||
        scope == FormattedDuaContentScope.fullCopy;

    final includeTranslation =
        scope == FormattedDuaContentScope.all ||
        scope == FormattedDuaContentScope.translationOnly ||
        scope == FormattedDuaContentScope.arabicAndTranslation ||
        scope == FormattedDuaContentScope.fullCopy;

    final includeExtendedContent =
        scope == FormattedDuaContentScope.all ||
        scope == FormattedDuaContentScope.fullCopy;

    final buffer = StringBuffer();
    var hasWrittenSection = false;

    for (final dua in duas) {
      final sectionParts = <String>[];

      // Name
      if (dua.name.isNotEmpty) {
        sectionParts.add(dua.name.trim());
      }

      // Top note
      if (includeExtendedContent && dua.topNote?.isNotEmpty == true) {
        sectionParts.add(dua.topNote!.trim());
      }

      // Narrative Content
      if (includeExtendedContent && dua.content?.isNotEmpty == true) {
        sectionParts.add(dua.content!.trim());
      }

      // Arabic text
      if (includeArabic && dua.arabicText?.isNotEmpty == true) {
        sectionParts.add(dua.arabicText!.trim());
      }

      // Transliteration
      if (includeExtendedContent && dua.transliteration?.isNotEmpty == true) {
        sectionParts.add(dua.transliteration!.trim());
      }

      // Translation
      if (includeTranslation && dua.translation?.isNotEmpty == true) {
        sectionParts.add(dua.translation!.trim());
      }

      // Note
      if (includeExtendedContent && dua.note?.isNotEmpty == true) {
        sectionParts.add(dua.note!.trim());
      }

      if (sectionParts.isEmpty) {
        continue;
      }

      if (hasWrittenSection) {
        buffer.write('\n\n');
      }

      buffer.write(sectionParts.join('\n\n'));
      hasWrittenSection = true;
    }

    // Add reference from last dua
    final reference = duas.last.reference?.trim();
    if (reference?.isNotEmpty == true) {
      if (hasWrittenSection) {
        buffer.write('\n\n');
      }
      buffer.write('Reference: $reference');
      hasWrittenSection = true;
    }

    // Add source attribution
    if (hasWrittenSection) {
      buffer.write('\n\n');
    }
    buffer.write(StringConstants.sourceAttribution);

    return buffer.toString().trim();
  }

  /// Copy dua text to clipboard
  static Future<void> copyDua({
    required List<DuaEntity> duas,
    FormattedDuaContentScope scope = FormattedDuaContentScope.all,
  }) async {
    final formattedText = formatDuas(duas: duas, scope: scope);
    await Clipboard.setData(ClipboardData(text: formattedText));
  }

  /// Share dua using system share
  static Future<void> shareDua({required List<DuaEntity> duas}) async {
    final formattedText = formatDuas(
      duas: duas,
      scope: FormattedDuaContentScope.all,
    );
    await SharePlus.instance.share(ShareParams(text: formattedText));
  }

  /// Check if dua has Arabic or translation content
  static bool hasArabicOrTranslation(DuaEntity dua) {
    final hasArabic = dua.arabicText?.isNotEmpty == true;
    final hasTranslation = dua.translation?.isNotEmpty == true;
    return hasArabic || hasTranslation;
  }

  /// Check if dua has Arabic content
  static bool hasArabic(DuaEntity dua) {
    return dua.arabicText?.isNotEmpty == true;
  }
}
