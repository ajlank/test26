import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/arabic_fonts.dart';
import 'package:one_ummah/core/theme/content_card_theme_provider.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_bookmark/presentation/presenter/dua_bookmark_presenter.dart';
import 'package:one_ummah/features/dua/dua_details/domain/services/dua_sharing_service.dart';
import 'package:one_ummah/features/dua/dua_bookmark/presentation/presenter/dua_bookmark_ui_state.dart';
import 'package:one_ummah/features/dua/dua_bookmark/presentation/widgets/dua_bookmark_item_options_bottom_sheet.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/pages/dua_details_page.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_repository.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/dialogs/remove_dialog.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';
import 'package:one_ummah/shared/widgets/content_card/content_card.dart';

/// Page showing all bookmarked duas in a folder
class DuaBookmarkDetailsPage extends StatefulWidget {
  final int folderId;
  final String folderName;
  final Color folderColor;

  const DuaBookmarkDetailsPage({
    super.key,
    required this.folderId,
    required this.folderName,
    required this.folderColor,
  });

  @override
  State<DuaBookmarkDetailsPage> createState() => _DuaBookmarkDetailsPageState();
}

class _DuaBookmarkDetailsPageState extends State<DuaBookmarkDetailsPage> {
  late final DuaBookmarkPresenter _presenter;
  late final SettingsPresenter _settingsPresenter;
  late final DuaRepository _duaRepository;

  @override
  void initState() {
    super.initState();
    _presenter = locate<DuaBookmarkPresenter>();
    _settingsPresenter = locate<SettingsPresenter>();
    _duaRepository = locate<DuaRepository>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadBookmarks();
    });
  }

  Future<void> _loadBookmarks() async {
    await _presenter.loadBookmarksInFolder(
      context: context,
      folderId: widget.folderId,
    );
  }

  Future<void> _navigateToDua(DuaEntity dua) async {
    // Get current language code
    final languageCode = context.l10n.localeName;

    // Fetch category and subcategory entities
    final category = await _duaRepository.getCategoryById(
      dua.categoryId,
      languageCode: languageCode,
    );
    final subcategory = await _duaRepository.getSubcategoryById(
      dua.subcategoryId,
      languageCode: languageCode,
    );

    if (!mounted) return;

    if (category != null && subcategory != null) {
      context.navigatorPush(
        DuaDetailsPage(
          category: category,
          subCategory: subcategory,
          initialDuaId: dua.id,
        ),
      );
    } else {
      showMessage(message: 'Unable to navigate to dua');
    }
  }

  Future<void> _confirmDelete(DuaEntity dua) async {
    await RemoveDialog.show(
      context: context,
      title: context.l10n.removeBookmark,
      description: context.l10n.removeBookmarkConfirmation,
      onRemove: () async {
        final shouldGoBack = await _presenter.removeBookmarkFromFolder(
          context: context,
          duaId: dua.id,
          folderId: widget.folderId,
        );

        // Navigate back if folder is now empty
        if (shouldGoBack && mounted) {
          context.navigatorPop();
        }
      },
    );
  }

  void _showOptionsBottomSheet(DuaEntity dua) {
    DuaBookmarkItemOptionsBottomSheet.show(
      context: context,
      title: dua.name,
      onDirectTap: () => _navigateToDua(dua),
      onRemoveTap: () => _confirmDelete(dua),
      onCopyTap: () => _copyDua(dua),
      onShareTap: () => _shareDua(dua),
      onReportTap: () {
        // TODO: Implement report functionality
      },
    );
  }

  Future<void> _copyDua(DuaEntity dua) async {
    await DuaSharingService.copyDua(
      duas: [dua],
      scope: FormattedDuaContentScope.fullCopy,
    );
    if (mounted) {
      showCopySuccessMessage(message: context.l10n.duaCopiedToClipboard);
    }
  }

  Future<void> _shareDua(DuaEntity dua) async {
    await DuaSharingService.shareDua(duas: [dua]);
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return PresentableWidgetBuilder<DuaBookmarkPresenter>(
      presenter: _presenter,
      builder: () {
        final DuaBookmarkUiState uiState = _presenter.uiState.value;
        final List<DuaEntity> bookmarks = _presenter.sortedBookmarksInFolder;

        return PresentableWidgetBuilder<SettingsPresenter>(
          presenter: _settingsPresenter,
          builder: () {
            final selectedFont =
                _settingsPresenter.currentUiState.selectedArabicFont;
            final arabicFontFamily = selectedFont.fontFamily;
            final arabicFontSize = twentyFourPx;

            // Get theme from provider with arabic font family
            final cardTheme =
                ContentCardThemeProvider.getContentCardDetailsTheme(
                  context,
                  arabicFontSize: arabicFontSize,
                  arabicFontFamily: arabicFontFamily,
                );

            return Scaffold(
              appBar: CustomAppBar(title: widget.folderName),
              body: uiState.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : bookmarks.isEmpty
                  ? _EmptyState(themeColor: themeColor)
                  : ListView.builder(
                      padding: EdgeInsets.only(
                        left: tenPx,
                        right: tenPx,
                        top: tenPx,
                        bottom: sixtyPx,
                      ),
                      itemCount: bookmarks.length,
                      itemBuilder: (context, index) {
                        final dua = bookmarks[index];

                        return Padding(
                          padding: EdgeInsets.only(bottom: sixteenPx),
                          child: ContentCard.dua(
                            headerTitle: dua.name,
                            avatarData: (index + 1).toString(),
                            topNote: dua.topNote,
                            content: dua.content,
                            arabicText: dua.arabicText,
                            transliterationText: dua.transliteration,
                            translationText: dua.translation,
                            referenceText: dua.reference,
                            note: dua.note,
                            isBookmarked: true,
                            showHeader: true,
                            showHeaderTrailing: true,
                            showArabicText: true,
                            showTransliteration: true,
                            showTranslation: true,
                            showReference: true,
                            showNote: true,
                            showActions: false,
                            showOptionsAction: true,
                            onHeaderTrailingPressed: () =>
                                _showOptionsBottomSheet(dua),
                            backgroundColor: themeColor.cardBgColor,
                            theme: cardTheme,
                          ),
                        );
                      },
                    ),
            );
          },
        );
      },
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.themeColor});

  final AppThemeColor themeColor;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            SvgPath.icBoxSearch,
            colorFilter: ColorFilter.mode(
              themeColor.primaryColor,
              BlendMode.srcIn,
            ),
          ),
          gapH15,
          Text(
            context.l10n.noBookmarksFound,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: themeColor.primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
