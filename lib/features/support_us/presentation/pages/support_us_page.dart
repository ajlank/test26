import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/static/constants.dart';
import 'package:one_ummah/core/utility/navigation_helpers.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

import '../support_us_constants.dart';
import '../widgets/support_us_widgets.dart';

class SupportUsPage extends StatelessWidget {
  const SupportUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: SupportUsConstants.pageTitle),
      body: CustomScrollView(slivers: [_buildBody(context)]),
      bottomNavigationBar: SafeArea(child: _buildFooter(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        twelvePx,
        0,
        twelvePx,
        hundredPx + sixtyPx,
      ),
      sliver: SliverList(
        delegate: SliverChildListDelegate.fixed([
          SizedBox(height: sixteenPx),
          _HeroSection(context: context),
          SizedBox(height: twentyFourPx),
          _IntroText(context: context),
          SizedBox(height: twentyFourPx),
          _VisionMissionSection(context: context),
          SizedBox(height: twentyFourPx),
          _DonationBenefitText(context: context),
          SizedBox(height: twentyFourPx),
          _StatsSection(context: context),
          SizedBox(height: thirtyTwoPx),
          _CurrentProjectsSection(context: context),
          SizedBox(height: thirtyTwoPx),
          _WhyDonateSection(context: context),
          SizedBox(height: twentyFourPx),
          _QuoteSection(context: context),
          SizedBox(height: twentyFourPx),
          _ClosingText(context: context),
          SizedBox(height: thirtyTwoPx),
          _MakingPossibleSection(context: context),
        ]),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(sixteenPx),
      decoration: BoxDecoration(color: context.colors.backgroundColor),
      child: SubmitButton(
        svgPicture: SvgImage(
          SupportUsConstants.lovelyIcon,
          color: Colors.white,
        ),
        title: SupportUsConstants.pageTitle,
        buttonColor: context.colors.primaryColor,
        textColor: Colors.white,
        onTap: () => openUrl(url: donationUrl),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.context});

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(twentyFourPx),
      decoration: BoxDecoration(
        color: AppColor.supportUsLightGreenBackground,
        borderRadius: BorderRadius.circular(twentyFourPx),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 0,
            left: twelvePx,
            child: SvgPicture.asset(SupportUsConstants.heartIcon),
          ),
          Positioned(
            top: twentyPx,
            left: fortyPx,
            child: SvgPicture.asset(SupportUsConstants.starIcon),
          ),
          Positioned(
            top: fiftyPx,
            right: thirtyPx,
            child: SvgPicture.asset(SupportUsConstants.starIcon),
          ),
          Positioned(
            top: twoPx,
            right: tenPx,
            child: SvgPicture.asset(
              SupportUsConstants.heartIcon,
              height: twentyPx,
            ),
          ),
          Positioned(
            bottom: twoPx,
            left: thirtyPx,
            child: SvgPicture.asset(
              SupportUsConstants.heartIcon,
              height: twentyPx,
            ),
          ),
          Positioned(
            bottom: -eighteenPx,
            right: -eighteenPx,
            child: SvgPicture.asset(SupportUsConstants.leafRightIcon),
          ),
          Positioned(
            bottom: -eighteenPx,
            left: -eighteenPx,
            child: SvgPicture.asset(SupportUsConstants.leafLeftIcon),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                SupportUsConstants.heroTitle1,
                style: TextStyle(
                  fontSize: twentyPx,
                  color: AppColor.supportUsTextDark,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: fourPx),
              Text(
                SupportUsConstants.heroTitle2,
                style: TextStyle(
                  fontSize: twentyPx,
                  fontWeight: FontWeight.w900,
                  color: AppColor.supportUsPrimaryGreen,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IntroText extends StatelessWidget {
  const _IntroText({required this.context});

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: thirteenPx),
      child: Text(
        SupportUsConstants.introText,
        style: TextStyle(
          fontSize: sixteenPx,
          color: AppColor.supportUsTextColor,
          height: 1.6,
        ),
      ),
    );
  }
}

class _VisionMissionSection extends StatelessWidget {
  const _VisionMissionSection({required this.context});

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InfoCard(
          svgIcon: SupportUsConstants.targetIcon,
          title: SupportUsConstants.visionTitle,
          subtitle: SupportUsConstants.visionDescription,
        ),
        SizedBox(height: sixteenPx),
        InfoCard(
          svgIcon: SupportUsConstants.flagIcon,
          title: SupportUsConstants.missionTitle,
          subtitle: SupportUsConstants.missionDescription,
        ),
      ],
    );
  }
}

