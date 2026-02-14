import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/daily_hadith/presentation/presenter/daily_hadith_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/pages/hadith_details_page.dart';
import 'package:one_ummah/shared/components/buttons/content_action_icon_button.dart';
import 'package:share_plus/share_plus.dart';

class DailyHadithActionCard extends StatelessWidget {
  const DailyHadithActionCard({super.key, required this.presenter});

  final DailyHadithPresenter presenter;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Padding(
      padding: const EdgeInsets.fromLTRB(twelvePx, eightPx, twelvePx, twelvePx),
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
              onTap: () => _onShareTap(context),
              backgroundColor: themeColor.primaryColor10,
              iconColor: themeColor.primaryColor,
            ),
            ContentActionIconButton(
              svgPath: SvgPath.icRefresh,
              onTap: presenter.refreshHadith,
              backgroundColor: themeColor.primaryColor10,
              iconColor: themeColor.primaryColor,
              emphasize: true,
            ),
            ContentActionIconButton(
              svgPath: SvgPath.icGoto,
              onTap: () => _onGoToTap(context),
              backgroundColor: themeColor.primaryColor10,
              iconColor: themeColor.primaryColor,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onShareTap(BuildContext context) async {
    final shareText = await presenter.copyHadithToClipboard();
    if (shareText.isNotEmpty) {
      await SharePlus.instance.share(ShareParams(text: shareText));
    }
  }

  Future<void> _onGoToTap(BuildContext context) async {
    final navigationData = await presenter.getNavigationData();
    if (navigationData == null) return;

    if (context.mounted) {
      // context.navigatorPush(
      //   // HadithDetailsPage(
      //   //   category: navigationData.category,
      //   //   subCategory: navigationData.subCategory,
      //   //   initialHadithId: navigationData.hadithId,
      //   //   dataSubCategoryId: navigationData.subCategory.id,
      //   // ),
      // );
    }
  }
}
