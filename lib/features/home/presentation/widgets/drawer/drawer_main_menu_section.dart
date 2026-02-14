import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/home/presentation/widgets/drawer/drawer_title_widget.dart';
import 'package:one_ummah/features/home/presentation/widgets/drawer/drawer_menu_tile.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/pages/settings_page.dart';
import 'package:one_ummah/features/support_us/presentation/pages/support_us_page.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

class DrawerMainMenuSection extends StatelessWidget {
  const DrawerMainMenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Column(
      children: [
        DrawerTitleWidget(title: l10n.mainMenu),
        DrawerMenuTile(
          title: l10n.settings,
          svgPath: SvgPath.icSettingsFill,
          onTap: () => context.navigatorPush(const SettingsPage()),
        ),
        DrawerMenuTile(
          title: l10n.supportUs,
          svgPath: SvgPath.icLovely,
          onTap: () => context.navigatorPush(const SupportUsPage()),
        ),
      ],
    );
  }
}