class _DonationBenefitText extends StatelessWidget {
  const _DonationBenefitText({required this.context});

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: thirteenPx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            SupportUsConstants.donationBenefitText1,
            style: TextStyle(
              fontSize: sixteenPx,
              color: AppColor.supportUsTextColor,
              height: 1.6,
            ),
          ),
          SizedBox(height: sixteenPx),
          Text(
            SupportUsConstants.donationBenefitText2,
            style: TextStyle(
              fontSize: sixteenPx,
              color: AppColor.supportUsTextColor,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsSection extends StatelessWidget {
  const _StatsSection({required this.context});

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StatCardLarge(
          svgIcon: SupportUsConstants.timerIcon,
          value: SupportUsConstants.hoursOfEngagementValue,
          label: SupportUsConstants.hoursOfEngagementLabel,
        ),
        SizedBox(height: twelvePx),
        Row(
          children: [
            Expanded(
              child: StatCardSmall(
                svgIcon: SupportUsConstants.peopleIcon,
                value: SupportUsConstants.activeUsersValue,
                label: SupportUsConstants.activeUsersLabel,
              ),
            ),
            SizedBox(width: twelvePx),
            Expanded(
              child: StatCardSmall(
                svgIcon: SupportUsConstants.clockIcon,
                value: SupportUsConstants.appUsedValue,
                label: SupportUsConstants.appUsedLabel,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CurrentProjectsSection extends StatelessWidget {
  const _CurrentProjectsSection({required this.context});

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: thirteenPx),
          child: SectionHeader(
            svgIcon: SupportUsConstants.eidMubarakIcon,
            title: SupportUsConstants.currentProjectsSectionTitle,
          ),
        ),
        SizedBox(height: sixteenPx),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: thirteenPx),
          child: Text(
            SupportUsConstants.currentProjectsDescription,
            style: TextStyle(
              fontSize: sixteenPx,
              color: AppColor.supportUsTextColor,
              height: 1.6,
            ),
          ),
        ),
        SizedBox(height: sixteenPx),
        ProjectCard(
          iconImage: SupportUsConstants.alHadithLogo,
          title: SupportUsConstants.alHadithTitle,
          subtitle: SupportUsConstants.alHadithSubtitle,
          onTap: () => openUrl(url: SupportUsConstants.alHadithPlayStoreUrl),
        ),
        SizedBox(height: twelvePx),
        ProjectCard(
          iconImage: SupportUsConstants.quranMajeedLogo,
          title: SupportUsConstants.quranMajeedTitle,
          subtitle: SupportUsConstants.quranMajeedSubtitle,
          onTap: () => openUrl(url: SupportUsConstants.quranMajeedPlayStoreUrl),
        ),
        SizedBox(height: twelvePx),
        ProjectCard(
          iconImage: SupportUsConstants.duaRuqyahLogo,
          title: SupportUsConstants.duaRuqyahTitle,
          subtitle: SupportUsConstants.duaRuqyahSubtitle,
          onTap: () => openUrl(url: SupportUsConstants.duaRuqyahPlayStoreUrl),
        ),
      ],
    );
  }
}

