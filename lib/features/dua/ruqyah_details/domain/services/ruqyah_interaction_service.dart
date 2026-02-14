import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_details/domain/services/dua_sharing_service.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';
import 'package:one_ummah/shared/models/content_card_config.dart';

/// Result of copy action
enum RuqyahCopyActionResult { success, cancelled, failure }

/// Callbacks for UI actions that the presentation layer must implement
/// This allows the domain service to trigger UI without depending on presentation widgets
class RuqyahInteractionCallbacks {
  /// Show copy scope picker and return selected scope
  final Future<FormattedDuaContentScope?> Function(BuildContext context)?
  onShowCopyScopePicker;

  /// Show bookmark bottom sheet for the given item ID
  final Future<void> Function(BuildContext context, int itemId)? onShowBookmark;

  /// Show more options menu
  final void Function(
    BuildContext context,
    DuaEntity dua,
    int itemId,
    RuqyahMoreOptionsCallbacks callbacks,
  )?
  onShowMoreOptions;

  /// Callback when bookmark status changes
  final VoidCallback? onBookmarkChanged;

  const RuqyahInteractionCallbacks({
    this.onShowCopyScopePicker,
    this.onShowBookmark,
    this.onShowMoreOptions,
    this.onBookmarkChanged,
  });
}

/// Callbacks for the more options menu
class RuqyahMoreOptionsCallbacks {
  final VoidCallback? onBookmark;
  final VoidCallback? onCopyFull;
  final VoidCallback? onCopyTranslation;
  final VoidCallback? onCopyArabic;
  final VoidCallback? onShareScreenshot;
  final VoidCallback? onShare;
  final VoidCallback? onReport;
  final bool showCopyArabic;

  const RuqyahMoreOptionsCallbacks({
    this.onBookmark,
    this.onCopyFull,
    this.onCopyTranslation,
    this.onCopyArabic,
    this.onShareScreenshot,
    this.onShare,
    this.onReport,
    this.showCopyArabic = true,
  });
}

/// Service for handling ruqyah card interactions
/// Separates interaction logic from UI and Presenter
/// Makes actions reusable and testable
///
/// This service follows Clean Architecture by:
/// - Being in the domain layer (no presentation dependencies)
/// - Using callbacks to communicate with presentation layer
/// - Handling only business logic, not UI display
class RuqyahInteractionService {
  /// UI action callbacks
  final RuqyahInteractionCallbacks callbacks;

  RuqyahInteractionService({required this.callbacks});

  /// Build actions for a ruqyah instant card
  /// Returns ContentCardActions with all callbacks configured
  ContentCardActions buildActions({
    required BuildContext context,
    required RuqyahInstantEntity instant,
  }) {
    // Convert to DuaEntity for compatibility with existing services
    final dua = _convertInstantToDua(instant);
    return ContentCardActions(
      onCopy: () => _handleCopy(context, dua),
      onBookmark: () => _handleBookmark(context, instant.id),
      onShare: () => _handleShare(context, dua),
      onOptions: () => _handleOptions(context, dua, instant.id),
    );
  }

  /// Convert RuqyahInstantEntity to DuaEntity for sharing/copying
  DuaEntity _convertInstantToDua(RuqyahInstantEntity instant) {
    return DuaEntity(
      id: instant.id,
      name: instant.name.isNotEmpty ? instant.name : (instant.topicName ?? ''),
      topNote: instant.content,
      arabicText: instant.arabicText,
      transliteration: instant.transliteration,
      translation: instant.translation,
      reference: instant.reference,
      note: null,
      categoryId: instant.categoryId ?? 0,
      subcategoryId: instant.subcategoryId ?? 0,
    );
  }

