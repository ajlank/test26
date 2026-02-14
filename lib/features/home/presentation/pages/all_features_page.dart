import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/home/navigation/feature_navigation_service.dart';
import 'package:one_ummah/features/support_us/presentation/pages/support_us_page.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class AllFeaturesPage extends StatelessWidget {
  const AllFeaturesPage({super.key});

  static const FeatureNavigationService _navigationService = FeatureNavigationServiceImpl();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: EdgeInsets.only(left: sixteenPx),
            child: Icon(Icons.arrow_back_ios, color: AppColor.textPrimaryColorLight, size: twentyFourPx),
          ),
        ),
        title: Text(
          'Features',
          style: TextStyle(
            fontSize: context.titleLargeFontSize,
            fontWeight: FontWeight.w700,
            color: AppColor.textPrimaryColorLight,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(sixteenPx),
        child: Container(
          decoration: BoxDecoration(color: AppColor.white, borderRadius: BorderRadius.circular(sixteenPx)),
          child: GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.all(sixteenPx),
            mainAxisSpacing: sixteenPx,
            crossAxisSpacing: sixteenPx,
            childAspectRatio: 0.85,
            children: [
              _buildFeatureItem(
                context,
                SvgPath.icFeatureQuran,
                l10n.quran,
                onTap: () => _navigationService.navigateToQuran(context),
              ),
              _buildFeatureItem(
                context,
                SvgPath.icFeatureHadith,
                l10n.hadith,
                onTap: () => _navigationService.navigateToHadith(context),
              ),
              _buildFeatureItem(
                context,
                SvgPath.icFeatureDua,
                l10n.dua,
                onTap: () => _navigationService.navigateToDua(context),
              ),
              _buildFeatureItem(
                context,
                SvgPath.icFeatureLast,
                l10n.qibla,
                onTap: () => _navigationService.navigateToQiblah(context),
              ),
              _buildFeatureItem(
                context,
                SvgPath.icFeatureTasbih,
                l10n.tasbih,
                onTap: () => _navigationService.navigateToTasbih(context),
              ),
              _buildFeatureItem(
                context,
                SvgPath.icFeatureSalah,
                l10n.salah,
                onTap: () => _navigationService.navigateToSalahTime(context),
              ),
              _buildFeatureItem(
                context,
                SvgPath.icFeature99Names,
                l10n.namesOfAllah,
                onTap: () => _navigationService.navigateToNamesOfAllah(context),
              ),
              _buildFeatureItem(context, SvgPath.icFeatureHajj, l10n.hajj),
              _buildFeatureItem(
                context,
                SvgPath.icFeatureCalendar,
                l10n.calendar,
                onTap: () => _navigationService.navigateToCalendar(context),
              ),
              _buildFeatureItem(context, SvgPath.icFeatureMosque, l10n.mosque),
              _buildFeatureItem(
                context,
                SvgPath.icNoFood,
                l10n.ramadan,
                onTap: () => _navigationService.navigateToRamadan(context),
              ),
              _buildFeatureItem(
                context,
                SvgPath.icFeatureAamal,
                'Aamal',
                onTap: () => _navigationService.navigateToAamal(context),
              ),
              _buildFeatureItem(
                context,
                SvgPath.icStar,
                'Inspiration',
                onTap: () => _navigationService.navigateToInspiration(context),
              ),
              _buildFeatureItem(
                context,
                SvgPath.icFeatureJournal,
                'Journal',
                onTap: () => _navigationService.navigateToJournal(context),
              ),
              _buildFeatureItem(
                context,
                SvgPath.icZakat,
                l10n.zakat,
                onTap: () => _navigationService.navigateToZakat(context),
              ),
              _buildFeatureItem(
                context,
                SvgPath.icSalahTracker,
                'Salah Time',
                onTap: () => _navigationService.navigateToSalahTime(context),
              ),
              _buildFeatureItem(
                context,
                SvgPath.icFeatureJourney,
                'Journey',
                onTap: () => _navigationService.navigateToJourney(context),
              ),
              _buildFeatureItem(
                context,
                SvgPath.icFeatureTasks,
                'Tasks',
                onTap: () => _navigationService.navigateToTiktikTask(context),
              ),
              _buildFeatureItem(
                context,
                SvgPath.icTwoHeart,
                l10n.supportUs,
                onTap: () => context.navigatorPush(const SupportUsPage()),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(BuildContext context, String iconPath, String label, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgImage(iconPath, width: fortyEightPx, height: fortyEightPx),
          gapH8,
          Text(
            label,
            style: TextStyle(
              fontSize: context.labelSmallFontSize,
              fontWeight: FontWeight.w500,
              color: AppColor.textPrimaryColorLight,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
