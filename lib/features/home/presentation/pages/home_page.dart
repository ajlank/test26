import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/prayer_times_service.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/features/home/presentation/presenter/home_presenter.dart';
import 'package:one_ummah/features/home/presentation/widgets/announcement/announcement_dialog.dart';
import 'package:one_ummah/features/home/presentation/widgets/announcement/home_announcement_widget.dart';
import 'package:one_ummah/features/home/presentation/widgets/drawer/main_page_drawer.dart';
import 'package:one_ummah/features/home/presentation/widgets/home_prayer_banner.dart';
import 'package:one_ummah/features/home/presentation/widgets/home_quick_access_grid.dart';
import 'package:one_ummah/features/home/presentation/widgets/home_ramadan_countdown_widget.dart';
import 'package:one_ummah/features/home/presentation/widgets/home_salah_tracker.dart';
import 'package:one_ummah/features/home/presentation/widgets/home_todays_dua_section.dart';
import 'package:one_ummah/features/prayer_time/presentation/pages/prayer_time_page.dart';
import 'package:one_ummah/features/prayer_time/presentation/pages/prayer_settings/prayer_settings_page.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late final HomePresenter _presenter;
  late final PrayerTimesService _prayerTimesService;
  bool _isAnnouncementVisible = true;

  @override
  void initState() {
    super.initState();
    _presenter = locate<HomePresenter>();
    _prayerTimesService = locate<PrayerTimesService>();
    _prayerTimesService.prayerTimesNotifier.addListener(_onLocationChanged);
  }

  @override
  void dispose() {
    _prayerTimesService.prayerTimesNotifier.removeListener(_onLocationChanged);
    super.dispose();
  }

  void _onLocationChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _navigateToPrayerSettings() {
    context.navigatorPush(const PrayerSettingsPage());
  }

  void _closeAnnouncement() {
    setState(() {
      _isAnnouncementVisible = false;
    });
    _presenter.closeAnnouncement();
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = Theme.of(context).scaffoldBackgroundColor;

    return PresentableWidgetBuilder<HomePresenter>(
      presenter: _presenter,
      builder: () {
        final uiState = _presenter.currentUiState;
        final announcement = uiState.announcement;
        final bool showAnnouncement =
            _isAnnouncementVisible &&
            announcement != null &&
            announcement.isNotEmpty;

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (bool didPop, dynamic result) async {
            if (didPop) return;

            // If drawer is open, close it
            if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
              _scaffoldKey.currentState?.closeDrawer();
              return;
            }

            // If not on the first tab (home), switch to the first tab
            if (uiState.currentIndex != 0) {
              _presenter.setNavBarIndex(0);
              return;
            }

            // Otherwise, show exit dialog/warning
            await _presenter.showExitDialog(context);
          },
          child: Scaffold(
            key: _scaffoldKey,
            backgroundColor: bgColor,
            drawer: const MainPageDrawer(),
            appBar: CustomAppBar(
              title: '',
              isRoot: true,
              backgroundColor: bgColor,
              showBorder: false,
              leading: GestureDetector(
                onTap: () {
                  _scaffoldKey.currentState?.openDrawer();
                },
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: EdgeInsets.only(left: eightPx),
                  child: SvgImage(
                    SvgPath.icThreeBarMenu,
                    color: AppColor.black,
                    width: thirtyFourPx,
                    height: thirtyFourPx,
                  ),
                ),
              ),
              actions: [
                GestureDetector(
                  onTap: _navigateToPrayerSettings,
                  child: Container(
                    margin: EdgeInsets.only(right: eightPx),
                    padding: EdgeInsets.symmetric(
                      horizontal: twelvePx,
                      vertical: eightPx,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.white,
                      borderRadius: BorderRadius.circular(twentyPx),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgImage(
                          SvgPath.icLocationPin,
                          width: sixteenPx,
                          height: sixteenPx,
                        ),
                        gapW4,
                        Text(
                          _prayerTimesService.locationName,
                          style: TextStyle(
                            fontSize: context.labelSmallFontSize,
                            fontWeight: FontWeight.w500,
                            color: AppColor.textPrimaryColorLight,
                          ),
                        ),
                        gapW4,
                        Icon(
                          Icons.keyboard_arrow_down,
                          size: sixteenPx,
                          color: AppColor.textPrimaryColorLight,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  gapH16,

                  // Prayer Times Banner
                  Padding(
                    padding: paddingH12,
                    child: HomePrayerBanner(
                      prayerTimes: uiState.prayerTimes,
                      countdownNotifier: _presenter.countdownNotifier,
                      onTap: () =>
                          context.navigatorPush(const PrayerTimePage()),
                    ),
                  ),
                  gapH24,

                  // Announcement Banner
                  if (showAnnouncement)
                    Padding(
                      padding: paddingH12,
                      child: HomeAnnouncementWidget(
                        announcement: announcement,
                        onClose: _closeAnnouncement,
                        onTap: () => AnnouncementDialog.show(
                          context: context,
                          announcement: announcement,
                        ),
                      ),
                    ),
                  if (showAnnouncement) gapH24,

                  // Quick Access Grid Section
                  const HomeQuickAccessGrid(),
                  gapH24,

                  // // TODO: for V1 Comment out this before release
                  //  HomeFeaturesSection(),
                  // gapH24,

                  // Ramadan Countdown (visibility handled internally)
                  const Padding(
                    padding: paddingH12,
                    child: HomeRamadanCountdownWidget(),
                  ),
                  gapH24,

                  // Salah Tracker Section
                  HomeSalahTracker(
                    trackerSummary: uiState.trackerSummary,
                    prayerTimes: uiState.prayerTimes,
                    onTogglePrayer: _presenter.togglePrayerCompletion,
                    canTrackPrayer: _presenter.canTrackPrayer,
                  ),
                  gapH16,

                  // Today's Inspiration Section (Dua, Hadith, Ayah)
                  HomeTodaysDuaSection(
                    content: uiState.dailyContent,
                    isLoading: uiState.isDailyContentLoading,
                  ),
                  gapH30,
                  SizedBox(
                    height: MediaQuery.of(context).padding.bottom + twentyPx,
                  ),
                ],
              ),
            ),
            //TODO: Implement Bottom Navigation Bar on v2
            // bottomNavigationBar: HomeBottomNavBar(
            //   selectedIndex: _selectedNavIndex,
            //   onItemSelected: (index) {
            //     setState(() {
            //       _selectedNavIndex = index;
            //     });
            //   },
            // ),
          ),
        );
      },
    );
  }
}