  /// Handle copy action with scope picker
  Future<RuqyahCopyActionResult> _handleCopy(
    BuildContext context,
    DuaEntity dua,
  ) async {
    if (!context.mounted) return RuqyahCopyActionResult.cancelled;

    FormattedDuaContentScope? scope;

    // Check if dua has Arabic or translation content
    if (!DuaSharingService.hasArabicOrTranslation(dua)) {
      // If no Arabic/translation, copy all available content directly
      scope = FormattedDuaContentScope.all;
    } else {
      // Use callback to show copy scope picker
      if (callbacks.onShowCopyScopePicker == null) {
        return RuqyahCopyActionResult.cancelled;
      }
      scope = await callbacks.onShowCopyScopePicker!(context);
      if (scope == null) {
        return RuqyahCopyActionResult.cancelled;
      }
    }

    try {
      await DuaSharingService.copyDua(duas: [dua], scope: scope);

      if (context.mounted) {
        showCopySuccessMessage(message: context.l10n.copiedToClipboard);
      }
      return RuqyahCopyActionResult.success;
    } catch (_) {
      if (context.mounted) {
        showMessage(message: context.l10n.failedToCopy);
      }
      return RuqyahCopyActionResult.failure;
    }
  }

  /// Handle bookmark action
  Future<void> _handleBookmark(BuildContext context, int itemId) async {
    if (!context.mounted || callbacks.onShowBookmark == null) return;

    await callbacks.onShowBookmark!(context, itemId);

    // Notify parent that bookmark status changed
    callbacks.onBookmarkChanged?.call();
  }

  /// Handle share action
  Future<void> _handleShare(BuildContext context, DuaEntity dua) async {
    try {
      await DuaSharingService.shareDua(duas: [dua]);
    } catch (_) {
      // Silently fail or show error
    }
  }

  /// Handle more options action
  void _handleOptions(BuildContext context, DuaEntity dua, int itemId) {
    if (!context.mounted || callbacks.onShowMoreOptions == null) return;

    // Build callbacks for the more options menu
    final moreOptionsCallbacks = RuqyahMoreOptionsCallbacks(
      onBookmark: () => _handleBookmark(context, itemId),
      onCopyFull: () => _handleCopyFull(context, dua),
      onCopyTranslation: () => _handleCopyTranslation(context, dua),
      onCopyArabic: () => _handleCopyArabic(context, dua),
      onShareScreenshot: () => _handleShareScreenshot(context, dua),
      onShare: () => _handleShare(context, dua),
      onReport: () => _handleReport(context, dua),
      showCopyArabic: DuaSharingService.hasArabic(dua),
    );

    // Use callback to show more options
    callbacks.onShowMoreOptions!(context, dua, itemId, moreOptionsCallbacks);
  }

  /// Handle copy full action
  Future<void> _handleCopyFull(BuildContext context, DuaEntity dua) async {
    if (!context.mounted) return;
    try {
      await DuaSharingService.copyDua(
        duas: [dua],
        scope: FormattedDuaContentScope.all,
      );
      if (context.mounted) {
        showCopySuccessMessage(message: context.l10n.copiedToClipboard);
      }
    } catch (_) {
      if (context.mounted) {
        showMessage(message: context.l10n.failedToCopy);
      }
    }
  }

  /// Handle copy translation action
  Future<void> _handleCopyTranslation(
    BuildContext context,
    DuaEntity dua,
  ) async {
    if (!context.mounted) return;
    try {
      await DuaSharingService.copyDua(
        duas: [dua],
        scope: FormattedDuaContentScope.translationOnly,
      );
      if (context.mounted) {
        showCopySuccessMessage(message: context.l10n.copiedToClipboard);
      }
    } catch (_) {
      if (context.mounted) {
        showMessage(message: context.l10n.failedToCopy);
      }
    }
  }

  /// Handle copy arabic action
  Future<void> _handleCopyArabic(BuildContext context, DuaEntity dua) async {
    if (!context.mounted) return;
    try {
      await DuaSharingService.copyDua(
        duas: [dua],
        scope: FormattedDuaContentScope.arabicOnly,
      );
      if (context.mounted) {
        showCopySuccessMessage(message: context.l10n.copiedToClipboard);
      }
    } catch (_) {
      if (context.mounted) {
        showMessage(message: context.l10n.failedToCopy);
      }
    }
  }

  /// Handle share screenshot action
  void _handleShareScreenshot(BuildContext context, DuaEntity dua) {
    if (!context.mounted) return;
    // TODO: Implement share screenshot functionality for ruqyah
  }

  /// Handle report action
  void _handleReport(BuildContext context, DuaEntity dua) {
    if (!context.mounted) return;
    // TODO: Implement report functionality for ruqyah
  }
}
