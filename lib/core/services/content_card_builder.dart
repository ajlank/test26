import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/theme/arabic_fonts.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hadith_card_header.dart';
import 'package:one_ummah/features/hadith/shared/utils/hadith_color_utils.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/models/content_card_config.dart';
import 'package:one_ummah/core/theme/content_card_theme_provider.dart';
import 'package:one_ummah/shared/widgets/content_card/content_card.dart';
import 'package:one_ummah/core/services/content_card_cache_manager.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hadith_grade_details_dialog.dart';

/// Generic builder service for content cards (Dua, Hadith, Ruqyah, etc.)
/// Implements caching, theme management, and responsive layout
///
/// Usage:
/// ```dart
/// // For Dua
/// Widget card = ContentCardBuilder.buildDuaCard(
///   context: context,
///   dua: duaEntity,
///   config: config,
///   actions: actions,
/// );
///
/// // For Hadith
/// Widget card = ContentCardBuilder.buildHadithCard(
///   context: context,
///   hadith: hadithEntity,
///   config: config,
///   actions: actions,
/// );
/// ```
class ContentCardBuilder {
  ContentCardBuilder._(); // Private constructor

  static final _cache = ContentCardCacheManager.instance;

  /// Build a Dua card with caching and theme
  static Widget buildDuaCard({
    required BuildContext context,
    required DuaEntity dua,
    required ContentCardConfig config,
    required ContentCardActions actions,
    bool showActions = true,
  }) {
    // IMPORTANT: Caching disabled for cards with actions to prevent stale context
    // When widgets are cached, they retain callback closures that capture the
    // BuildContext at creation time. If the widget tree is rebuilt after
    // navigation (dispose → rebuild), the cached callbacks will reference a
    // deactivated context, causing "Looking up a deactivated widget's ancestor"
    // crashes when callbacks try to access Theme, Localizations, or Navigator.
    //
    // Solution: Always rebuild cards with actions to ensure fresh context capture.
    // Future optimization: Separate data rendering from interaction callbacks.

    // Build new card with fresh context and actions
    final Widget card = _createDuaCard(
      context: context,
      dua: dua,
      config: config,
      actions: actions,
      showActions: showActions,
    );

    // Wrap with responsive constraints
    final Widget wrapped = _wrapResponsive(context, card);

    return wrapped;
  }

  /// Build a Hadith card with caching and theme
  static Widget buildHadithCard({
    required BuildContext context,
    required HadithEntity hadith,
    required ContentCardConfig config,
    required ContentCardActions actions,
    bool showActions = true,
  }) {
    // IMPORTANT: Caching disabled for cards with actions to prevent stale context
    // See buildDuaCard() for detailed explanation of the context lifecycle issue.
    // Same issue applies to Hadith cards with interactive callbacks.

    // Build new card with fresh context and actions
    final Widget card = _createHadithCard(
      context: context,
      hadith: hadith,
      config: config,
      actions: actions,
      showActions: showActions,
    );

    // Wrap with responsive constraints
    final Widget wrapped = _wrapResponsive(context, card);

    return wrapped;
  }

  /// Build a Hadith card from HadithDetailEntity (database entity)
  /// Used by HadithListPage for displaying hadiths from chapters/sections
  static Widget buildHadithDetailCard({
    required BuildContext context,
    required HadithDetailEntity hadith,
    required ContentCardConfig config,
    required ContentCardActions actions,
    bool showActions = true,
  }) {
    // Build new card with fresh context and actions
    final Widget card = _createHadithDetailCard(
      context: context,
      hadith: hadith,
      config: config,
      actions: actions,
      showActions: showActions,
    );

    // Wrap with responsive constraints
    final Widget wrapped = _wrapResponsive(context, card);

    return wrapped;
  }

  /// Build a Dua card (deprecated, use buildDuaCard instead)
  @Deprecated('Use buildDuaCard instead')
  static Widget buildContentCard({
    required BuildContext context,
    required DuaEntity dua,
    required ContentCardConfig config,
    required ContentCardActions actions,
    bool showActions = true,
  }) {
    return buildDuaCard(
      context: context,
      dua: dua,
      config: config,
      actions: actions,
      showActions: showActions,
    );
  }

