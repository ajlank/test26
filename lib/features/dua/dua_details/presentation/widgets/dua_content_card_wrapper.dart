import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/presenter/dua_details_presenter.dart';
import 'package:one_ummah/features/dua/dua_details/domain/services/dua_interaction_service.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/models/content_card_config.dart';
import 'package:one_ummah/core/services/content_card_builder.dart';

/// Wrapper widget for building a single dua card using ContentCardBuilder service
/// This provides caching, theme management, and responsive layout
class DuaContentCardWrapper extends StatelessWidget {
  const DuaContentCardWrapper({
    super.key,
    required this.presenter,
    required this.dua,
    required this.index,
    required this.interactionService,
    this.isCurrentDua = false,
    this.showBottomPadding = true,
  });

  final DuaDetailsPresenter presenter;
  final DuaEntity dua;
  final int index;
  final DuaInteractionService interactionService;

  /// Whether this is the currently highlighted dua (for scrolling/navigation)
  final bool isCurrentDua;

  /// Whether to show bottom padding (for list spacing)
  final bool showBottomPadding;

  @override
  Widget build(BuildContext context) {
    // Get settings from SettingsPresenter
    final settingsPresenter = locate<SettingsPresenter>();
    final settingsState = settingsPresenter.currentUiState;

    // Get bookmark status from presenter
    final bool isBookmarked = presenter.isDuaBookmarked(dua.id);
    final int bookmarkCount = presenter.getBookmarkFolderCount(dua.id);

    // Create configuration object - read values from settings!
    final ContentCardConfig config = ContentCardConfig(
      itemId: dua.id,
      showArabic: settingsState.showArabic,
      showTranslation: settingsState.showTranslation,
      showTransliteration: settingsState.showTransliteration,
      showReference: settingsState.showReference,
      isBookmarked: isBookmarked,
      bookmarkCount: bookmarkCount,
      isCurrent: isCurrentDua,
      arabicFontSize: settingsState.arabicFontSize,
      translationFontSize: settingsState.translationFontSize,
    );

    // Get actions from interaction service
    final ContentCardActions actions = interactionService.buildActions(
      context: context,
      dua: dua,
    );

    // Build card using builder service (with caching)
    final Widget card = ContentCardBuilder.buildDuaCard(
      context: context,
      dua: dua,
      config: config,
      actions: actions,
    );

    // Return card without padding if not needed (handled by parent)
    if (!showBottomPadding) {
      return card;
    }

    // Add spacing between cards
    final bool isLast = index == presenter.duas.length - 1;
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : sixteenPx),
      child: card,
    );
  }
}
