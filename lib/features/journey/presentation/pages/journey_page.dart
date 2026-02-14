import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/features/journey/presentation/presenter/journey_presenter.dart';
import 'package:one_ummah/features/journey/presentation/widgets/achievement_card.dart';
import 'package:one_ummah/features/journey/presentation/widgets/today_progress_card.dart';
import 'package:one_ummah/features/journey/presentation/widgets/weekly_trend_card.dart';

class JourneyPage extends StatefulWidget {
  const JourneyPage({super.key});

  @override
  State<JourneyPage> createState() => _JourneyPageState();
}

class _JourneyPageState extends State<JourneyPage> {
  late final JourneyPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = loadPresenter(locate<JourneyPresenter>());
  }

  @override
  Widget build(BuildContext context) {
    final scaffoldBgColor = const Color(0xFF0D1F1A);

    return PresentableWidgetBuilder<JourneyPresenter>(
      presenter: _presenter,
      builder: () {
        final state = _presenter.currentUiState;

        return Scaffold(
          backgroundColor: scaffoldBgColor,
          appBar: AppBar(
            backgroundColor: scaffoldBgColor,
            elevation: 0,
            leading: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: EdgeInsets.only(left: sixteenPx),
                child: Icon(
                  Icons.arrow_back_ios,
                  color: Colors.white,
                  size: twentyFourPx,
                ),
              ),
            ),
            title: Text(
              'Your Deen Journey',
              style: TextStyle(
                fontSize: context.titleLargeFontSize,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            centerTitle: false,
          ),
          body: state.isLoading
              ? const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF7CED9B),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _presenter.refreshData,
                  color: const Color(0xFF7CED9B),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        gapH16,
                        // Today's Progress Card
                        TodayProgressCard(
                          stats: state.todayStats,
                          animateProgress: state.isAnimationComplete,
                        ),
                        gapH24,
                        // Achievements Section
                        Padding(
                          padding: paddingH12,
                          child: Text(
                            'Achievements',
                            style: TextStyle(
                              fontSize: context.headlineMediumFontSize,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        gapH12,
                        // Achievement Cards Row
                        Padding(
                          padding: paddingH12,
                          child: Row(
                            children: [
                              Expanded(
                                child: AchievementCard(
                                  streakInfo: state.overallStreak,
                                  title: "I'm on a",
                                  subtitle: 'streak!',
                                  icon: const FlameIcon(size: 45),
                                  onShare: () => _shareAchievement(
                                    context,
                                    'streak',
                                    state.overallStreak.currentStreak,
                                  ),
                                ),
                              ),
                              gapW12,
                              Expanded(
                                child: AchievementCard(
                                  streakInfo: state.prayerStreak,
                                  title: "I'm on a",
                                  subtitle: 'Prayer\njourney',
                                  icon: const PrayerJourneyIcon(size: 45),
                                  onShare: () => _shareAchievement(
                                    context,
                                    'prayer journey',
                                    state.prayerStreak.currentStreak,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        gapH24,
                        // Trends Section
                        Padding(
                          padding: paddingH12,
                          child: Text(
                            'Trends',
                            style: TextStyle(
                              fontSize: context.headlineMediumFontSize,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        gapH12,
                        // Quran Reading Trend
                        WeeklyTrendCard(
                          trend: state.quranTrend,
                          icon: Icons.menu_book,
                          iconColor: const Color(0xFF4DE8E0),
                          accentColor: const Color(0xFF4DE8E0),
                        ),
                        gapH12,
                        // Prayer Tracking Trend
                        WeeklyTrendCard(
                          trend: state.prayerTrend,
                          icon: Icons.mosque,
                          iconColor: const Color(0xFF7CED9B),
                          accentColor: const Color(0xFF7CED9B),
                        ),
                        gapH32,
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }

  void _shareAchievement(BuildContext context, String type, int days) {
    // TODO: Implement share functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing $days-day $type!'),
        backgroundColor: const Color(0xFF7CED9B),
      ),
    );
  }
}
