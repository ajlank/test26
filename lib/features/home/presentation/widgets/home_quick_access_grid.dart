import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/home/navigation/feature_navigation_service.dart';
import 'package:one_ummah/features/support_us/presentation/pages/support_us_page.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class HomeQuickAccessGrid extends StatelessWidget {
  const HomeQuickAccessGrid({super.key});

  static const FeatureNavigationService _navigationService =
      FeatureNavigationServiceImpl();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final items = [
      _QuickAccessItem(
        icon: SvgPath.icFeatureQuran,
        title: l10n.quran,
        subtitle: l10n.readAndListen,
        onTap: () => _navigationService.navigateToQuran(context),
      ),
      _QuickAccessItem(
        icon: SvgPath.icFeatureHadith,
        title: l10n.hadith,
        subtitle: l10n.propheticSayings,
        onTap: () => _navigationService.navigateToHadith(context),
      ),
      _QuickAccessItem(
        icon: SvgPath.icFeatureDua,
        title: l10n.dua,
        subtitle: l10n.supplications,
        onTap: () => _navigationService.navigateToDua(context),
      ),
      _QuickAccessItem(
        icon: SvgPath.icFeatureSalah,
        title: l10n.salah,
        subtitle: l10n.prayerTimesLabel,
        onTap: () => _navigationService.navigateToSalahTime(context),
      ),
      _QuickAccessItem(
        icon: SvgPath.icFeatureCalendar,
        title: l10n.calendar,
        subtitle: l10n.islamicDates,
        onTap: () => _navigationService.navigateToCalendar(context),
      ),
      _QuickAccessItem(
        icon: SvgPath.icTwoHeart,
        title: l10n.supportUs,
        subtitle: l10n.donate,
        onTap: () => _navigateToSupportUs(context),
      ),
    ];

    return Padding(
      padding: paddingH12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with icon and title
          Row(
            children: [
              SvgImage(SvgPath.icFeatures, width: twentyPx, height: twentyPx),
              gapW8,
              Text(
                l10n.features,
                style: TextStyle(
                  fontSize: context.titleLargeFontSize,
                  fontWeight: FontWeight.w700,
                  color: AppColor.textPrimaryColorLight,
                ),
              ),
            ],
          ),
          gapH14,
          // Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: twelvePx,
              crossAxisSpacing: twelvePx,
              childAspectRatio: 2.2,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return _QuickAccessCard(item: item);
            },
          ),
        ],
      ),
    );
  }

  void _navigateToSupportUs(BuildContext context) {
    context.navigatorPush(const SupportUsPage());
  }
}

class _QuickAccessItem {
  final String icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _QuickAccessItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });
}

class _QuickAccessCard extends StatelessWidget {
  final _QuickAccessItem item;

  const _QuickAccessCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: tenPx),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(twelvePx),
        ),
        child: Row(
          children: [
            // Icon
            SvgImage(item.icon, width: fortyEightPx, height: fortyEightPx),
            gapW12,
            // Title and subtitle
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: context.bodyMediumFontSize,
                      fontWeight: FontWeight.w600,
                    ),

                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  gapH2,
                  Text(
                    item.subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: context.labelALittleSmallFontSize,
                      fontWeight: FontWeight.w400,
                      color: context.colors.subTitleColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
