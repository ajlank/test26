import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/shared/components/list_tiles/content_list_tile/content_list_tile.dart';
import 'package:one_ummah/features/test_dua_page/test_dua_page/presentation/presenter/test_dua_presenter.dart';
import 'package:one_ummah/features/test_dua_page/test_dua_subcategory_page/presentation/pages/test_dua_sub_category_page.dart';

class DuaListWidget extends StatelessWidget {
  final TestDuaPresenter presenter;
  const DuaListWidget({super.key, required this.presenter});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final contextColor = context.colors;
    final duaCategories = presenter.getDuaCategories();

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(
            horizontal: twelvePx,
            vertical: fifteenPx,
          ),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              if (index.isOdd) return gapH10;
              final actualIndex = index ~/ 2;
              final category = duaCategories[actualIndex];
              return ContentListTile(
                padding: padding12,
                borderRadius: 12,
                enableRipple: true,
                onTap: () {
                  context.navigatorPush(
                    TestDuaSubCategoryPage(title: category.title),
                  );
                },
                leading: Container(
                  width: fortyFivePx,
                  height: fortyFivePx,
                  decoration: BoxDecoration(
                    color: contextColor.primaryColor10,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      category.icon,
                      style: TextStyle(fontSize: twentyFourPx),
                    ),
                  ),
                ),
                leadingGap: twelvePx,
                title: category.title,
                subtitle: category.subcategories,
                titleStyle: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: context.titleMediumFontSize,
                ),
                subtitleStyle: theme.textTheme.bodySmall?.copyWith(
                  color: contextColor.textSecondaryColor,
                ),
                trailing: '${category.duaCount}',
                trailingLabel: 'Duas',
                trailingStyle: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: twentyPx,
                  color: contextColor.textPrimaryColor,
                ),
                trailingLabelStyle: theme.textTheme.bodySmall?.copyWith(
                  color: contextColor.textSecondaryColor,
                  fontSize: twelvePx,
                ),
              );
            }, childCount: duaCategories.length * 2 - 1),
          ),
        ),
        const SliverToBoxAdapter(child: gapH100),
      ],
    );
  }
}
