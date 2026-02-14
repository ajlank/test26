import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/presenter/dua_details_ui_state.dart';
import 'package:one_ummah/features/test_dua_page/test_ruqyah_details_page/presentation/pages/test_ruqyah_details_page.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';
import 'package:one_ummah/shared/widgets/dua/expandable_sub_category_item.dart';
import 'package:one_ummah/features/test_dua_page/test_ruqyah_sub_category_page/presentation/presenter/test_ruqyah_sub_category_presenter.dart';

class TestRuqyahSubCategoryPage extends StatefulWidget {
  const TestRuqyahSubCategoryPage({super.key, required this.title});

  final String title;

  @override
  State<TestRuqyahSubCategoryPage> createState() =>
      _TestRuqyahSubCategoryPageState();
}

class _TestRuqyahSubCategoryPageState extends State<TestRuqyahSubCategoryPage> {
  final TextEditingController _searchController = TextEditingController();
  final TestRuqyahSubCategoryPresenter _presenter =
      TestRuqyahSubCategoryPresenter();
  String _searchQuery = '';
  final Set<int> _expandedIds = {};

  List<dynamic> get _filteredSubCategories {
    final subCategories = _presenter.getSubCategories();
    if (_searchQuery.isEmpty) return subCategories;
    return subCategories
        .where((s) => s.name.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final contextColor = context.colors;

    return Scaffold(
      appBar: CustomAppBar(title: widget.title),
      resizeToAvoidBottomInset: true,
      body: Padding(
        padding: paddingH12,
        child: Column(
          children: [
            gapH10,
            UserInputField(
              textEditingController: _searchController,
              hintText: 'Search by subcategories name',
              prefixIconPath: SvgPath.icSearch,
              prefixIconColor: contextColor.subTitleColor,
              borderColor: contextColor.borderColor,
              keyboardType: TextInputType.text,
              showSuffixIcon: _searchQuery.isNotEmpty,
              suffixIconPath: SvgPath.icX,
              borderWidth: onePx,
              fillColor: contextColor.cardBgColor,
              onTapSuffixIcon: () {
                _searchController.clear();
                setState(() => _searchQuery = '');
                FocusScope.of(
                  context,
                ).unfocus(disposition: UnfocusDisposition.scope);
              },
              onChanged: (query) {
                setState(() => _searchQuery = query);
              },
            ),
            gapH10,
            Expanded(child: _buildSubcategoryList(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildSubcategoryList(BuildContext context) {
    final subcategories = _filteredSubCategories;

    return ListView.builder(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).size.width * 0.2),
      itemCount: subcategories.length,
      itemBuilder: (context, index) {
        final subCategory = subcategories[index];
        final topics = _presenter.getTopicsMap()[subCategory.id];
        final hasTopics = topics != null && topics.isNotEmpty;

        if (!hasTopics) {
          return _buildSimpleItem(context, subCategory, index);
        }

        final isExpanded = _expandedIds.contains(subCategory.id);

        return ExpandableSubCategoryItem(
          key: ValueKey(subCategory.id),
          subCategory: subCategory,
          isExpanded: isExpanded,
          isLoading: false,
          duas: topics,
          category: _presenter.getCategory(),
          isTopicMode: true,
          contentType: DuaDetailsContentType.ruqyah,
          onTap: () {
            FocusScope.of(
              context,
            ).unfocus(disposition: UnfocusDisposition.scope);
            setState(() {
              if (isExpanded) {
                _expandedIds.remove(subCategory.id);
              } else {
                _expandedIds.add(subCategory.id);
              }
            });
          },
          onChildTap: (dua) {
            context.navigatorPush(
              TestRuqyahDetailsPage(
                title: subCategory.name,
                subCategoryId: subCategory.id,
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSimpleItem(
    BuildContext context,
    dynamic subCategory,
    int index,
  ) {
    final themeColor = context.colors;
    final theme = Theme.of(context);

    return Container(
      margin: paddingBottom16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
      ),
      child: InkWell(
        onTap: () {
          context.navigatorPush(
            TestRuqyahDetailsPage(
              title: subCategory.name,
              subCategoryId: subCategory.id,
            ),
          );
        },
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
                      subCategory.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontSize: context.bodyMediumFontSize,
                        fontWeight: FontWeight.w600,
                        color: themeColor.titleColor,
                      ),
                    ),
                    gapH4,
                    Text(
                      'Tap to view',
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
}
