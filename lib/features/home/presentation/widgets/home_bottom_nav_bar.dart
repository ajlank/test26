import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  final int selectedIndex;
  final Function(int) onItemSelected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.white,
          boxShadow: [
            BoxShadow(
              color: AppColor.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: eightPx),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(context, 0, SvgPath.icNavQuran, 'Quran'),
              _buildNavItem(context, 1, SvgPath.icNavDua, 'Dua'),
              _buildNavItem(context, 2, SvgPath.icNavHome, 'Home'),
              _buildNavItem(context, 3, SvgPath.icNavQibla, 'Qibla'),
              _buildNavItem(context, 4, SvgPath.icNavMore, 'More'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    int index,
    String iconPath,
    String label,
  ) {
    final isSelected = selectedIndex == index;
    final color = isSelected
        ? AppColor.primaryColorLight100
        : AppColor.textSecondaryColorLight;

    return GestureDetector(
      onTap: () => onItemSelected(index),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: eightPx, horizontal: twelvePx),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgImage(
              iconPath,
              width: twentyFourPx,
              height: twentyFourPx,
              color: color,
            ),
            gapH4,
            Text(
              label,
              style: TextStyle(
                fontSize: context.labelExtraSmallFontSize,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
