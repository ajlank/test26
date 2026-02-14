import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/feedback/customizable_feedback_widget.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';
import 'package:one_ummah/shared/widgets/dua/expandable_sub_category_item.dart';

/// Body content widget for Sub Category page (supports both Dua and Ruqyah)
class SubCategoryBodyWidget extends StatelessWidget {
  const SubCategoryBodyWidget({
    super.key,
    required this.presenter,
    required this.uiState,
  });

  final dynamic presenter;
  final dynamic uiState;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    final contextColor = context.colors;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(
              left: twelvePx,
              right: twelvePx,
              top: tenPx,
              bottom: fivePx,
            ),
            child: UserInputField(
              textEditingController: presenter.searchController,
              hintText: locale.searchBySubcategoriesName,
              prefixIconPath: SvgPath.icSearch,
              prefixIconColor: contextColor.subTitleColor,
              showSuffixIcon: uiState.searchQuery.isNotEmpty,
              suffixIconPath: SvgPath.icX,
              borderColor: contextColor.primaryColor10,
              borderWidth: onePx,
              fillColor: contextColor.cardBgColor,
              onTapSuffixIcon: () {
                presenter.clearSearch();
              },
              onChanged: (query) {
                presenter.searchSubCategories(query);
              },
            ),
          ),
        ),

        // Loading state
        if (uiState.isLoading && presenter.filteredSubCategories.isEmpty)
          const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          ),

        // Empty state when search has no results
        if (!uiState.isLoading && presenter.isSearchResultEmpty)
          SliverFillRemaining(
            child: CustomizableFeedbackWidget(
              messageTitle: locale.noResultsFoundTitle,
              messageDescription:
                  '"${uiState.searchQuery}" ${locale.didNotMatchSubcategories}',
              svgPath: SvgPath.icSearch,
            ),
          ),

        // Empty state when no subcategories
        if (!uiState.isLoading &&
            !presenter.hasSubCategories &&
            !presenter.isSearchResultEmpty)
          SliverFillRemaining(
            child: CustomizableFeedbackWidget(
              messageTitle: locale.noResultsFoundTitle,
              messageDescription: locale.noResultsFound,
              svgPath: SvgPath.icSearch,
            ),
          ),

        // Sub category list
        if (presenter.hasSubCategories)
          SliverPadding(
            padding: EdgeInsets.fromLTRB(twelvePx, fivePx, twelvePx, 0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final dynamic rawSubCategory =
                    presenter.filteredSubCategories[index];
                final subCategory = _normalizeSubCategory(rawSubCategory);
                final isExpanded = presenter.isSubCategoryExpanded(
                  subCategory.id,
                );
                final isLoading = presenter.isDuasLoading(subCategory.id);
                final normalizedDuas = _normalizeDuas(
                  presenter.getDuasForSubCategory(subCategory.id),
                );
                final category = _normalizeCategory(presenter.currentCategory);

                return ExpandableSubCategoryItem(
                  key: ValueKey(subCategory.id),
                  subCategory: subCategory,
                  isExpanded: isExpanded,
                  isLoading: isLoading,
                  duas: normalizedDuas,
                  category: category,
                  onTap: () {
                    FocusManager.instance.primaryFocus?.unfocus();
                    presenter.toggleSubCategoryExpansion(subCategory.id);
                  },
                );
              }, childCount: presenter.filteredSubCategories.length),
            ),
          ),

        // Bottom spacing
        SliverToBoxAdapter(child: gapH100),
      ],
    );
  }

  SubcategoryEntity _normalizeSubCategory(dynamic subCategory) {
    if (subCategory is SubcategoryEntity) {
      return subCategory;
    }

    // Handle RuqyahSubcategoryEntity which has topicCount instead of duaCount
    if (subCategory is RuqyahSubcategoryEntity) {
      return SubcategoryEntity(
        id: subCategory.id,
        name: subCategory.name,
        categoryId: subCategory.categoryId,
        duaCount: subCategory.topicCount,
      );
    }

    return SubcategoryEntity(
      id: _readSafely(() => (subCategory as dynamic).id as int?) ?? 0,
      name: _readSafely(() => (subCategory as dynamic).name as String?) ?? '',
      duaCount:
          _readSafely(() => (subCategory as dynamic).duaCount as int?) ??
          _readSafely(() => (subCategory as dynamic).topicCount as int?) ??
          0,
      categoryId: _readSafely(
        () => (subCategory as dynamic).categoryId as int?,
      ),
    );
  }

  List<DuaEntity>? _normalizeDuas(dynamic rawDuas) {
    if (rawDuas is List<DuaEntity>) {
      return rawDuas;
    }

    if (rawDuas is List) {
      return rawDuas.map((dua) {
        return DuaEntity(
          id: _readSafely(() => (dua as dynamic).id as int?) ?? 0,
          name: _readSafely(() => (dua as dynamic).name as String?) ?? '',
          categoryId:
              _readSafely(() => (dua as dynamic).categoryId as int?) ?? 0,
          subcategoryId:
              _readSafely(() => (dua as dynamic).subcategoryId as int?) ?? 0,
        );
      }).toList();
    }

    return null;
  }

  CategoryEntity _normalizeCategory(dynamic category) {
    if (category is CategoryEntity) {
      return category;
    }
    if (category is RuqyahCategoryEntity) {
      return CategoryEntity(
        id: category.id,
        name: category.name,
        icon: category.icon,
        duaCount: category.duaCount,
        subcategoryCount: category.subcategoryCount,
      );
    }

    return CategoryEntity(
      id: _readSafely(() => category?.id as int?) ?? 0,
      name: _readSafely(() => category?.name as String?) ?? '',
      icon: _readSafely(() => category?.icon as String?),
      duaCount: _readSafely(() => category?.duaCount as int?) ?? 0,
      subcategoryCount: _readSafely(() => category?.subcatCount as int?) ?? 0,
    );
  }

  T? _readSafely<T>(T? Function() reader) {
    try {
      return reader();
    } catch (_) {
      return null;
    }
  }
}
