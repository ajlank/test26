import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_details/domain/services/dua_sharing_service.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';
import 'package:one_ummah/shared/models/content_card_config.dart';

/// Result of copy action
enum CopyActionResult { success, cancelled, failure }

/// Callbacks for UI actions that the presentation layer must implement
/// This allows the domain service to trigger UI without depending on presentation widgets
class DuaInteractionCallbacks {
  /// Show copy scope picker and return selected scope
  final Future<FormattedDuaContentScope?> Function(BuildContext context)?
  onShowCopyScopePicker;

  /// Show bookmark bottom sheet for the given dua ID
  final Future<void> Function(BuildContext context, int duaId)? onShowBookmark;

  /// Show schedule bottom sheet for the given dua ID
  final Future<void> Function(BuildContext context, int duaId)? onShowSchedule;

  /// Show more options menu for the given dua
  final void Function(
    BuildContext context,
    DuaEntity dua,
    DuaMoreOptionsCallbacks callbacks,
  )?
  onShowMoreOptions;

  /// Handle play action for the given dua
  final void Function(BuildContext context, DuaEntity dua)? onPlay;

  /// Callback when bookmark status changes
  final VoidCallback? onBookmarkChanged;

  const DuaInteractionCallbacks({
    this.onShowCopyScopePicker,
    this.onShowBookmark,
    this.onShowSchedule,
    this.onShowMoreOptions,
    this.onPlay,
    this.onBookmarkChanged,
  });
}

/// Callbacks for the more options menu
class DuaMoreOptionsCallbacks {
  final VoidCallback? onBookmark;
  final VoidCallback? onSchedule;
  final VoidCallback? onCopyFull;
  final VoidCallback? onCopyTranslation;
  final VoidCallback? onCopyArabic;
  final VoidCallback? onShareScreenshot;
  final VoidCallback? onShare;
  final VoidCallback? onReport;
  final bool showCopyArabic;

  const DuaMoreOptionsCallbacks({
    this.onBookmark,
    this.onSchedule,
    this.onCopyFull,
    this.onCopyTranslation,
    this.onCopyArabic,
    this.onShareScreenshot,
    this.onShare,
    this.onReport,
    this.showCopyArabic = true,
  });
}

/// Service for handling dua card interactions
/// Separates interaction logic from UI and Presenter
/// Makes actions reusable and testable
///
/// This service follows Clean Architecture by:
/// - Being in the domain layer (no presentation dependencies)
/// - Using callbacks to communicate with presentation layer
/// - Handling only business logic, not UI display
class DuaInteractionService {
  /// Callback to get grouped duas for a given dua
  /// Override this to support grouped duas display
  final List<DuaEntity> Function(DuaEntity)? getDuasForGroupedDua;

  /// UI action callbacks
  final DuaInteractionCallbacks callbacks;

  DuaInteractionService({this.getDuasForGroupedDua, required this.callbacks});

  /// Build actions for a dua card
  /// Returns ContentCardActions with all callbacks configured
  ContentCardActions buildActions({
    required BuildContext context,
    required DuaEntity dua,
  }) {
    return ContentCardActions(
      onCopy: () => _handleCopy(context, dua),
      onBookmark: () => _handleBookmark(context, dua),
      onShare: () => _handleShare(context, dua),
      onOptions: () => _handleOptions(context, dua),
      onPlay: () => _handlePlay(context, dua),
    );
  }

  /// Get duas for grouped dua - defaults to returning single dua
  List<DuaEntity> _getDuasForGrouped(DuaEntity dua) {
    if (getDuasForGroupedDua != null) {
      return getDuasForGroupedDua!(dua);
    }
    return [dua];
  }

