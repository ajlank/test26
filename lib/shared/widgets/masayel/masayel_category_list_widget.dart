import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/masayel/masayel_home/domain/entities/masayel_category_entity.dart';
import 'package:one_ummah/shared/components/list_tiles/content_list_tile/content_list_tile.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';

/// Widget for displaying Masayel categories in Subjectwise tab
class MasayelCategoryListWidget extends StatelessWidget {
  final List<MasayelCategoryEntity> categories;
  final Function(MasayelCategoryEntity)? onCategoryTap;

  const MasayelCategoryListWidget({
    super.key,
    required this.categories,
    this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) {
      return CustomScrollView(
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
      slivers: [
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final int actualIndex = index ~/ 2;

            if (index.isEven) {
              if (actualIndex >= categories.length) {
                return null;
              }
              final MasayelCategoryEntity categoryItem =
                  categories[actualIndex];
              return _buildCategoryItem(context, categoryItem);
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
    MasayelCategoryEntity categoryItem,
  ) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return ContentListTile(
      leading: _buildCategoryIcon(categoryItem, themeColor),
      title: categoryItem.name,
      titleStyle: textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: themeColor.textPrimaryColor,
      ),
      trailing: categoryItem.masayelCount.toLocalizedString(context),
      trailingLabel: context.l10n.masayel,
      trailingStyle: textTheme.bodyLarge?.copyWith(
        fontWeight: FontWeight.w600,
        color: themeColor.textPrimaryColor,
      ),
      trailingLabelStyle: textTheme.bodySmall?.copyWith(
        color: themeColor.subTitleColor,
      ),
      backgroundColor: themeColor.cardBgColor,
      margin: paddingH12,
      onTap: () => _handleCategoryTap(context, categoryItem),
    );
  }

  Widget _buildCategoryIcon(
    MasayelCategoryEntity categoryItem,
    AppThemeColor themeColor,
  ) {
    final String iconPath = categoryItem.icon ?? SvgPath.icFolderWithBg;

    return SvgPicture.asset(
      iconPath,
      width: thirtyTwoPx,
      height: thirtyTwoPx,
      fit: BoxFit.contain,
    );
  }

  void _handleCategoryTap(
    BuildContext context,
    MasayelCategoryEntity category,
  ) {
    if (onCategoryTap != null) {
      onCategoryTap!(category);
    } else {
      showMessage(message: 'Tapped on ${category.name}');
    }
  }
}
