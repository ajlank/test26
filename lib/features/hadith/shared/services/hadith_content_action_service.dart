import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/constants/string_constants.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/share_screenshot_utils.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hadith_bookmark_bottom_sheet.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hadith_more_bottomsheet.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hadith_pin_bottom_sheet.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_entity.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';
import 'package:one_ummah/shared/models/content_card_config.dart';

/// Unified data object for hadith content that works with both entity types.
/// This allows the service to handle both HadithEntity and HadithDetailEntity
/// with a consistent interface.
class HadithContentData {
  final int id;
  final String? arabicText;
  final String? translation;
  final String? narrator;
  final String? note;
  final String? bookName;
  final String? internalBookName;
  final int? chapterId;
  final String? reference;

  const HadithContentData({
    required this.id,
    this.arabicText,
    this.translation,
    this.narrator,
    this.note,
    this.bookName,
    this.internalBookName,
    this.chapterId,
    this.reference,
  });

  /// Create from HadithEntity (old model: Category -> SubCategory -> Hadith)
  factory HadithContentData.fromHadithEntity(HadithEntity entity) {
    return HadithContentData(
      id: entity.id,
      arabicText: entity.arabicText,
      translation: entity.translation,
      narrator: entity.narrator,
      note: entity.note,
      bookName: entity.bookName,
      internalBookName: entity.bookName, // Same for old model
      chapterId: entity.categoryId,
      reference: entity.reference,
    );
  }

  /// Create from HadithDetailEntity (new model: Book -> Chapter -> Section -> Hadith)
  factory HadithContentData.fromHadithDetailEntity(HadithDetailEntity entity) {
    return HadithContentData(
      id: entity.hadithId,
      arabicText: entity.arabicText,
      translation:
          entity.content, // content is translation in HadithDetailEntity
      narrator: entity.narrator,
      note: entity.note,
      bookName: entity.bookName,
      internalBookName: entity.internalBookName ?? entity.bookName,
      chapterId: entity.chapterId,
      reference: entity.reference, // Uses computed getter
    );
  }

  /// Get the reference string, with fallback to book name + id
  String getDisplayReference() {
    if (reference?.isNotEmpty == true) {
      return reference!;
    }
    if (bookName?.isNotEmpty == true) {
      return '$bookName - Hadith $id';
    }
    return 'Hadith $id';
  }
}

/// Configuration for HadithContentActionService behavior
class HadithContentActionConfig {
  /// Callback when bookmark status changes
  final VoidCallback? onBookmarkChanged;

  /// Callback when pin status changes
  final VoidCallback? onPinChanged;

  const HadithContentActionConfig({
    this.onBookmarkChanged,
    this.onPinChanged,
  });
}

/// Unified service for handling hadith card interactions.
/// Consolidates functionality from:
/// - HadithInteractionService (hadith_details)
/// - HadithDetailInteractionService (hadith_list)
///
/// Handles:
/// - Copy (full, translation, arabic)
/// - Bookmark
/// - Pin
/// - Share
/// - Report
///
/// Usage:
/// ```dart
/// // For HadithEntity (old model)
/// final service = HadithContentActionService();
/// final actions = service.buildActionsForHadithEntity(context: context, hadith: hadith);
///
/// // For HadithDetailEntity (new model)
/// final actions = service.buildActionsForHadithDetailEntity(context: context, hadith: hadith);
/// ```
class HadithContentActionService {
  final HadithContentActionConfig config;

  const HadithContentActionService({
    this.config = const HadithContentActionConfig(),
  });

  /// Build actions for a HadithEntity (old data model)
  ///
  /// [screenshotKey] - GlobalKey attached to the RepaintBoundary wrapping the card.
  /// Required for share screenshot functionality.
  ContentCardActions buildActionsForHadithEntity({
    required BuildContext context,
    required HadithEntity hadith,
    GlobalKey? screenshotKey,
  }) {
    final data = HadithContentData.fromHadithEntity(hadith);
    return _buildActions(
      context: context,
      data: data,
      screenshotKey: screenshotKey,
    );
  }

  /// Build actions for a HadithDetailEntity (new data model)
  ///
  /// [screenshotKey] - GlobalKey attached to the RepaintBoundary wrapping the card.
  /// Required for share screenshot functionality.
  ContentCardActions buildActionsForHadithDetailEntity({
    required BuildContext context,
    required HadithDetailEntity hadith,
    GlobalKey? screenshotKey,
  }) {
    final data = HadithContentData.fromHadithDetailEntity(hadith);
    return _buildActions(
      context: context,
      data: data,
      screenshotKey: screenshotKey,
    );
  }

  /// Internal method to build actions using the unified data object
  ContentCardActions _buildActions({
    required BuildContext context,
    required HadithContentData data,
    GlobalKey? screenshotKey,
  }) {
    return ContentCardActions(
      onCopy: () => _handleCopyFullHadith(context, data),
      onBookmark: () => _handleBookmark(context, data),
      onShare: () => _handleShare(context, data),
      onOptions: () => _handleOptions(context, data, screenshotKey),
    );
  }

