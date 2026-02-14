import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/image_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/category_entity.dart';
import 'package:one_ummah/shared/components/list_tiles/content_list_tile/content_list_tile.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';

/// List of available colors for hexagonal category icons
/// Used to cycle through colors serially based on index
const List<Color> _kHexagonCategoryColors = [
  Color(0xff66BB6A),
  Color(0xffFFB74D),
  Color(0xff4DB6AC),
  Color(0xffF06292),
  Color(0xff4FC3F7),
  Color(0xff9CCC65),
  Color(0xffDCE775),
  Color(0xffFF8A65),
  Color(0xffE57373),
  Color(0xffBA68C8),
  Color(0xff7986CB),
  Color(0xffBCAAA4),
  Color(0xff90A4AE),
];

class HadithCategoryListWidget extends StatelessWidget {
  final List<CategoryEntity>? hadithCategories;
  final Function(dynamic)? onCategoryTap;

  const HadithCategoryListWidget({
    super.key,
    this.hadithCategories,
    this.onCategoryTap,
  }) : assert(hadithCategories != null, 'hadithCategories must be provided');

  @override
  Widget build(BuildContext context) {
    final List categories = hadithCategories ?? [];
    if (categories.isEmpty) {
      return Center(
        child: Text(
          context.l10n.noDataAvailable,
          style: context.textTheme.bodyLarge,
        ),
      );
    }

    return ListView.builder(
      key: const PageStorageKey('hadith_category_list'),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(0, fivePx, 0, oneHundredPx),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final categoryItem = categories[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: tenPx),
          child: _buildHadithCategoryItem(context, categoryItem, index),
        );
      },
    );
  }

  Widget _buildHadithCategoryItem(
    BuildContext context,
    dynamic categoryItem,
    int index,
  ) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return ContentListTile(
      padding: padding8,
      leading: _buildCategoryIcon(categoryItem, themeColor, textTheme, index),
      leadingGap: tenPx,
      title: categoryItem.name,
      titleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: sixteenPx,
        fontWeight: FontWeight.w600,
        color: themeColor.textPrimaryColor,
      ),

      subtitle:
          '${categoryItem.subcatCount.toString().toLocalizedNumber(context)} ${context.l10n.chapters}',
      subtitleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: twelvePx,
        color: themeColor.subTitleColor,
      ),
      trailing: (categoryItem.duaCount as int).toLocalizedString(context),
      trailingLabel: context.l10n.hadithCount,
      trailingStyle: textTheme.bodyLarge?.copyWith(
        fontWeight: FontWeight.w500,
        fontSize: sixteenPx,
        color: themeColor.textPrimaryColor,
      ),
      trailingLabelStyle: textTheme.bodySmall?.copyWith(
        fontSize: twelvePx,
        color: themeColor.subTitleColor,
      ),
      trailingPadding: paddingRight10,
      borderColor: themeColor.primaryColor10,
      margin: paddingH12,
      onTap: () => _handleCategoryTap(context, categoryItem),
    );
  }

  Widget _buildCategoryIcon(
    dynamic categoryItem,
    AppThemeColor themeColor,
    TextTheme textTheme,
    int index,
  ) {
    // Use iconText if categoryItem is CategoryEntity, otherwise fallback to name.
    // This ensures the hexagon text remains language-independent (e.g., abvr_code).
    final String iconText = categoryItem is CategoryEntity
        ? categoryItem.iconText
        : (categoryItem.name.isNotEmpty
              ? categoryItem.name[0].toUpperCase()
              : 'H');

    const double size = fortyFourPx; // Match hadith detail page hexagon size

    // Get color based on index, cycling through available colors
    final Color hexColor =
        _kHexagonCategoryColors[index % _kHexagonCategoryColors.length];

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Hexagon image with color filter
          ColorFiltered(
            colorFilter: ColorFilter.mode(hexColor, BlendMode.srcATop),
            child: Image.asset(ImagePath.icHex, width: size, height: size),
          ),
          // Letter text
          Padding(
            padding: const EdgeInsets.all(fourPx),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                iconText,
                maxLines: 1,
                style: textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: size * 0.45,
                ),
              ),
            ),
          ),
        ],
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
