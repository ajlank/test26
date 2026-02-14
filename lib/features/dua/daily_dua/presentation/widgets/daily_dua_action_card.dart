import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/daily_dua/presentation/presenter/daily_dua_presenter.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/pages/dua_details_page.dart';
import 'package:one_ummah/shared/components/buttons/content_action_icon_button.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';

class DailyDuaActionCard extends StatelessWidget {
  const DailyDuaActionCard({super.key, required this.presenter});

  final DailyDuaPresenter presenter;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        twelvePx,
        eightPx,
        twelvePx,
        sixteenPx,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: twentyPx,
          vertical: eightPx,
        ),
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: BorderRadius.circular(fifteenPx),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ContentActionIconButton(
              svgPath: SvgPath.icShare2,
              onTap: () => presenter.shareDua(),
              backgroundColor: themeColor.primaryColor10,
              iconColor: themeColor.primaryColor,
            ),
            ContentActionIconButton(
              svgPath: SvgPath.icRefresh,
              onTap: () => presenter.loadRandomDua(),
              backgroundColor: themeColor.primaryColor10,
              iconColor: themeColor.primaryColor,
              emphasize: true,
            ),
            ContentActionIconButton(
              svgPath: SvgPath.icGoto,
              onTap: () => _navigateToDuaDetails(context),
              backgroundColor: themeColor.primaryColor10,
              iconColor: themeColor.primaryColor,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _navigateToDuaDetails(BuildContext context) async {
    final dua = presenter.currentUiState.currentDua;
    if (dua == null) return;

    final result = await presenter.getCategoryAndSubcategory();
    if (result == null) {
      if (context.mounted) {
        showMessage(message: 'Failed to load dua details');
      }
      return;
    }

    if (!context.mounted) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => DuaDetailsPage(
          category: result.category,
          subCategory: result.subcategory,
          initialDuaId: dua.id,
        ),
      ),
    );
  }
}