  /// Internal method to create ContentCard widget for Dua
  static Widget _createDuaCard({
    required BuildContext context,
    required DuaEntity dua,
    required ContentCardConfig config,
    required ContentCardActions actions,
    bool showActions = true,
  }) {
    // Get selected Arabic font from settings
    final SettingsPresenter settingsPresenter = locate<SettingsPresenter>();
    final String arabicFontFamily =
        settingsPresenter.currentUiState.selectedArabicFont.fontFamily;

    // Get theme from provider with Arabic font family
    final ContentCardTheme theme =
        ContentCardThemeProvider.getContentCardDetailsTheme(
          context,
          arabicFontSize: config.arabicFontSize,
          translationFontSize: config.translationFontSize,
          arabicFontFamily: arabicFontFamily,
        );

    return ContentCard.dua(
      key: ValueKey('dua_${dua.id}'),
      theme: theme,
      headerTitle: dua.name,
      avatarData: dua.id.toString(),
      content: dua.content,
      topNote: dua.topNote,
      arabicText: dua.arabicText,
      transliterationText: dua.transliteration,
      translationText: dua.translation,
      note: dua.note,
      referenceText: dua.reference,
      referenceLabelText: context.l10n.reference,
      searchQuery: config.searchQuery,
      showHeader: true,
      showHeaderTrailing: false, // Hide three-dot menu from header
      showArabicText: config.showArabic,
      showTransliteration: config.showTransliteration,
      showTranslation: config.showTranslation,
      showReference: config.showReference,
      showActions: showActions,
      showCopyAction: showActions, // Copy dua text to clipboard
      showBookmarkAction: showActions, // Save dua to bookmarks
      showPlayAction: showActions, // Play audio recitation of the dua
      showShareAction: showActions, // Share dua via system share
      showOptionsAction: showActions, // Show three-dot menu in action bar
      useSvgIcons: true,
      copyIconSvg: SvgPath.icDoubleCopy,
      bookmarkIconSvg: SvgPath.icBookmarkOutline,
      playIconSvg: SvgPath.icPlay,
      shareIconSvg: SvgPath.icShare,
      isBookmarked: config.isBookmarked,
      bookmarkFolderCount: config.bookmarkCount,
      onCopyPressed: actions.onCopy ?? () {},
      onBookmarkPressed: actions.onBookmark ?? () {},
      onPlayPressed: actions.onPlay ?? () {},
      onSharePressed: actions.onShare ?? () {},
      onOptionsActionPressed:
          actions.onOptions ?? () {}, // Three-dot menu action
    );
  }

  /// Internal method to create ContentCard widget for Hadith
  static Widget _createHadithCard({
    required BuildContext context,
    required HadithEntity hadith,
    required ContentCardConfig config,
    required ContentCardActions actions,
    bool showActions = true,
  }) {
    // Get selected Arabic font from settings
    final SettingsPresenter settingsPresenter = locate<SettingsPresenter>();
    final String arabicFontFamily =
        settingsPresenter.currentUiState.selectedArabicFont.fontFamily;

    // Get theme from provider with Arabic font family
    final ContentCardTheme baseTheme =
        ContentCardThemeProvider.getContentCardDetailsTheme(
          context,
          arabicFontSize: config.arabicFontSize,
          translationFontSize: config.translationFontSize,
          arabicFontFamily: arabicFontFamily,
        );

    // Override theme for Hadith display
    // Reduce excessive top/bottom padding
    final theme = baseTheme.copyWith(
      cardPadding: const EdgeInsets.symmetric(vertical: 4.0), // Minimal padding
    );

    // Create custom hexagonal header for Hadith
    // Use iconText getter for language-independent hexagon display
    // Use colorCode with extension for book-specific hexagon color
    final customHeader = HadithCardHeader(
      title: hadith.bookName ?? '',
      subtitle: hadith.name,
      avatarText: hadith.iconText,
      hexagonColor: hadith.colorCode.toColorOrDefault(),
      isBookmarked: config.isBookmarked,
      bookmarkFolderCount: config.bookmarkCount,
      isPinned: config.isPinned,
      trailingText: hadith.grade,
      trailingTextBackgroundColor: _getGradeChipColor(
        context: context,
        gradeName: hadith.grade,
        gradeColorHex: hadith.gradeColorHex,
      ),
      onTrailingTextPressed:
          null, // Grade dialog not available for HadithEntity (no description)
      showTrailingButton: true,
      onTrailingButtonPressed: actions.onOptions,
      padding: paddingContentCardHeader,
    );

    return ContentCard.hadith(
      key: ValueKey('hadith_${hadith.id}'),
      theme: theme,
      // Use custom header with hexagonal avatar
      customHeader: customHeader,
      headerTitle: '', // Required but not used when customHeader is provided
      avatarType: AvatarType.none, // Hide default avatar
      // Content sections
      arabicText: hadith.arabicText,
      narrator: hadith.narrator, // Narrator info (proper field)
      // translationText: hadith.translation,
      hadithNote: hadith.note,
      hadithFooter: context.l10n.hadithDetailFooter,
      searchQuery: config.searchQuery,
      // Display configuration
      showHeader: true,
      showArabicText: config.showArabic,
      showNarrator: config.showNarrator, // Controls narrator visibility
      showTranslation: config.showTranslation,
      showNote: true, // Show note section
      showFooter: true, // Show footer section
      // Actions configuration - All hidden for Hadith cards
      showActions: false,
    );
  }

