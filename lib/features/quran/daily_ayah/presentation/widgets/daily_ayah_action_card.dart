import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/daily_ayah/presentation/presenter/daily_ayah_presenter.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/pages/quran_details_page.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';
import 'daily_ayah_action_icon_button.dart';

class DailyAyahActionCard extends StatelessWidget {
  const DailyAyahActionCard({super.key, required this.presenter});

  final DailyAyahPresenter presenter;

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
            DailyAyahActionIconButton(
              svgPath: SvgPath.icShare2,
              onTap: () => _onShareTap(context),
              backgroundColor: themeColor.primaryColor10,
              iconColor: themeColor.primaryColor,
            ),
            DailyAyahActionIconButton(
              svgPath: SvgPath.icRefresh,
              onTap: presenter.refreshAyah,
              backgroundColor: themeColor.primaryColor10,
              iconColor: themeColor.primaryColor,
              emphasize: true,
            ),
            DailyAyahActionIconButton(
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
    await presenter.shareAyah();
  }

  Future<void> _onGoToTap(BuildContext context) async {
    final navigationData = presenter.getNavigationData();
    if (navigationData == null) return;

    final int surahNumber = navigationData.$1;
    final int ayahNumber = navigationData.$2;

    // Get the surah entity for navigation
    final SurahRepository surahRepository = locate<SurahRepository>();
    final SurahEntity? surah = await surahRepository.getSurahBySerial(
      surahNumber,
    );

    if (surah != null && context.mounted) {
      context.navigatorPush(
        QuranDetailsPage(surah: surah, initialAyahNumber: ayahNumber),
      );
    }
  }
}
