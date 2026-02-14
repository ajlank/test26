import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/prayer_time/presentation/presenter/prayer_time_ui_state.dart';
import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

class SalatProgressReport extends StatefulWidget {
  final List<WeekDayProgress> weeklyProgress;
  final Map<int, DailyTrackerSummary> monthlyProgress;
  final DateTime selectedDate;
  final int selectedTabIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onPreviousNavigation;
  final VoidCallback onNextNavigation;

  const SalatProgressReport({
    super.key,
    required this.weeklyProgress,
    required this.monthlyProgress,
    required this.selectedDate,
    required this.selectedTabIndex,
    required this.onTabSelected,
    required this.onPreviousNavigation,
    required this.onNextNavigation,
  });

  @override
  State<SalatProgressReport> createState() => _SalatProgressReportState();
}

class _SalatProgressReportState extends State<SalatProgressReport>
    with TickerProviderStateMixin {
  late AnimationController _tabAnimationController;
  late Animation<double> _tabAnimation;

  @override
  void initState() {
    super.initState();
    _tabAnimationController = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
      value: widget.selectedTabIndex == 0 ? 0.0 : 1.0,
    );
    _tabAnimation = CurvedAnimation(
      parent: _tabAnimationController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void didUpdateWidget(SalatProgressReport oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedTabIndex != widget.selectedTabIndex) {
      if (widget.selectedTabIndex == 1) {
        _tabAnimationController.forward();
      } else {
        _tabAnimationController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _tabAnimationController.dispose();
    super.dispose();
  }

  String _getMonthYearLabel(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final months = [
      l10n.januaryFull,
      l10n.februaryFull,
      l10n.marchFull,
      l10n.aprilFull,
      l10n.mayFull,
      l10n.juneFull,
      l10n.julyFull,
      l10n.augustFull,
      l10n.septemberFull,
      l10n.octoberFull,
      l10n.novemberFull,
      l10n.decemberFull,
    ];
    return '${months[widget.selectedDate.month - 1]} ${widget.selectedDate.year}';
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.yourProgress,
          style: textTheme.titleMedium?.copyWith(
            color: themeColor.titleColor,
            fontSize: context.headlineMediumFontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
        gapH16,
        Container(
          padding: padding16,
          decoration: BoxDecoration(
            color: themeColor.cardBgColor,
            borderRadius: radius16,
            border: Border.all(color: themeColor.borderColor, width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _AnimatedTabSwitcher(
                    selectedIndex: widget.selectedTabIndex,
                    onTabSelected: widget.onTabSelected,
                    animation: _tabAnimation,
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      _NavigationButton(
                        icon: Icons.chevron_left,
                        onTap: widget.onPreviousNavigation,
                      ),
                      gapW8,
                      _NavigationButton(
                        icon: Icons.chevron_right,
                        onTap: widget.onNextNavigation,
                      ),
                    ],
                  ),
                ],
              ),
              gapH16,
              AnimatedSize(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                alignment: Alignment.topCenter,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  switchInCurve: Curves.easeIn,
                  switchOutCurve: Curves.easeOut,
                  transitionBuilder: (child, animation) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                  child: widget.selectedTabIndex == 0
                      ? _WeekView(
                          key: const ValueKey('week'),
                          weeklyProgress: widget.weeklyProgress,
                          selectedDate: widget.selectedDate,
                        )
                      : _MonthView(
                          key: const ValueKey('month'),
                          monthlyProgress: widget.monthlyProgress,
                          selectedDate: widget.selectedDate,
                        ),
                ),
              ),
              gapH16,
              Container(
                padding: paddingH12V11,
                decoration: BoxDecoration(
                  color: themeColor.primaryColor10,
                  borderRadius: radius8,
                  border: Border.all(color: themeColor.borderColor, width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: sixteenPx,
                      color: themeColor.primaryColor,
                    ),
                    gapW8,
                    Text(
                      _getMonthYearLabel(context).toLocalizedNumber(context),
                      style: textTheme.bodySmall?.copyWith(
                        color: themeColor.titleColor,
                        fontSize: context.bodySmallFontSize,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _NavigationButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _NavigationButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Icon(icon, size: twentyFourPx, color: themeColor.titleColor),
    );
  }
}

class _WeekView extends StatelessWidget {
  final List<WeekDayProgress> weeklyProgress;
  final DateTime selectedDate;

  const _WeekView({
    super.key,
    required this.weeklyProgress,
    required this.selectedDate,
  });

  @override
  Widget build(BuildContext context) {
    if (weeklyProgress.isEmpty) {
      return const SizedBox(height: 80);
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: weeklyProgress.map((dayProgress) {
        final isToday = _isSameDay(dayProgress.date, DateTime.now());
        return _DayProgressItem(dayProgress: dayProgress, isToday: isToday);
      }).toList(),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}

class _DayProgressItem extends StatelessWidget {
  final WeekDayProgress dayProgress;
  final bool isToday;

  const _DayProgressItem({required this.dayProgress, this.isToday = false});

  String _getDayName(BuildContext context, int weekday) {
    final l10n = AppLocalizations.of(context)!;
    switch (weekday) {
      case DateTime.sunday:
        return l10n.sunShort;
      case DateTime.monday:
        return l10n.monShort;
      case DateTime.tuesday:
        return l10n.tueShort;
      case DateTime.wednesday:
        return l10n.wedShort;
      case DateTime.thursday:
        return l10n.thuShort;
      case DateTime.friday:
        return l10n.friShort;
      case DateTime.saturday:
        return l10n.satShort;
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final progress = dayProgress.totalPrayers > 0
        ? dayProgress.completedPrayers / dayProgress.totalPrayers
        : 0.0;

    return Column(
      children: [
        Text(
          _getDayName(context, dayProgress.date.weekday),
          style: textTheme.bodySmall?.copyWith(
            color: themeColor.subTitleColor,
            fontSize: context.labelExtraSmallFontSize,
            fontWeight: FontWeight.w500,
          ),
        ),
        gapH4,
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: tenPx,
            vertical: twoPx,
          ),
          decoration: BoxDecoration(
            borderRadius: radius12,
            color: isToday ? themeColor.primaryColor : Colors.transparent,
          ),
          child: Text(
            dayProgress.date.day.toString().toLocalizedNumber(context),
            style: textTheme.bodyMedium?.copyWith(
              color: isToday
                  ? themeColor.buttonTextColor
                  : themeColor.titleColor,
              fontSize: context.labelExtraSmallFontSize,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        gapH8,
        SizedBox(
          width: thirtyTwoPx,
          height: thirtyTwoPx,
          child: CustomPaint(
            painter: _DayProgressPainter(
              progress: progress,
              backgroundColor: themeColor.primaryColor20,
              progressColor: themeColor.primaryColor,
              strokeWidth: fourPx,
            ),
            child: Center(
              child: progress == 1.0
                  ? Icon(
                      Icons.check,
                      size: fourteenPx,
                      color: themeColor.primaryColor,
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}

class _MonthView extends StatelessWidget {
  final Map<int, DailyTrackerSummary> monthlyProgress;
  final DateTime selectedDate;

  const _MonthView({
    super.key,
    required this.monthlyProgress,
    required this.selectedDate,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    final List<String> weekDays = [
      l10n.sunShort,
      l10n.monShort,
      l10n.tueShort,
      l10n.wedShort,
      l10n.thuShort,
      l10n.friShort,
      l10n.satShort,
    ];

    final firstDayOfMonth = DateTime(selectedDate.year, selectedDate.month, 1);
    final daysInMonth = DateTime(
      selectedDate.year,
      selectedDate.month + 1,
      0,
    ).day;
    final startWeekday = firstDayOfMonth.weekday % 7;

    final List<int?> calendarDays = [];
    for (int i = 0; i < startWeekday; i++) {
      calendarDays.add(null);
    }
    for (int i = 1; i <= daysInMonth; i++) {
      calendarDays.add(i);
    }

    final today = DateTime.now();
    final isCurrentMonth =
        today.year == selectedDate.year && today.month == selectedDate.month;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: weekDays
              .map(
                (day) => SizedBox(
                  width: fortyPx,
                  child: Center(
                    child: Text(
                      day,
                      style: textTheme.bodySmall?.copyWith(
                        color: themeColor.subTitleColor,
                        fontSize: context.labelExtraSmallFontSize,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        gapH8,
        ...List.generate((calendarDays.length / 7).ceil(), (weekIndex) {
          final startIndex = weekIndex * 7;
          final endIndex = (startIndex + 7).clamp(0, calendarDays.length);
          final weekDaysData = calendarDays.sublist(startIndex, endIndex);

          return Padding(
            padding: const EdgeInsets.only(bottom: twelvePx),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(7, (dayIndex) {
                if (dayIndex >= weekDaysData.length) {
                  return const SizedBox(width: fortyPx);
                }
                final day = weekDaysData[dayIndex];
                if (day == null) {
                  return const SizedBox(width: fortyPx);
                }

                final summary = monthlyProgress[day];
                final progress = summary != null
                    ? summary.completedCount / 5.0
                    : 0.0;

                return _MonthDayItem(
                  day: day,
                  progress: progress,
                  isToday: isCurrentMonth && day == today.day,
                );
              }),
            ),
          );
        }),
      ],
    );
  }
}

class _MonthDayItem extends StatelessWidget {
  final int day;
  final double progress;
  final bool isToday;

  const _MonthDayItem({
    required this.day,
    required this.progress,
    this.isToday = false,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: fortyPx,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: tenPx,
              vertical: twoPx,
            ),
            decoration: BoxDecoration(
              borderRadius: radius12,
              color: isToday ? themeColor.primaryColor : Colors.transparent,
            ),
            child: Text(
              day.toString().toLocalizedNumber(context),
              maxLines: 1,
              style: textTheme.bodyMedium?.copyWith(
                color: isToday
                    ? themeColor.buttonTextColor
                    : themeColor.titleColor,
                fontSize: context.labelExtraSmallFontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          gapH4,
          SizedBox(
            width: twentyFourPx,
            height: twentyFourPx,
            child: CustomPaint(
              painter: _DayProgressPainter(
                progress: progress,
                backgroundColor: themeColor.primaryColor20,
                progressColor: themeColor.primaryColor,
                strokeWidth: threePx,
              ),
              child: progress == 1.0
                  ? Center(
                      child: Icon(
                        Icons.check,
                        size: twelvePx,
                        color: themeColor.primaryColor,
                      ),
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _DayProgressPainter extends CustomPainter {
  final double progress;
  final Color backgroundColor;
  final Color progressColor;
  final double strokeWidth;

  _DayProgressPainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    if (progress > 0) {
      final progressPaint = Paint()
        ..color = progressColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      final sweepAngle = 2 * math.pi * progress;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        sweepAngle,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DayProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.progressColor != progressColor;
  }
}

class _AnimatedTabSwitcher extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final Animation<double> animation;

  const _AnimatedTabSwitcher({
    required this.selectedIndex,
    required this.onTabSelected,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: oneHundredFortyPx,
      height: fortyPx,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(twentyPx),
      ),
      child: Stack(
        children: [
          Row(
            children: [
              Expanded(
                child: AnimatedBuilder(
                  animation: animation,
                  builder: (context, child) {
                    final opacity = animation.value;
                    return Container(
                      margin: const EdgeInsets.all(fourPx),
                      decoration: BoxDecoration(
                        color: themeColor.primaryColor10.withValues(
                          alpha: opacity,
                        ),
                        borderRadius: BorderRadius.circular(eighteenPx),
                      ),
                    );
                  },
                ),
              ),
              Expanded(
                child: AnimatedBuilder(
                  animation: animation,
                  builder: (context, child) {
                    final opacity = 1.0 - animation.value;
                    return Container(
                      margin: const EdgeInsets.all(fourPx),
                      decoration: BoxDecoration(
                        color: themeColor.primaryColor10.withValues(
                          alpha: opacity,
                        ),
                        borderRadius: BorderRadius.circular(eighteenPx),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          AnimatedBuilder(
            animation: animation,
            builder: (context, child) {
              return Positioned(
                left: fourPx + (animation.value * oneHundredFortyPx / 2),
                top: fourPx,
                bottom: fourPx,
                width: oneHundredFortyPx / 2 - eightPx,
                child: Container(
                  decoration: BoxDecoration(
                    color: themeColor.primaryColor,
                    borderRadius: BorderRadius.circular(eighteenPx),
                  ),
                ),
              );
            },
          ),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => onTabSelected(0),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedBuilder(
                    animation: animation,
                    builder: (context, child) {
                      final isSelected = animation.value < 0.5;
                      final l10n = AppLocalizations.of(context)!;
                      return Center(
                        child: Text(
                          l10n.weekLabel,
                          style: textTheme.titleSmall?.copyWith(
                            fontSize: context.bodySmallFontSize,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? themeColor.buttonTextColor
                                : themeColor.textPrimaryColor,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => onTabSelected(1),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedBuilder(
                    animation: animation,
                    builder: (context, child) {
                      final isSelected = animation.value >= 0.5;
                      final l10n = AppLocalizations.of(context)!;
                      return Center(
                        child: Text(
                          l10n.monthLabel,
                          style: textTheme.titleSmall?.copyWith(
                            fontSize: context.bodySmallFontSize,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? themeColor.buttonTextColor
                                : themeColor.textPrimaryColor,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
