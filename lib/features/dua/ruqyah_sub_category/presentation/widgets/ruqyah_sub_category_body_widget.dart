import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/presenter/dua_details_ui_state.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';
import 'package:one_ummah/features/dua/ruqyah_details/presentation/pages/instant_ruqyah_topics_page.dart';
import 'package:one_ummah/features/dua/ruqyah_details/presentation/pages/ruqyah_details_page.dart';
import 'package:one_ummah/features/dua/ruqyah_sub_category/presentation/presenter/ruqyah_sub_category_presenter.dart';
import 'package:one_ummah/features/dua/ruqyah_sub_category/presentation/presenter/ruqyah_sub_category_ui_state.dart';
import 'package:one_ummah/features/dua/ruqyah_sub_category/presentation/widgets/ruqyah_error_widget.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/feedback/customizable_feedback_widget.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';
import 'package:one_ummah/shared/widgets/dua/expandable_sub_category_item.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Body widget for Ruqyah Sub Category page
/// Matches RuqyahSubcategoryBodyWidget from dua-flutter-v4
class RuqyahSubCategoryBody extends StatelessWidget {
  final RuqyahSubCategoryUiState uiState;
  final RuqyahSubCategoryPresenter presenter;
  final RuqyahCategoryEntity category;

  const RuqyahSubCategoryBody({
    super.key,
    required this.uiState,
    required this.presenter,
    required this.category,
  });

