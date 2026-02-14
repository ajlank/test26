import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/search/domain/entities/search_enums.dart';
import 'package:one_ummah/features/quran/search/presentation/pages/search_result_page.dart';
import 'package:one_ummah/features/quran/search/presentation/presenter/quran_search_presenter.dart';
import 'package:one_ummah/features/settings/translation_selection/presentation/pages/translation_selection_page.dart';
import 'package:one_ummah/shared/components/dialogs/custom_animated_dialog/custom_animated_dialog.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';
import 'package:one_ummah/shared/components/selectors/selection_box/selection_box.dart';
import 'package:one_ummah/shared/components/top_sheets/search_top_sheet/src/widgets/search_info_notice.dart';
import 'package:one_ummah/shared/components/top_sheets/search_top_sheet/src/widgets/search_option_list.dart';
import 'package:one_ummah/shared/components/top_sheets/search_top_sheet/src/widgets/section_title.dart';
import 'package:one_ummah/shared/external_libs/custom_library/submit_button.dart';

/// A search top sheet for the Quran home page.
///
/// Slides down from the top when triggered. Contains:
/// - Title "Quran Search"
/// - Search input field with trailing search icon
/// - "Search In" section with radio options (Translation, Tafseer, Ayah)
/// - "Choose Translation" section with selection box
/// - "Search By" section with radio options (Normal, Exact, Partial)
/// - Info notice showing search type description
/// - "Search Now" button
class SearchTopSheet extends StatefulWidget {
  const SearchTopSheet({super.key});

  /// Shows the Quran search top sheet with slide-down animation.
  static Future<void> show(BuildContext context) async {
    await showAnimatedDialog(
      context: context,
      barrierDismissible: true,
      animationType: DialogTransitionType.slideFromTop,
      alignment: Alignment.topCenter,
      barrierColor: Colors.black54,
      builder: (BuildContext context) => const SearchTopSheet(),
    );
  }

  @override
  State<SearchTopSheet> createState() => _SearchTopSheetState();
}

class _SearchTopSheetState extends State<SearchTopSheet> {
  final TextEditingController _queryController = TextEditingController();
  late QuranSearchPresenter _searchPresenter;

  /// Search In: 0 = Translation, 1 = Tafseer, 2 = Ayah (Arabic)
  int _searchInValue = 0;

  /// Search By: 0 = Normal, 1 = Exact, 2 = Partial
  int _searchByValue = 0;

  // Local state for selected translations in search context
  late List<String> _selectedTranslations;
  bool _isLoadingSelection = true;
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _searchPresenter = locate<QuranSearchPresenter>();
    _fetchInitialSelections();
  }

  Future<void> _fetchInitialSelections() async {
    final cacheService = locate<LocalCacheService>();
    final List<dynamic>? cached = cacheService.getData(
      key: CacheKeys.selectedTranslations,
    );

    if (cached != null) {
      _selectedTranslations = List<String>.from(cached);
    } else {
      _selectedTranslations = ['en']; // Default to English
    }
    if (mounted) {
      setState(() {
        _isLoadingSelection = false;
      });
    }
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  String _formatTranslationName(String fileName) {
    final parts = fileName.split('_');
    return parts
        .map((part) => part[0].toUpperCase() + part.substring(1))
        .join(' ');
  }

  String _getSelectionDisplayText() {
    if (_isLoadingSelection) return 'Loading...';
    if (_selectedTranslations.isEmpty) return 'Select Translation';

    if (_selectedTranslations.length == 1) {
      return _formatTranslationName(_selectedTranslations.first);
    }

    return '${_selectedTranslations.length} translations selected';
  }

  SearchCategory _getSearchCategory() {
    switch (_searchInValue) {
      case 0:
        return SearchCategory.translation;
      case 1:
        return SearchCategory.tafsir;
      case 2:
        return SearchCategory.arabic;
      default:
        return SearchCategory.translation;
    }
  }

  SearchType _getSearchType() {
    switch (_searchByValue) {
      case 0:
        return SearchType.normal;
      case 1:
        return SearchType.exact;
      case 2:
        return SearchType.partial;
      default:
        return SearchType.normal;
    }
  }

  Future<void> _performSearch() async {
    final query = _queryController.text.trim();

    if (query.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a search query')),
      );
      return;
    }

    if (query.length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter at least 3 characters')),
      );
      return;
    }

    setState(() {
      _isSearching = true;
    });

    // Update presenter with search parameters
    _searchPresenter.queryController.text = query;
    _searchPresenter.updateSearchCategory(_getSearchCategory());
    _searchPresenter.updateSearchType(_getSearchType());
    _searchPresenter.updateSelectedTranslations(_selectedTranslations);

    // Perform the search
    await _searchPresenter.performSearch();

    if (mounted) {
      setState(() {
        _isSearching = false;
      });

      // Close the top sheet
      Navigator.pop(context);

      // Navigate to search results page
      SearchResultPage.navigate(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return Material(
      type: MaterialType.transparency,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: themeColor.cardColor,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(twelvePx),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                child: Padding(
                  padding: padding20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      gapH8,

                      // Title
                      Center(
                        child: Text(
                          context.l10n.quranSearch,
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      gapH20,

                      // Search Input Field
                      UserInputField(
                        textEditingController: _queryController,
                        hintText: context.l10n.searchSurahAyah,
                        suffixIconPath: SvgPath.icSearch,
                        showSuffixIcon: true,
                        showPrefixIcon: false,
                        borderColor: themeColor.primaryColor,
                        borderWidth: onePx,
                        fillColor: themeColor.cardBgColor,
                        borderRadius: radius10,
                      ),
                      gapH20,

                      // Search In Section
                      SectionTitle(title: context.l10n.searchIn),
                      gapH8,
                      SearchOptionList(
                        items: [
                          context.l10n.translation,
                          context.l10n.tafsir,
                          context.l10n.ayah,
                        ],
                        groupValue: _searchInValue,
                        onChanged: (int value) {
                          setState(() {
                            _searchInValue = value;
                          });
                        },
                      ),
                      gapH20,

                      // Choose Translation Section (only visible for translation search)
                      if (_searchInValue == 0) ...[
                        SectionTitle(
                          title: context.l10n.chooseTranslation,
                          note: '(${context.l10n.chooseUpTo3})',
                        ),
                        gapH8,
                        SelectionBox(
                          value: _getSelectionDisplayText(),
                          onTap: () => context.navigatorPush(
                            TranslationSelectionPage(
                              nonPersistentSelections: _selectedTranslations,
                              onSelectionChanged: (updatedList) {
                                setState(() {
                                  _selectedTranslations = updatedList;
                                });
                              },
                            ),
                          ),
                        ),
                        gapH20,
                      ],

                      // Search By Section
                      SectionTitle(title: context.l10n.searchBy),
                      gapH8,
                      SearchOptionList(
                        items: [
                          context.l10n.normal,
                          context.l10n.exact,
                          context.l10n.partial,
                        ],
                        groupValue: _searchByValue,
                        onChanged: (int value) {
                          setState(() {
                            _searchByValue = value;
                          });
                        },
                      ),

                      // Info Notice
                      SearchInfoNotice(text: context.l10n.searchNotice),
                      gapH20,

                      // Submit Button
                      SubmitButton(
                        title: _isSearching
                            ? 'Searching...'
                            : context.l10n.searchNow,
                        buttonColor: themeColor.primaryColor,
                        textColor: themeColor.buttonTextColor,
                        onTap: _isSearching ? null : _performSearch,
                        buttonRadius: eightPx,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