  /// Internal method to create ContentCard widget for HadithDetailEntity
  /// Used by HadithListPage for database-sourced hadiths
  static Widget _createHadithDetailCard({
    required BuildContext context,
    required HadithDetailEntity hadith,
    required ContentCardConfig config,
    required ContentCardActions actions,
    bool showActions = true,
  }) {
    // Get selected Arabic font from settings
    final SettingsPresenter settingsPresenter = locate<SettingsPresenter>();
    final String arabicFontFamily =
        settingsPresenter.currentUiState.selectedArabicFont.fontFamily;

    // Get theme from provider with Arabic font family
    final ContentCardTheme baseTheme =
        ContentCardThemeProvider.getContentCardDetailsTheme(
          context,
          arabicFontSize: config.arabicFontSize,
          translationFontSize: config.translationFontSize,
          arabicFontFamily: arabicFontFamily,
        );

    // Override theme for Hadith display
    // Reduce excessive top/bottom padding
    final theme = baseTheme.copyWith(
      cardPadding: const EdgeInsets.symmetric(vertical: 4.0), // Minimal padding
    );

    // Get grade name for display
    final String? gradeName = hadith.grade?.nameEn;

    // Create custom hexagonal header for Hadith
    // Format hadith number with zero-padding (e.g., "Hadith No: 01")
    // Use iconText getter for language-independent hexagon display
    // Use colorCode with extension for book-specific hexagon color
    final String formattedHadithNo = hadith.hadithId.toString().padLeft(2, '0');
    final customHeader = HadithCardHeader(
      title: hadith.bookName ?? '',
      subtitle: context.l10n.hadithNoLabel(
        formattedHadithNo.toLocalizedNumber(context),
      ),
      avatarText: hadith.iconText,
      hexagonColor: hadith.colorCode.toColorOrDefault(),
      isBookmarked: config.isBookmarked,
      bookmarkFolderCount: config.bookmarkCount,
      isPinned: config.isPinned,
      trailingText: gradeName,
      trailingTextBackgroundColor: _getGradeChipColor(
        context: context,
        gradeName: gradeName,
        gradeColorHex: hadith.grade?.colorHex,
      ),
      onTrailingTextPressed: hadith.grade != null
          ? () {
              HadithGradeDetailsDialog.show(
                context: context,
                grade: hadith.grade!,
                languageCode: context.languageCode,
              );
            }
          : null,
      showTrailingButton: true,
      onTrailingButtonPressed: actions.onOptions,
      padding: paddingContentCardHeader,
    );

    return ContentCard.hadith(
      key: ValueKey('hadith_detail_${hadith.hadithId}'),
      theme: theme,
      // Use custom header with hexagonal avatar
      customHeader: customHeader,
      headerTitle: '', // Required but not used when customHeader is provided
      avatarType: AvatarType.none, // Hide default avatar
      // Content sections
      arabicText: config.showTashkeel
          ? hadith.arabicText
          : (hadith.arabicTextWithoutDiacritics ?? hadith.arabicText),
      narrator: hadith.narrator, // Narrator info
      translationText: hadith.content, // Translation/content
      hadithNote: hadith.note,
      searchQuery: config.searchQuery,
      // Display configuration
      showHeader: true,
      showArabicText: config.showArabic,
      showNarrator: config.showNarrator, // Controls narrator visibility
      showTranslation: config.showTranslation,
      showNote: hadith.note != null && hadith.note!.isNotEmpty,
      showFooter: false, // No footer for detail cards
      // Actions configuration - All hidden for Hadith cards
      showActions: false,
    );
  }

  /// Get darkened color for better contrast with white text
  /// Provides solid, saturated background colors for grade tags
  /// Sahih = Primary Color, Hasan = Dark Orange, Daif/Weak = Dark Red
  static Color _getDarkenedGradeColor(BuildContext context, String? grade) {
    if (grade == null) return context.colors.primaryColor;

    final String gradeLower = grade.toLowerCase();
    if (gradeLower.contains('sahih') ||
        grade.contains('সহীহ') ||
        grade.contains('সহিহ') ||
        grade.contains('صحيح')) {
      return context.colors.primaryColor;
    } else if (gradeLower.contains('hasan') ||
        grade.contains('হাসান') ||
        grade.contains('حسن')) {
      return context.colors.hadithHasanColorDark;
    } else if (gradeLower.contains('daif') ||
        gradeLower.contains('weak') ||
        grade.contains('দঈফ') ||
        grade.contains('দাইফ') ||
        grade.contains('ضعيف')) {
      return context.colors.hadithDaifColorDark;
    }
    return context.colors.primaryColor;
  }