class _WhyDonateSection extends StatelessWidget {
  const _WhyDonateSection({required this.context});

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: thirteenPx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            svgIcon: SupportUsConstants.qnaIcon,
            title: SupportUsConstants.whyDonateSectionTitle,
          ),
          SizedBox(height: sixteenPx),
          Text(
            SupportUsConstants.whyDonateDescription,
            style: TextStyle(
              fontSize: sixteenPx,
              color: AppColor.supportUsTextColor,
              height: 1.6,
            ),
          ),
          SizedBox(height: sixteenPx),
          Text(
            SupportUsConstants.yourDonationWill,
            style: TextStyle(
              fontSize: sixteenPx,
              color: AppColor.supportUsTextColor,
              height: 1.6,
            ),
          ),
          SizedBox(height: twelvePx),
          BulletListItem(text: SupportUsConstants.bullet1Text),
          SizedBox(height: twelvePx),
          BulletListItem(text: SupportUsConstants.bullet2Text),
          SizedBox(height: twelvePx),
          BulletListItem(text: SupportUsConstants.bullet3Text),
        ],
      ),
    );
  }
}

class _QuoteSection extends StatelessWidget {
  const _QuoteSection({required this.context});

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: EdgeInsets.only(top: twentyFourPx),
          child: Container(
            padding: EdgeInsets.fromLTRB(
              twentyFourPx,
              fortyPx,
              twentyPx,
              twentyFourPx,
            ),
            decoration: BoxDecoration(
              color: AppColor.supportUsLightGreenBackground,
              borderRadius: BorderRadius.all(Radius.circular(sixteenPx)),
              border: const Border(
                left: BorderSide(
                  color: AppColor.supportUsButtonGreen,
                  width: 4,
                ),
              ),
            ),
            child: Text(
              SupportUsConstants.hadithQuote,
              style: TextStyle(
                fontSize: sixteenPx,
                color: AppColor.supportUsTextLight,
                fontStyle: FontStyle.italic,
                height: 1.6,
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: twentySixPx,
          child: Container(
            padding: EdgeInsets.all(eightPx),
            decoration: BoxDecoration(
              color: AppColor.supportUsLightGreenBackground,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color.fromARGB(40, 51, 51, 51),
                  spreadRadius: 3,
                  blurRadius: 5,
                  offset: Offset(0, fourPx),
                ),
              ],
            ),
            child: SvgPicture.asset(
              SupportUsConstants.quoteUpIcon,
              width: fortyPx,
              height: fortyPx,
            ),
          ),
        ),
      ],
    );
  }
}

class _ClosingText extends StatelessWidget {
  const _ClosingText({required this.context});

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: thirteenPx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            SupportUsConstants.closingText1,
            style: TextStyle(
              fontSize: sixteenPx,
              color: AppColor.supportUsTextColor,
              height: 1.6,
            ),
          ),
          SizedBox(height: sixteenPx),
          Text(
            SupportUsConstants.closingText2,
            style: TextStyle(
              fontSize: sixteenPx,
              color: AppColor.supportUsTextColor,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _MakingPossibleSection extends StatelessWidget {
  const _MakingPossibleSection({required this.context});

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: thirteenPx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            svgIcon: SupportUsConstants.lightBulbIcon,
            title: SupportUsConstants.makingPossibleSectionTitle,
          ),
          SizedBox(height: sixteenPx),
          Text(
            SupportUsConstants.makingPossibleIntro,
            style: TextStyle(
              fontSize: sixteenPx,
              color: AppColor.supportUsTextColor,
              height: 1.6,
            ),
          ),
          SizedBox(height: twelvePx),
          BulletListItem(text: SupportUsConstants.makingPossibleBullet1),
          SizedBox(height: twelvePx),
          BulletListItem(text: SupportUsConstants.makingPossibleBullet2),
          SizedBox(height: twelvePx),
          BulletListItem(text: SupportUsConstants.makingPossibleBullet3),
          SizedBox(height: twentyFourPx),
          Text(
            SupportUsConstants.makingPossibleClosing,
            style: TextStyle(
              fontSize: sixteenPx,
              color: AppColor.supportUsTextColor,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
