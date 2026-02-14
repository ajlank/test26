import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/demo/demo_home/presentation/pages/demo_home_page.dart';
import 'package:one_ummah/features/notification_debug/presentation/pages/notification_debug_page.dart';
import 'package:one_ummah/features/drawer_items/about_this_app/presentation/pages/about_this_app_page.dart';
import 'package:one_ummah/features/drawer_items/about_us/presentation/pages/about_us_page.dart';
import 'package:one_ummah/features/drawer_items/contact_us/presentation/pages/contact_us_page.dart';
import 'package:one_ummah/features/drawer_items/copyright_warning/presentation/pages/copyright_warning_page.dart';
import 'package:one_ummah/features/drawer_items/privacy_policy/presentation/pages/privacy_policy_page.dart';
import 'package:one_ummah/features/drawer_items/thanks_and_credit/presentation/pages/thanks_and_credit_page.dart';
import 'package:one_ummah/features/home/presentation/widgets/drawer/drawer_title_widget.dart';
import 'package:one_ummah/features/home/presentation/widgets/drawer/drawer_menu_tile.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

class DrawerOthersSection extends StatelessWidget {
  const DrawerOthersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Column(
      children: [
        DrawerTitleWidget(title: l10n.others),
        DrawerMenuTile(
          title: l10n.privacyPolicy,
          svgPath: SvgPath.icPrivacyPolicy,
          onTap: () => _navigateTo(context, const PrivacyPolicyPage()),
        ),
        DrawerMenuTile(
          title: l10n.copyrightWarning,
          svgPath: SvgPath.icBug,
          onTap: () => _navigateTo(context, const CopyrightWarningPage()),
        ),
        DrawerMenuTile(
          title: l10n.aboutUs,
          svgPath: SvgPath.icInfoCircle,
          onTap: () => _navigateTo(context, const AboutUsPage()),
        ),
        DrawerMenuTile(
          title: l10n.aboutThisApp,
          svgPath: SvgPath.icAboutApp,
          onTap: () => _navigateTo(context, const AboutThisAppPage()),
        ),
        DrawerMenuTile(
          title: l10n.thanksAndCredit,
          svgPath: SvgPath.icThanksAndCredit,
          onTap: () => _navigateTo(context, const ThanksAndCreditPage()),
        ),
        DrawerMenuTile(
          title: l10n.contactUs,
          svgPath: SvgPath.icMessages,
          onTap: () => _navigateTo(context, const ContactUsPage()),
        ),
        DrawerMenuTile(
          title: l10n.giveRating,
          svgPath: SvgPath.icRating,
          onTap: () => Navigator.pop(context),
        ),
        DrawerMenuTile(
          title: l10n.shareApp,
          svgPath: SvgPath.icShare,
          onTap: () => Navigator.pop(context),
        ),
        DrawerMenuTile(
          title: l10n.visitWebsite,
          svgPath: SvgPath.icLink,
          onTap: () => Navigator.pop(context),
        ),
        DrawerMenuTile(
          title: l10n.goToDemoPage,
          svgPath: SvgPath.icHome2,
          onTap: () => _navigateTo(context, const DemoHomePage()),
        ),
        if (kDebugMode)
          DrawerMenuTile(
            title: 'Notification Debug',
            svgPath: SvgPath.icBell,
            onTap: () => _navigateTo(context, const NotificationDebugPage()),
          ),
      ],
    );
  }

  void _navigateTo(BuildContext context, Widget page) {
    final NavigatorState navigator = Navigator.of(context);
    navigator.pop();
    navigator.push(MaterialPageRoute(builder: (_) => page));
  }
}
