import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/presenter/add_tafsir_sources_presenter.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/presenter/add_tafsir_sources_ui_state.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/tafsir_source_card.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/src/user_input_field_widget.dart';

/// Page for adding and managing Tafsir sources
/// Displays tafsir sources grouped by status and language with download functionality
class AddTafsirSourcesPage extends StatefulWidget {
  const AddTafsirSourcesPage({super.key});

  @override
  State<AddTafsirSourcesPage> createState() => _AddTafsirSourcesPageState();
}

class _AddTafsirSourcesPageState extends State<AddTafsirSourcesPage> {
  late AddTafsirSourcesPresenter _presenter;
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _presenter = AddTafsirSourcesPresenter();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Get selected sources that should be visible in tab bar
  List<TafsirSourceModel> _getVisibleSources() {
    return _presenter.visibleInTabBar;
  }

  /// Handle back navigation and return selected sources
  void _handleBackNavigation() {
    final List<TafsirSourceModel> visibleSources = _getVisibleSources();
    Navigator.pop(context, visibleSources);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return PresentableWidgetBuilder<AddTafsirSourcesPresenter>(
      presenter: _presenter,
      builder: () {
        final AppThemeColor themeColor = context.colors;
        final AddTafsirSourcesUiState uiState = _presenter.currentUiState;

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (bool didPop, dynamic result) {
            if (!didPop) {
              _handleBackNavigation();
            }
          },
          child: Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            appBar: CustomAppBar(
              title: l10n.addTafsirSources,
              centerTitle: false,
              isRoot: false,
              leading: IconButton(
                icon: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 20,
                  color: themeColor.textPrimaryColor,
                ),
                onPressed: _handleBackNavigation,
              ),
            ),
            body: Column(
              children: [
                // Search field with functionality
                Padding(
                  padding: paddingH12,
                  child: Column(
                    children: [
                      gapH12,
                      UserInputField(
                        textEditingController: _searchController,
                        hintText: l10n.searchTafsir,
                        fillColor: themeColor.cardBgColor,
                        prefixIconPath: SvgPath.icSearch,
                        onChanged: _presenter.onSearchQueryChanged,
                        suffixIconPath: uiState.searchQuery.isNotEmpty
                            ? SvgPath.icX
                            : null,
                        showSuffixIcon: uiState.searchQuery.isNotEmpty,
                        onTapSuffixIcon: uiState.searchQuery.isNotEmpty
                            ? () {
                                _searchController.clear();
                                _presenter.clearSearch();
                              }
                            : null,
                      ),
                    ],
                  ),
                ),

                // Scrollable card-based sections
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        gapH8,

                        // Downloaded tafsirs section
                        if (_presenter.downloadedSources.isNotEmpty)
                          DownloadedTafsirSectionCard(
                            title: l10n.downloaded,
                            sources: _presenter.downloadedSources,
                            onSourceTap: (String id) {
                              _presenter.toggleTabBarVisibility(id, context);
                            },
                            onDelete: (String id) {
                              _presenter.deleteSource(id, context);
                            },
                          ),

                        // Available for download sections by language
                        ..._buildLanguageSections(uiState, l10n),

                        gapH100,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Build language sections for available downloads
  List<Widget> _buildLanguageSections(
    AddTafsirSourcesUiState uiState,
    AppLocalizations l10n,
  ) {
    final List<Widget> sections = [];
    final Map<String, List<TafsirSourceModel>> sourcesByLanguage =
        _presenter.availableSourcesByLanguage;

    // Define language order
    const List<String> languageOrder = ['English', 'Bengali', 'Arabic', 'Urdu'];

    for (final String language in languageOrder) {
      final List<TafsirSourceModel>? sources = sourcesByLanguage[language];
      if (sources == null || sources.isEmpty) continue;

      final String languageCode = sources.first.languageCode;
      final String totalSize =
          uiState.languageTotalSizes[languageCode] ?? '0 MB';

      final bool isDownloadingLanguage = _presenter.isLanguageDownloading(
        languageCode,
      );
      final int languageProgress = _presenter.getLanguageDownloadProgress(
        languageCode,
      );

      sections.add(
        TafsirLanguageSectionCard(
          languageName: _getLocalizedLanguageName(language, l10n),
          languageCode: languageCode,
          sources: sources,
          totalSize: totalSize,
          onSourceTap: (String id) {
            _presenter.initiateDownload(id, context);
          },
          onDownload: (String id) {
            _presenter.initiateDownload(id, context);
          },
          onCancel: (String id) {
            // Check if this is a language code or a source ID
            if (id == languageCode) {
              _presenter.cancelDownloadByLanguage(languageCode);
            } else {
              _presenter.cancelDownload(id);
            }
          },
          onDownloadAll: () {
            _presenter.downloadAllByLanguage(languageCode, context);
          },
          isDownloadingAll: isDownloadingLanguage,
          downloadAllProgress: languageProgress,
        ),
      );
    }

    return sections;
  }

  /// Get localized language name
  String _getLocalizedLanguageName(String language, AppLocalizations l10n) {
    switch (language.toLowerCase()) {
      case 'english':
        return l10n.english;
      case 'bengali':
        return l10n.bengali;
      case 'arabic':
        return 'Arabic'; // TODO: Add to l10n
      case 'urdu':
        return 'Urdu'; // TODO: Add to l10n
      default:
        return language;
    }
  }
}
