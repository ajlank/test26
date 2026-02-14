import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/home/presentation/widgets/drawer/drawer_bottom_bar.dart';
import 'package:one_ummah/features/home/presentation/widgets/drawer/drawer_main_menu_section.dart';
import 'package:one_ummah/features/home/presentation/widgets/drawer/drawer_others_section.dart';
import 'package:one_ummah/features/home/presentation/widgets/drawer/drawer_top_widget.dart';

class MainPageDrawer extends StatelessWidget {
  const MainPageDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Drawer(
      elevation: 0,
      backgroundColor: context.colors.backgroundColor,
      width: size.width,
      child: SafeArea(
        child: ClipRRect(
          borderRadius: const BorderRadius.only(topRight: Radius.circular(20)),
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
                        children: [
                          const DrawerTopWidget(),
                          gapH40,
                          const RepaintBoundary(child: DrawerMainMenuSection()),
                          gapH15,
                          const RepaintBoundary(child: DrawerOthersSection()),
                          gapH50,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              // Bottom bar
              Positioned(
                bottom: 0,
                child: RepaintBoundary(
                  child: DrawerBottomBar(theme: Theme.of(context)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
