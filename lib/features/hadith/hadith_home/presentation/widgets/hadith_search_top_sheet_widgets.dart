import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/search_type_enum.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/pages/hadith_search_results_page.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/presenter/hadith_home_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/widgets/hadith_select_books_widgets.dart';
import 'package:one_ummah/shared/components/dialogs/custom_animated_dialog/custom_animated_dialog.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';
import 'package:one_ummah/shared/components/selectors/selection_box/selection_box.dart';
import 'package:one_ummah/shared/components/top_sheets/search_top_sheet/src/widgets/search_option_list.dart';
import 'package:one_ummah/shared/components/top_sheets/search_top_sheet/src/widgets/section_title.dart';
import 'package:one_ummah/shared/external_libs/custom_library/submit_button.dart';

/// A search top sheet for the Hadith home page.
///
/// Slides down from the top when triggered. Contains:
/// - Title "Hadith Search"
/// - Search input field with trailing search icon
/// - "Select Books" section with book multi-select
/// - "Search Method" section with radio options (Normal, Exact Match, Partial)
/// - "Search Now" button with loading state
class HadithHomeSearchTopSheetWidgets extends StatefulWidget {
  const HadithHomeSearchTopSheetWidgets({super.key});

  /// Shows the Hadith search top sheet with slide-down animation.
  static Future<void> show(BuildContext context) async {
    await showAnimatedDialog(
      context: context,
      barrierDismissible: true,
      animationType: DialogTransitionType.slideFromTop,
      alignment: Alignment.topCenter,
      barrierColor: Colors.black54,
      builder: (BuildContext context) =>
          const HadithHomeSearchTopSheetWidgets(),
    );
  }

  @override
  State<HadithHomeSearchTopSheetWidgets> createState() =>
      _HadithHomeSearchTopSheetWidgetsState();
}

class _HadithHomeSearchTopSheetWidgetsState
    extends State<HadithHomeSearchTopSheetWidgets> {
  final TextEditingController _queryController = TextEditingController();
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    // Initialize with any existing search query
    final presenter = locate<HadithHomePresenter>();
    _queryController.text = presenter.searchQuery;
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  Future<void> _onSearchTap(HadithHomePresenter presenter) async {
    final query = _queryController.text.trim();
    if (query.isEmpty) return;

    setState(() {
      _isSearching = true;
    });

    try {
      if (!mounted) return;

      // Close the dialog first
      Navigator.pop(context);

      // Convert search type index to enum
      final searchType = switch (presenter.searchTypeIndex) {
        1 => HadithSearchType.full,
        2 => HadithSearchType.partial,
        _ => HadithSearchType.normal,
      };

      // Get selected book IDs as list (or null for all books)
      final selectedBookIds = presenter.selectedSearchBookIds.isEmpty
          ? null
          : presenter.selectedSearchBookIds.toList();

      // Navigate to results page which will perform the search
      context.navigatorPush(
        HadithSearchResultsPage(
          searchQuery: query,
          selectedBooks: selectedBookIds,
          searchType: searchType,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSearching = false;
        });
      }
    }
  }

  Future<void> _openBookSelection(HadithHomePresenter presenter) async {
    final result = await context.navigatorPush<Set<int>>(
      HadithBookSelectionPage(
        books: presenter.books,
        selectedBookIds: presenter.selectedSearchBookIds,
        languageCode: presenter.getCurrentLanguageCode(),
      ),
    );

    if (result != null) {
      // Update selected books based on returned IDs
      // First clear selection, then select the returned ones
      presenter.clearBookSelection();
      for (final bookId in result) {
        presenter.toggleBookSelection(bookId);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final HadithHomePresenter presenter = locate<HadithHomePresenter>();
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return PresentableWidgetBuilder<HadithHomePresenter>(
      presenter: presenter,
      builder: () {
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
                              context.l10n.hadithSearch,
                              style: textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          gapH20,

                          // Search Input Field
                          UserInputField(
                            textEditingController: _queryController,
                            hintText: context.l10n.searchHadithNumberAndWord,
                            suffixIconPath: SvgPath.icSearch,
                            showSuffixIcon: true,
                            showPrefixIcon: false,
                            borderColor: themeColor.borderColor,
                            borderWidth: onePx,
                            fillColor: themeColor.cardBgColor,
                            borderRadius: radius10,
                            onFieldSubmitted: (_) => _onSearchTap(presenter),
                          ),
                          gapH20,

                          // Select Books Section
                          SectionTitle(title: context.l10n.selectBooks),
                          gapH8,
                          SelectionBox(
                            value: presenter.getSelectedBooksDisplayText(
                              context.l10n.selectBookOrSearchAllBooks,
                            ),
                            onTap: () => _openBookSelection(presenter),
                          ),
                          gapH20,

                          // Search Method Section (Normal, Exact Match, Partial)
                          SectionTitle(title: context.l10n.selectSearchMethod),
                          gapH8,
                          SearchOptionList(
                            items: [
                              context.l10n.normal,
                              context.l10n.exactMatch,
                              context.l10n.partial,
                            ],
                            groupValue: presenter.searchTypeIndex,
                            onChanged: (int value) {
                              presenter.setSearchTypeByIndex(value);
                            },
                          ),
                          gapH20,

                          // Submit Button with loading state
                          _isSearching
                              ? Center(
                                  child: SizedBox(
                                    height: 48,
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        color: themeColor.primaryColor,
                                      ),
                                    ),
                                  ),
                                )
                              : SubmitButton(
                                  title: context.l10n.searchNow,
                                  buttonColor: themeColor.primaryColor,
                                  textColor: themeColor.buttonTextColor,
                                  onTap: () => _onSearchTap(presenter),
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
      },
    );
  }
}
