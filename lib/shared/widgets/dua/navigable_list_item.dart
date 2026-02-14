import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Individual dua list item widget
/// Displays under expanded subcategory
class NavigableListItem extends StatelessWidget {
  const NavigableListItem({
    super.key,
    required this.dua,
    required this.onTap,
    this.showConnector = true,
  });

  final DuaEntity dua;
  final VoidCallback onTap;
  final bool showConnector;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
        child: Row(
          children: [
            // Connector line
            if (showConnector)
              Container(
                width: 2,
                height: 24,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      themeColor.primaryColor.withValues(alpha: 0.2),
                      themeColor.primaryColor.withValues(alpha: 0.05),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),

            // Dua icon
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: themeColor.primaryColor10,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: SvgPicture.asset(
                  SvgPath.iconBook,
                  width: 18,
                  height: 18,
                  colorFilter: ColorFilter.mode(
                    themeColor.primaryColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),

            gapW12,

            // Dua name
            Expanded(
              child: Text(
                dua.name,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: themeColor.textPrimaryColor,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Chevron icon
            Icon(
              Icons.chevron_right_rounded,
              color: themeColor.iconShadeColor,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
