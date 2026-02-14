import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';

class TestDrawer extends StatelessWidget {
  const TestDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final AppLocalizations l10n = context.l10n;

    return Drawer(
      backgroundColor: context.colors.backgroundColor,
      width: size.width,
      elevation: 0,
      child: SafeArea(
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(twentyPx),
          ),
          child: Stack(
            children: [
              // Side shape decoration
              Positioned(
                bottom: 0,
                right: 0,
                child: RepaintBoundary(
                  child: SvgPicture.asset(
                    SvgPath.drawerSideShape,
                    height: size.width * 1.12,
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      context.colors.primaryColor10,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              // Main content
              Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _TestDrawerHeader(),
                          gapH40,
                          _TestDrawerSectionTitle(title: l10n.mainMenu),
                          _TestDrawerItem(
                            title: l10n.settings,
                            svgPath: SvgPath.icSettingsFill,
                          ),
                          _TestDrawerItem(
                            title: l10n.supportUs,
                            svgPath: SvgPath.icLovely,
                          ),
                          gapH15,
                          _TestDrawerSectionTitle(title: l10n.others),
                          _TestDrawerItem(
                            title: l10n.privacyPolicy,
                            svgPath: SvgPath.icPrivacyPolicy,
                          ),
                          _TestDrawerItem(
                            title: l10n.copyrightWarning,
                            svgPath: SvgPath.icBug,
                          ),
                          _TestDrawerItem(
                            title: l10n.aboutUs,
                            svgPath: SvgPath.icInfoCircle,
                          ),
                          _TestDrawerItem(
                            title: l10n.aboutThisApp,
                            svgPath: SvgPath.icAboutApp,
                          ),
                          _TestDrawerItem(
                            title: l10n.thanksAndCredit,
                            svgPath: SvgPath.icThanksAndCredit,
                          ),
                          _TestDrawerItem(
                            title: l10n.contactUs,
                            svgPath: SvgPath.icMessages,
                          ),
                          _TestDrawerItem(
                            title: l10n.giveRating,
                            svgPath: SvgPath.icRating,
                          ),
                          gapH50,
                        ],
                      ),
                    ),
                  ),
                  const _TestDrawerBottomBar(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TestDrawerHeader extends StatelessWidget {
  const _TestDrawerHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.only(
        top: thirtyPx,
        left: fifteenPx,
        right: fifteenPx,
      ),
      child: Row(
        children: [
          // App Logo
          ClipRRect(
            borderRadius: BorderRadius.circular(tenPx),
            child: Container(
              color: context.colors.primaryColor,
              padding: const EdgeInsets.all(eightPx),
              child: Image.asset(
                'assets/images/app_logo.png',
                width: fortyPx,
                height: fortyPx,
              ),
            ),
          ),
          gapW15,
          // App Name and Version
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.oneUmmah,
                style: theme.textTheme.headlineMedium!.copyWith(
                  fontSize: context.headlineMediumFontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
              gapH5,
              Text(
                l10n.version("1.0.0").toLocalizedNumber(context),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
          const Spacer(),
          // Close button
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Container(
              padding: padding4,
              decoration: BoxDecoration(
                color: context.colors.primaryColor10,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.close,
                size: twentyPx,
                color: theme.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TestDrawerSectionTitle extends StatelessWidget {
  final String title;
  const _TestDrawerSectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: twentyPx),
          child: Text(
            title,
            style: context.textTheme.titleMedium!.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: twentyPx),
          child: Divider(),
        ),
      ],
    );
  }
}

class _TestDrawerItem extends StatelessWidget {
  final String title;
  final String svgPath;

  const _TestDrawerItem({required this.title, required this.svgPath});

  @override
  Widget build(BuildContext context) {
    return ActionListTile.svg(
      title: title,
      iconPath: svgPath,
      onTap: () {},
      theme: ActionListTileTheme(
        iconColor: context.colors.primaryColor,
        textStyle: context.textTheme.bodyLarge!.copyWith(
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: twentyPx,
          vertical: eightPx,
        ),
      ),
    );
  }
}

class _TestDrawerBottomBar extends StatelessWidget {
  const _TestDrawerBottomBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: seventyPx,
      decoration: BoxDecoration(
        color: context.colors.primaryColor10,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(twentyPx),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _SocialIconButton(iconPath: SvgPath.contactFacebook),
          _SocialIconButton(iconPath: SvgPath.contactUserGroup),
          _SocialIconButton(iconPath: SvgPath.contactTwitter),
          _SocialIconButton(iconPath: SvgPath.contactYoutube),
          _SocialIconButton(iconPath: SvgPath.contactLinkedIn),
        ],
      ),
    );
  }
}

class _SocialIconButton extends StatelessWidget {
  final String iconPath;
  const _SocialIconButton({required this.iconPath});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.all(eightPx),
        child: SvgPicture.asset(
          iconPath,
          width: twentyFourPx,
          height: twentyFourPx,
          colorFilter: ColorFilter.mode(
            context.colors.primaryColor,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
