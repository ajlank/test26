import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/masayel/masayel_home/domain/entities/masayel_entity.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';

/// Widget for displaying All Masayel list
class MasayelListWidget extends StatelessWidget {
  final List<MasayelEntity> masayelList;
  final Function(MasayelEntity)? onMasayelTap;

  const MasayelListWidget({
    super.key,
    required this.masayelList,
    this.onMasayelTap,
  });

  @override
  Widget build(BuildContext context) {
    if (masayelList.isEmpty) {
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
        SliverPadding(
          padding: paddingH12,
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final int actualIndex = index ~/ 2;

              if (index.isEven) {
                if (actualIndex >= masayelList.length) {
                  return null;
                }
                final MasayelEntity masayelItem = masayelList[actualIndex];
                return _buildMasayelTile(context, masayelItem);
              } else {
                if (actualIndex >= masayelList.length - 1) {
                  return null;
                }
                return gapH10;
              }
            }, childCount: masayelList.length * 2 - 1),
          ),
        ),
        const SliverToBoxAdapter(child: gapH100),
      ],
    );
  }

  Widget _buildMasayelTile(BuildContext context, MasayelEntity masayelItem) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return ActionListTile.svg(
      title: masayelItem.title,
      iconPath: SvgPath.icQuestionMark,
      applyIconColor: false,
      onTap: () => _handleMasayelTap(context, masayelItem),
      theme: ActionListTileTheme(
        backgroundColor: themeColor.cardBgColor,
        textStyle:
            textTheme.bodyMedium?.copyWith(
              color: themeColor.textPrimaryColor,
              fontWeight: FontWeight.w500,
            ) ??
            const TextStyle(fontSize: fourteenPx, fontWeight: FontWeight.w500),
        iconColor: themeColor.primaryColor,
        borderRadius: radius12,
        iconSize: thirtyTwoPx,
        crossAxisAlignment: CrossAxisAlignment.center,
        maxLines: 4,
        padding: const EdgeInsets.symmetric(
          horizontal: twentyPx,
          vertical: fourteenPx,
        ),
      ),
    );
  }

  void _handleMasayelTap(BuildContext context, MasayelEntity masayel) {
    if (onMasayelTap != null) {
      onMasayelTap!(masayel);
    } else {
      // Default behavior - show toast (debug only)
      showMessage(message: 'Tapped on Masayel ${masayel.id}');
    }
  }
}