  static Color _getGradeChipColor({
    required BuildContext context,
    required String? gradeName,
    required String? gradeColorHex,
  }) {
    final Color? fromDb = gradeColorHex.toColor();
    if (fromDb != null) {
      // Ensure reasonable contrast for the white label text.
      final double luminance = fromDb.computeLuminance();
      if (luminance > 0.65) {
        final hsl = HSLColor.fromColor(fromDb);
        return hsl
            .withLightness((hsl.lightness * 0.65).clamp(0.0, 1.0))
            .toColor();
      }
      return fromDb;
    }

    return _getDarkenedGradeColor(context, gradeName);
  }

  /// Wrap widget with horizontal padding
  /// Matches section header margin for consistent width
  static Widget _wrapResponsive(BuildContext context, Widget child) {
    return Padding(padding: paddingH12, child: child);
  }

  /// Preload adjacent cards for smooth scrolling
  /// Loads cards before/after current index to improve UX
  static Future<void> preloadAdjacentCards({
    required BuildContext context,
    required List<DuaEntity> duas,
    required int currentIndex,
    required ContentCardConfig Function(DuaEntity dua, int index) configBuilder,
    int preloadDistance = 2,
  }) async {
    if (duas.isEmpty || currentIndex < 0 || currentIndex >= duas.length) {
      return;
    }

    // Calculate indices to preload
    final List<int> indices = <int>[];
    for (int i = 1; i <= preloadDistance; i++) {
      // Previous items
      if (currentIndex - i >= 0) {
        indices.add(currentIndex - i);
      }
      // Next items
      if (currentIndex + i < duas.length) {
        indices.add(currentIndex + i);
      }
    }

    // Preload cards
    await Future.wait(
      indices.map((index) async {
        final DuaEntity dua = duas[index];
        final ContentCardConfig config = configBuilder(dua, index);

        // Skip if already cached
        if (_cache.isCached(itemId: dua.id, config: config.toMap())) {
          return;
        }

        // Build and cache (without actions for preloading)
        try {
          final Widget card = _createDuaCard(
            context: context,
            dua: dua,
            config: config,
            actions: ContentCardActions.empty(),
          );

          final Widget wrapped = _wrapResponsive(context, card);

          _cache.cacheWidget(
            itemId: dua.id,
            widget: wrapped,
            config: config.toMap(),
          );
        } catch (_) {
          // Silently fail preloading
        }
      }),
    );
  }

  /// Preload adjacent Hadith cards for smooth scrolling
  /// Loads cards before/after current index to improve UX
  static Future<void> preloadAdjacentHadithCards({
    required BuildContext context,
    required List<HadithEntity> hadiths,
    required int currentIndex,
    required ContentCardConfig Function(HadithEntity hadith, int index)
    configBuilder,
    int preloadDistance = 2,
  }) async {
    if (hadiths.isEmpty || currentIndex < 0 || currentIndex >= hadiths.length) {
      return;
    }

    // Calculate indices to preload
    final List<int> indices = <int>[];
    for (int i = 1; i <= preloadDistance; i++) {
      // Previous items
      if (currentIndex - i >= 0) {
        indices.add(currentIndex - i);
      }
      // Next items
      if (currentIndex + i < hadiths.length) {
        indices.add(currentIndex + i);
      }
    }

    // Preload cards
    await Future.wait(
      indices.map((index) async {
        final HadithEntity hadith = hadiths[index];
        final ContentCardConfig config = configBuilder(hadith, index);

        // Skip if already cached
        if (_cache.isCached(itemId: hadith.id, config: config.toMap())) {
          return;
        }

        // Build and cache (without actions for preloading)
        try {
          final Widget card = _createHadithCard(
            context: context,
            hadith: hadith,
            config: config,
            actions: ContentCardActions.empty(),
          );

          final Widget wrapped = _wrapResponsive(context, card);

          _cache.cacheWidget(
            itemId: hadith.id,
            widget: wrapped,
            config: config.toMap(),
          );
        } catch (_) {
          // Silently fail preloading
        }
      }),
    );
  }

  /// Invalidate cache for specific dua
  /// Call this when dua data changes (e.g., bookmark status)
  static void invalidateDuaCache(int duaId) {
    _cache.invalidateItem(itemId: duaId);
  }

  /// Invalidate cache for specific hadith
  /// Call this when hadith data changes (e.g., bookmark status)
  static void invalidateHadithCache(int hadithId) {
    _cache.invalidateItem(itemId: hadithId);
  }

  /// Get cache statistics
  static Map<String, dynamic> getCacheStats() {
    return _cache.getCacheStats();
  }

  /// Clear all caches (widget cache and theme cache)
  static void clearAllCaches() {
    _cache.clearAll();
    ContentCardThemeProvider.clearCache();
  }
}
