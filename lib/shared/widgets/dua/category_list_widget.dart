import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/shared/components/list_tiles/content_list_tile/content_list_tile.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';

class CategoryListWidget extends StatelessWidget {
  final List<CategoryEntity>? duaCategories;
  final List? ruqyahCategories;
  final Function(dynamic)? onCategoryTap;

  const CategoryListWidget({
    super.key,
    this.duaCategories,
    this.ruqyahCategories,
    this.onCategoryTap,
  }) : assert(
         duaCategories != null || ruqyahCategories != null,
         'Either duaCategories or ruqyahCategories must be provided',
       );

  @override
  Widget build(BuildContext context) {
    final List categories = duaCategories ?? ruqyahCategories ?? [];
    if (categories.isEmpty) {
      return CustomScrollView(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        slivers: [
          SliverFillRemaining(
            child: Center(
              child: Text(
                context.l10n.noDataAvailable,
                style: context.textTheme.bodyLarge,
              ),
            ),
          ),
        ],
      );
    }

    return CustomScrollView(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      slivers: [
        const SliverToBoxAdapter(child: gapH5),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final actualIndex = index ~/ 2;

            if (index.isEven) {
              if (actualIndex >= categories.length) {
                return null;
              }
              final categoryItem = categories[actualIndex];
              return _buildCategoryItem(context, categoryItem, actualIndex);
            } else {
              if (actualIndex >= categories.length - 1) {
                return null;
              }
              return gapH10;
            }
          }, childCount: categories.length * 2 - 1),
        ),
        const SliverToBoxAdapter(child: gapH100),
      ],
    );
  }

  Widget _buildCategoryItem(
    BuildContext context,
    dynamic categoryItem,
    int index,
  ) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;
    final bool isRuqyah = ruqyahCategories != null;

    return ContentListTile(
      padding: const EdgeInsets.fromLTRB(twelvePx, eightPx, twelvePx, eightPx),
      leading: _buildCategoryIcon(categoryItem, themeColor),
      leadingGap: fourteenPx,
      title: categoryItem.name,
      titleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: context.titleMediumFontSize,
        fontWeight: FontWeight.w600,
        color: themeColor.textPrimaryColor,
      ),
      subtitle: context.l10n.subcategoriesCount(
        (categoryItem.subcategoryCount as int).toLocalizedString(context),
      ),
      subtitleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: context.titleSmallFontSize,
        color: themeColor.subTitleColor,
      ),
      trailing: isRuqyah
          ? null
          : (categoryItem.duaCount as int).toLocalizedString(context),
      trailingLabel: isRuqyah ? null : context.l10n.duas,
      trailingStyle: isRuqyah
          ? null
          : textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: context.titleLargeFontSize,
              color: themeColor.textPrimaryColor,
            ),
      trailingLabelStyle: isRuqyah
          ? null
          : textTheme.bodySmall?.copyWith(
              fontSize: context.titleSmallFontSize,
              color: themeColor.subTitleColor,
            ),
      trailingPadding: isRuqyah ? padding0 : paddingRight10,
      borderColor: themeColor.primaryColor10,
      margin: paddingH12,
      onTap: () => _handleCategoryTap(context, categoryItem),
    );
  }

  Widget _buildCategoryIcon(dynamic categoryItem, AppThemeColor themeColor) {
    if (categoryItem.icon != null) {
      return Container(
        padding: padding10,
        decoration: BoxDecoration(
          color: themeColor.shadeColor.withValues(alpha: 0.5),
          borderRadius: radius12,
        ),
        child: SvgPicture.asset(
          categoryItem.icon!,
          width: thirtyPx,
          height: thirtyPx,
        ),
      );
    }

    return Container(
      padding: padding10,
      decoration: BoxDecoration(
        color: themeColor.shadeColor,
        borderRadius: radius12,
      ),
      child: Icon(
        Icons.menu_book,
        color: themeColor.primaryColor,
        size: thirtyPx,
      ),
    );
  }

  void _handleCategoryTap(BuildContext context, dynamic category) {
    if (onCategoryTap != null) {
      onCategoryTap!(category);
    } else {
      showMessage(message: 'Tapped on ${category.name}');
    }
  }
}
