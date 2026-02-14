import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';
import 'package:one_ummah/shared/widgets/dua/expandable_sub_category_item.dart';
import 'package:one_ummah/features/test_dua_page/test_dua_details_page/presentation/pages/test_dua_details_page.dart';
import 'package:one_ummah/features/test_dua_page/test_dua_subcategory_page/presentation/presenter/test_dua_subcategory_presenter.dart';

class TestDuaSubCategoryPage extends StatefulWidget {
  const TestDuaSubCategoryPage({super.key, required this.title});

  final String title;

  @override
  State<TestDuaSubCategoryPage> createState() => _TestDuaSubCategoryPageState();
}

class _TestDuaSubCategoryPageState extends State<TestDuaSubCategoryPage> {
  final TextEditingController _searchController = TextEditingController();
  final TestDuaSubCategoryPresenter _presenter = TestDuaSubCategoryPresenter();
  String _searchQuery = '';
  final Set<int> _expandedIds = {};

  List<DuaEntity> _getDuasForSubCategory(int subCategoryId) {
    return _presenter.getDuasMap()[subCategoryId] ?? [];
  }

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
      body: CustomScrollView(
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
                textEditingController: _searchController,
                hintText: 'Search by subcategories name',
                prefixIconPath: SvgPath.icSearch,
                prefixIconColor: contextColor.subTitleColor,
                showSuffixIcon: _searchQuery.isNotEmpty,
                suffixIconPath: SvgPath.icX,
                borderColor: contextColor.primaryColor10,
                borderWidth: onePx,
                fillColor: contextColor.cardBgColor,
                onTapSuffixIcon: () {
                  _searchController.clear();
                  setState(() => _searchQuery = '');
                },
                onChanged: (query) {
                  setState(() => _searchQuery = query);
                },
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(twelvePx, fivePx, twelvePx, 0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final subCategory = _filteredSubCategories[index];
                final isExpanded = _expandedIds.contains(subCategory.id);
                final duas = _getDuasForSubCategory(subCategory.id);

                return ExpandableSubCategoryItem(
                  key: ValueKey(subCategory.id),
                  subCategory: subCategory,
                  isExpanded: isExpanded,
                  isLoading: false,
                  duas: duas,
                  category: _presenter.getCategory(),
                  onTap: () {
                    FocusManager.instance.primaryFocus?.unfocus();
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
                      TestDuaDetailsPage(categoryTitle: widget.title),
                    );
                  },
                );
              }, childCount: _filteredSubCategories.length),
            ),
          ),
          const SliverToBoxAdapter(child: gapH100),
        ],
      ),
    );
  }
}