  /// Handle copy full hadith action
  /// Note: Navigation is NOT handled here. The bottom sheet handles its own closing
  /// via Navigator.of(context).pop() before calling this callback.
  Future<void> _handleCopyFullHadith(
    BuildContext context,
    HadithContentData data,
  ) async {
    final buffer = StringBuffer();

    // Arabic text
    if (data.arabicText?.isNotEmpty == true) {
      buffer.writeln(data.arabicText!.trim());
      buffer.writeln();
    }

    // Translation
    if (data.translation?.isNotEmpty == true) {
      buffer.writeln(data.translation!.trim());
      buffer.writeln();
    }

    // Narrator
    if (data.narrator?.isNotEmpty == true) {
      buffer.writeln('Narrator: ${data.narrator!.trim()}');
      buffer.writeln();
    }

    // Note
    if (data.note?.isNotEmpty == true) {
      buffer.writeln(data.note!.trim());
      buffer.writeln();
    }

    // Reference
    buffer.writeln('Reference: ${data.getDisplayReference()}');

    // Source attribution
    buffer.writeln();
    buffer.write(StringConstants.sourceAttribution);

    final text = buffer.toString().trim();
    if (text.isNotEmpty) {
      await Clipboard.setData(ClipboardData(text: text));
      if (context.mounted) {
        showCopySuccessMessage(message: context.l10n.copiedToClipboard);
      }
    }
  }

  /// Handle copy translation action
  /// Note: Navigation is NOT handled here. The bottom sheet handles its own closing.
  Future<void> _handleCopyTranslation(
    BuildContext context,
    HadithContentData data,
  ) async {
    final translation = data.translation?.trim();
    if (translation?.isNotEmpty != true) {
      if (context.mounted) {
        showMessage(message: StringConstants.noTranslationAvailable);
      }
      return;
    }

    final buffer = StringBuffer();
    buffer.writeln(translation);
    buffer.writeln();

    // Reference
    buffer.writeln('Reference: ${data.getDisplayReference()}');

    buffer.writeln();
    buffer.write(StringConstants.sourceAttribution);

    await Clipboard.setData(ClipboardData(text: buffer.toString().trim()));
    if (context.mounted) {
      showCopySuccessMessage(message: context.l10n.copiedToClipboard);
    }
  }

  /// Handle copy arabic action
  /// Note: Navigation is NOT handled here. The bottom sheet handles its own closing.
  Future<void> _handleCopyArabic(
    BuildContext context,
    HadithContentData data,
  ) async {
    final arabicText = data.arabicText?.trim();
    if (arabicText?.isNotEmpty != true) {
      if (context.mounted) {
        showMessage(message: StringConstants.noArabicTextAvailable);
      }
      return;
    }

    final buffer = StringBuffer();
    buffer.writeln(arabicText);
    buffer.writeln();

    // Reference
    buffer.writeln('Reference: ${data.getDisplayReference()}');

    buffer.writeln();
    buffer.write(StringConstants.sourceAttribution);

    await Clipboard.setData(ClipboardData(text: buffer.toString().trim()));
    if (context.mounted) {
      showCopySuccessMessage(message: context.l10n.copiedToClipboard);
    }
  }

  /// Handle add pin action
  Future<void> _handleAddPin(
    BuildContext context,
    HadithContentData data,
  ) async {
    if (!context.mounted) return;

    await HadithPinBottomSheet.show(
      context: context,
      hadithId: data.id,
      bookName: data.internalBookName ?? data.bookName ?? '',
      chapterId: data.chapterId ?? 0,
      onDone: () {
        config.onPinChanged?.call();
        if (context.mounted) {
          showMessage(message: context.l10n.pinSaved);
        }
      },
    );
  }

  /// Handle share screenshot action
  ///
  /// Captures a screenshot of the hadith card and shares it via the native share dialog.
  Future<void> _handleShareScreenshot(
    BuildContext context,
    HadithContentData data,
    GlobalKey? screenshotKey,
  ) async {
    if (!context.mounted) return;

    if (screenshotKey == null) {
      showMessage(message: 'Screenshot not available');
      return;
    }

    // Show loading indicator
    showMessage(message: 'Capturing screenshot...');

    // Capture and share screenshot
    final bool success = await ShareScreenshotUtils.shareScreenshot(
      screenshotKey: screenshotKey,
    );

    if (!context.mounted) return;

    if (!success) {
      showMessage(message: 'Failed to capture screenshot');
    }
  }

  /// Handle bookmark action
  Future<void> _handleBookmark(
    BuildContext context,
    HadithContentData data,
  ) async {
    if (!context.mounted) return;

    await HadithBookmarkBottomSheet.show(
      context: context,
      hadithId: data.id,
      bookName: data.internalBookName ?? data.bookName ?? '',
      chapterId: data.chapterId ?? 0,
      onDone: () {
        config.onBookmarkChanged?.call();
        if (context.mounted) {
          showMessage(message: context.l10n.bookmarksSaved);
        }
      },
    );
  }

  /// Handle share action
  void _handleShare(BuildContext context, HadithContentData data) {
    if (!context.mounted) return;

    // TODO: Implement share functionality
  }

  /// Handle more options action - opens the bottom sheet
  void _handleOptions(
    BuildContext context,
    HadithContentData data,
    GlobalKey? screenshotKey,
  ) {
    if (!context.mounted) return;

    FlexiBottomSheet.show(
      context: context,
      title: context.l10n.options,
      titleStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Theme.of(context).primaryColor,
      ),
      useDynamicHeight: true,
      backgroundColor: AppColor.white,
      child: HadithMoreBottomsheet(
        onBookmark: () => _handleBookmark(context, data),
        onAddPin: () => _handleAddPin(context, data),
        onCopyFullHadith: () => _handleCopyFullHadith(context, data),
        onCopyTranslation: () => _handleCopyTranslation(context, data),
        onCopyArabic: () => _handleCopyArabic(context, data),
        onShareScreenshot: () =>
            _handleShareScreenshot(context, data, screenshotKey),
        onShare: () => _handleShare(context, data),
        onReport: () => _handleReport(context, data),
      ).buildContent(context),
    );
  }

  /// Handle report action
  void _handleReport(BuildContext context, HadithContentData data) {
    if (!context.mounted) return;

    // TODO: Implement report functionality
  }
}