  /// Handle copy action with scope picker
  Future<CopyActionResult> _handleCopy(
    BuildContext context,
    DuaEntity dua,
  ) async {
    if (!context.mounted) return CopyActionResult.cancelled;

    FormattedDuaContentScope? scope;

    // Check if dua has Arabic or translation content
    if (!DuaSharingService.hasArabicOrTranslation(dua)) {
      // If no Arabic/translation, copy all available content directly
      scope = FormattedDuaContentScope.all;
    } else {
      // Use callback to show copy scope picker
      if (callbacks.onShowCopyScopePicker == null) {
        return CopyActionResult.cancelled;
      }
      scope = await callbacks.onShowCopyScopePicker!(context);
      if (scope == null) {
        return CopyActionResult.cancelled;
      }
    }

    try {
      final List<DuaEntity> duasToFormat = _getDuasForGrouped(dua);
      await DuaSharingService.copyDua(duas: duasToFormat, scope: scope);

      if (context.mounted) {
        showCopySuccessMessage(message: context.l10n.copiedToClipboard);
      }
      return CopyActionResult.success;
    } catch (_) {
      if (context.mounted) {
        showMessage(message: context.l10n.failedToCopy);
      }
      return CopyActionResult.failure;
    }
  }

  /// Handle bookmark action
  Future<void> _handleBookmark(BuildContext context, DuaEntity dua) async {
    if (!context.mounted || callbacks.onShowBookmark == null) return;

    await callbacks.onShowBookmark!(context, dua.id);

    // Notify parent that bookmark status changed
    callbacks.onBookmarkChanged?.call();
  }

  /// Handle share action
  Future<void> _handleShare(BuildContext context, DuaEntity dua) async {
    try {
      final List<DuaEntity> duasToFormat = _getDuasForGrouped(dua);
      await DuaSharingService.shareDua(duas: duasToFormat);
    } catch (_) {
      // Silently fail or show error
    }
  }

  /// Handle more options action
  void _handleOptions(BuildContext context, DuaEntity dua) {
    if (!context.mounted || callbacks.onShowMoreOptions == null) return;

    // Build callbacks for the more options menu
    final moreOptionsCallbacks = DuaMoreOptionsCallbacks(
      onBookmark: () => _handleBookmark(context, dua),
      onSchedule: () => _handleSchedule(context, dua),
      onCopyFull: () => _handleCopyFull(context, dua),
      onCopyTranslation: () => _handleCopyTranslation(context, dua),
      onCopyArabic: () => _handleCopyArabic(context, dua),
      onShareScreenshot: () => _handleShareScreenshot(context, dua),
      onShare: () => _handleShare(context, dua),
      onReport: () => _handleReport(context, dua),
      showCopyArabic: DuaSharingService.hasArabic(dua),
    );

    // Use callback to show more options
    callbacks.onShowMoreOptions!(context, dua, moreOptionsCallbacks);
  }

  /// Handle schedule action
  Future<void> _handleSchedule(BuildContext context, DuaEntity dua) async {
    if (!context.mounted || callbacks.onShowSchedule == null) return;

    await callbacks.onShowSchedule!(context, dua.id);
  }

  /// Handle copy full action
  Future<void> _handleCopyFull(BuildContext context, DuaEntity dua) async {
    if (!context.mounted) return;
    final List<DuaEntity> duasToFormat = _getDuasForGrouped(dua);
    try {
      await DuaSharingService.copyDua(
        duas: duasToFormat,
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
    final List<DuaEntity> duasToFormat = _getDuasForGrouped(dua);
    try {
      await DuaSharingService.copyDua(
        duas: duasToFormat,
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
    final List<DuaEntity> duasToFormat = _getDuasForGrouped(dua);
    try {
      await DuaSharingService.copyDua(
        duas: duasToFormat,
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
    // TODO: Implement share screenshot functionality for dua
  }

  /// Handle report action
  void _handleReport(BuildContext context, DuaEntity dua) {
    if (!context.mounted) return;
    // TODO: Implement report functionality for dua
  }

  /// Handle play action
  void _handlePlay(BuildContext context, DuaEntity dua) {
    if (!context.mounted) return;

    // Use callback to handle play action
    if (callbacks.onPlay != null) {
      callbacks.onPlay!(context, dua);
    } else {
      // Default: show snackbar that audio is coming soon
      context.showSnackBar(context.l10n.audioNotAvailable);
    }
  }
}
