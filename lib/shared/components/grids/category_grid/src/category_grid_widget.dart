import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class CategoryGrid extends StatelessWidget {
  final int itemCount;

  final List<String> titles;

  final List<String> svgIconPaths;

  final List<Color>? itemColors;

  final Color defaultItemColor;

  final Function(int)? onItemTap;

  final int crossAxisCount;

  final double crossAxisSpacing;

  final double mainAxisSpacing;

  final double childAspectRatio;

  final EdgeInsets? gridPadding;

  final bool shrinkWrap;

  final ScrollPhysics? physics;

  final double borderRadius;

  final double containerSize;

  final TextStyle? titleStyle;

  final double borderWidth;

  final bool showBorder;

  final bool showBackground;

  final double backgroundOpacity;

  final Color? customBackgroundColor;

  final List<BoxShadow>? boxShadow;

  const CategoryGrid({
    super.key,
    required this.itemCount,
    required this.titles,
    required this.svgIconPaths,
    this.itemColors,
    this.defaultItemColor = Colors.blue,
    this.onItemTap,
    this.crossAxisCount = 4,
    this.crossAxisSpacing = 12,
    this.mainAxisSpacing = 16,
    this.childAspectRatio = 0.8,
    this.gridPadding,
    this.shrinkWrap = true,
    this.physics = const NeverScrollableScrollPhysics(),
    this.borderRadius = 10.0,
    this.containerSize = 55.0,
    this.titleStyle,
    this.borderWidth = 1.5,
    this.showBorder = true,
    this.showBackground = true,
    this.backgroundOpacity = 0.15,
    this.customBackgroundColor,
    this.boxShadow,
  }) : assert(
         titles.length >= itemCount,
         'titles list must have at least itemCount elements',
       ),
       assert(
         svgIconPaths.length >= itemCount,
         'svgIconPaths list must have at least itemCount elements',
       ),
       assert(
         itemColors == null || itemColors.length >= itemCount,
         'itemColors list must have at least itemCount elements or be null',
       ),
       assert(itemCount > 0, 'itemCount must be greater than 0'),
       assert(crossAxisCount > 0, 'crossAxisCount must be greater than 0'),
       assert(
         backgroundOpacity >= 0.0 && backgroundOpacity <= 1.0,
         'backgroundOpacity must be between 0.0 and 1.0',
       );

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: itemCount,
      shrinkWrap: shrinkWrap,
      physics: physics,
      padding: gridPadding ?? EdgeInsets.zero,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: crossAxisSpacing,
        mainAxisSpacing: mainAxisSpacing,
        childAspectRatio: childAspectRatio,
      ),
      itemBuilder: (context, index) => CategoryGridItem(
        index: index,
        svgIconPath: svgIconPaths[index],
        itemColor: itemColors?[index] ?? defaultItemColor,
        title: titles[index],
        onTap: () => onItemTap?.call(index),
        borderRadius: borderRadius,
        containerSize: containerSize,
        titleStyle: titleStyle,
        borderWidth: borderWidth,
        showBorder: showBorder,
        showBackground: showBackground,
        backgroundOpacity: backgroundOpacity,
        customBackgroundColor: customBackgroundColor,
        boxShadow: boxShadow,
      ),
    );
  }
}

class CategoryGridItem extends StatelessWidget {
  final int index;
  final String svgIconPath;
  final Color itemColor;
  final VoidCallback? onTap;
  final String title;
  final double borderRadius;
  final double containerSize;
  final TextStyle? titleStyle;
  final EdgeInsets containerPadding;
  final double spacing;
  final double borderWidth;
  final bool showBorder;
  final bool showBackground;
  final double backgroundOpacity;
  final Color? customBackgroundColor;
  final List<BoxShadow>? boxShadow;

  const CategoryGridItem({
    super.key,
    required this.index,
    required this.title,
    required this.svgIconPath,
    this.itemColor = Colors.blue,
    this.onTap,
    this.borderRadius = 10.0,
    this.containerSize = 55.0,
    this.titleStyle,
    this.containerPadding = const EdgeInsets.all(2),
    this.spacing = 8.0,
    this.borderWidth = 1.5,
    this.showBorder = true,
    this.showBackground = true,
    this.backgroundOpacity = 0.15,
    this.customBackgroundColor,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: containerSize,
            width: containerSize,
            alignment: Alignment.center,
            padding: containerPadding,
            decoration: BoxDecoration(
              color: showBackground
                  ? (customBackgroundColor ??
                        itemColor.withValues(alpha: backgroundOpacity))
                  : Colors.transparent,
              border: showBorder
                  ? Border.all(
                      color: itemColor.withAlphaInt(57),
                      width: borderWidth,
                    )
                  : null,
              borderRadius: BorderRadius.circular(borderRadius),
              boxShadow: boxShadow,
            ),
            child: _buildIcon(),
          ),
          SizedBox(height: spacing),
          Text(
            title,
            textAlign: TextAlign.center,
            style:
                titleStyle ??
                const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon() {
    try {
      return SvgPicture.asset(
        svgIconPath,
        width: containerSize * 0.45,
        colorFilter: ColorFilter.mode(itemColor, BlendMode.srcIn),
      );
    } catch (_) {
      return Icon(Icons.category, color: itemColor, size: containerSize * 0.6);
    }
  }
}