  /// Get localized name for instant ruqyah subcategories (IDs 12, 13, 14)
  /// Uses Dua language setting (not app locale) to match database language selection
  String _getInstantRuqyahSubcategoryName(
    int subcategoryId,
    String fallbackName, {
    required bool isBengali,
  }) {
    if (category.id != 2) return fallbackName;
    switch (subcategoryId) {
      case 12:
        return isBengali ? 'সংক্ষিপ্ত রুকিয়াহ' : 'Brief Ruqyah';
      case 13:
        return isBengali ? 'মধ্যম পর্যায়ের রুকিয়াহ' : 'Medium Ruqyah';
      case 14:
        return isBengali ? 'দীর্ঘ রুকিয়াহ' : 'Long Ruqyah';
      default:
        return fallbackName;
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    final contextColor = context.colors;

    // Show error state
    if (uiState.errorState != null) {
      return RuqyahError(
        errorState: uiState.errorState!,
        onRetry: () => presenter.retryLastFailedOperation(),
        onRefresh: () => presenter.refresh(),
      );
    }

    // Show skeleton loading state
    final showSkeletonForLoading =
        uiState.isLoading && uiState.subcategories.isEmpty;

    if (uiState.subcategories.isEmpty) {
      if (showSkeletonForLoading) {
        return _buildSkeletonLoadingState(context);
      }
      return CustomizableFeedbackWidget(
        svgPath: SvgPath.icSearch,
        messageTitle: locale.noResultsFoundTitle,
        messageDescription: locale.noResultsFound,
      );
    }

    return Padding(
      padding: paddingH12,
      child: Column(
        children: [
          gapH10,
          // Search input
          UserInputField(
            textEditingController: presenter.searchController,
            hintText: locale.searchBySubcategoriesName,
            prefixIconPath: SvgPath.icSearch,
            prefixIconColor: contextColor.subTitleColor,
            borderColor: contextColor.borderColor,
            keyboardType: TextInputType.text,
            showSuffixIcon: uiState.searchQuery.isNotEmpty,
            suffixIconPath: SvgPath.icX,
            borderWidth: onePx,
            fillColor: contextColor.cardBgColor,
            onTapSuffixIcon: () {
              presenter.clearSearch();
              FocusScope.of(
                context,
              ).unfocus(disposition: UnfocusDisposition.scope);
            },
            onChanged: (query) => presenter.searchSubcategories(query),
          ),
          gapH10,
          Expanded(
            child: uiState.isSearchResultEmpty
                ? _buildNoResultsWidget(context)
                : _buildSubcategoryList(context),
          ),
        ],
      ),
    );
  }

  Widget _buildNoResultsWidget(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).size.width * 0.25,
      ),
      child: CustomizableFeedbackWidget(
        messageTitle: locale.noResultsFoundTitle,
        messageDescription:
            '"${uiState.searchQuery}" ${locale.didNotMatchSubcategories}',
        svgPath: SvgPath.icSearch,
      ),
    );
  }

  Widget _buildSubcategoryList(BuildContext context) {
    final subcategories = uiState.filteredSubcategories;
    final isBengali =
        locate<SettingsPresenter>().currentUiState.selectedDuaLanguage ==
        'Bengali';

    return ListView.builder(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).size.width * 0.2),
      itemCount: subcategories.length,
      itemBuilder: (context, index) {
        final subcategory = subcategories[index];
        final isExpanded =
            uiState.expandedTopics.contains(subcategory.id) ||
            uiState.expandedSubCategoryIds.contains(subcategory.id);
        final isLoading =
            uiState.loadingTopics.contains(subcategory.id) ||
            uiState.loadingSubCategoryIds.contains(subcategory.id);
        final duas = uiState.subcategoryDuas[subcategory.id];

        final hasLoadedTopics =
            duas != null && duas.any((d) => d.id > 0 && d.name.isNotEmpty);
        final loadedTopicCount = hasLoadedTopics
            ? duas.where((d) => d.id > 0).map((d) => d.id).toSet().length
            : 0;
        final displayTopicCount = hasLoadedTopics
            ? loadedTopicCount
            : subcategory.topicCount;
        final hasTopics = hasLoadedTopics || displayTopicCount > 0;

        if (!hasTopics) {
          return _buildSimpleItem(
            context,
            subcategory,
            index,
            isBengali: isBengali,
          );
        }

        final subcategoryName = _getInstantRuqyahSubcategoryName(
          subcategory.id,
          subcategory.name,
          isBengali: isBengali,
        );
        final normalizedSubCategory = SubcategoryEntity(
          id: subcategory.id,
          name: subcategoryName,
          categoryId: subcategory.categoryId,
          duaCount: displayTopicCount,
        );

        final normalizedCategory = CategoryEntity(
          id: category.id,
          name: category.name,
          icon: category.icon,
          duaCount: category.duaCount,
          subcategoryCount: category.subcategoryCount,
        );

        return ExpandableSubCategoryItem(
          key: ValueKey(subcategory.id),
          subCategory: normalizedSubCategory,
          isExpanded: isExpanded,
          isLoading: isLoading,
          duas: duas,
          category: normalizedCategory,
          isTopicMode: true,
          contentType: DuaDetailsContentType.ruqyah,
          onTap: () {
            FocusScope.of(
              context,
            ).unfocus(disposition: UnfocusDisposition.scope);
            presenter.toggleSubcategoryExpansion(subcategory.id);
          },
          onChildTap: (dua) =>
              _navigateToTopicDetail(context, subcategory, dua),
        );
      },
    );
  }

  void _navigateToSubcategoryDetails(
    BuildContext context,
    RuqyahSubcategoryEntity subcategory,
  ) {
    FocusManager.instance.primaryFocus?.unfocus();
    // Category 2 or type 'instant' is instant ruqyah - uses InstantRuqyahTopicsPage
    final isInstantRuqyah =
        category.id == 2 || category.type.toLowerCase() == 'instant';

    if (isInstantRuqyah) {
      context.navigatorPush(InstantRuqyahTopicsPage(subcategory: subcategory));
    } else {
      // Other categories use RuqyahDetailsPage
      context.navigatorPush(
        RuqyahDetailsPage(
          category: category,
          initialSubcategoryId: subcategory.id,
        ),
      );
    }
  }

  void _navigateToTopicDetail(
    BuildContext context,
    RuqyahSubcategoryEntity subcategory,
    DuaEntity topic,
  ) {
    FocusManager.instance.primaryFocus?.unfocus();
    // Category 2 or type 'instant' is instant ruqyah - uses InstantRuqyahTopicsPage
    final isInstantRuqyah =
        category.id == 2 || category.type.toLowerCase() == 'instant';

    if (isInstantRuqyah) {
      context.navigatorPush(
        InstantRuqyahTopicsPage(
          subcategory: subcategory,
          initialTopicId: topic.id,
        ),
      );
    } else {
      // Other categories use RuqyahDetailsPage with initial topic
      context.navigatorPush(
        RuqyahDetailsPage(
          category: category,
          initialSubcategoryId: subcategory.id,
          initialTopicId: topic.id,
        ),
      );
    }
  }

  Widget _buildSimpleItem(
    BuildContext context,
    RuqyahSubcategoryEntity subcategory,
    int index, {
    required bool isBengali,
  }) {
    final themeColor = context.colors;
    final theme = Theme.of(context);
    final locale = AppLocalizations.of(context)!;
    final subcategoryName = _getInstantRuqyahSubcategoryName(
      subcategory.id,
      subcategory.name,
      isBengali: isBengali,
    );

    return Container(
      margin: paddingBottom16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
      ),
      child: InkWell(
        onTap: () => _navigateToSubcategoryDetails(context, subcategory),
        borderRadius: radius12,
        child: Padding(
          padding: padding16,
          child: Row(
            children: [
              Container(
                width: fortyPx,
                height: fortyPx,
                decoration: BoxDecoration(
                  color: themeColor.primaryColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: themeColor.primaryColor,
                    ),
                  ),
                ),
              ),
              gapW12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subcategoryName,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontSize: context.bodyMediumFontSize,
                        fontWeight: FontWeight.w600,
                        color: themeColor.titleColor,
                      ),
                    ),
                    gapH4,
                    Text(
                      locale.tapToView,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: themeColor.subTitleColor,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: themeColor.subTitleColor),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonLoadingState(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    final contextColor = context.colors;

    return Padding(
      padding: paddingH12,
      child: Column(
        children: [
          gapH20,
          UserInputField(
            textEditingController: TextEditingController(),
            hintText: locale.searchBySubcategoriesName,
            prefixIconPath: SvgPath.icSearch,
            prefixIconColor: contextColor.subTitleColor,
            borderColor: Colors.grey.shade300,
            keyboardType: TextInputType.text,
            borderWidth: onePx,
            fillColor: contextColor.cardBgColor,
          ),
          gapH10,
          Expanded(
            child: Skeletonizer(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: eightPx),
                    padding: padding16,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: radius12,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: fortyPx,
                          height: fortyPx,
                          decoration: const BoxDecoration(
                            color: Colors.grey,
                            shape: BoxShape.circle,
                          ),
                        ),
                        gapW12,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: sixteenPx,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.grey,
                                  borderRadius: radius4,
                                ),
                              ),
                              gapH8,
                              Container(
                                height: twelvePx,
                                width: 120.0,
                                decoration: BoxDecoration(
                                  color: Colors.grey,
                                  borderRadius: radius4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
