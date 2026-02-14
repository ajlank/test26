import 'package:flutter/material.dart';

import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/external_libs/custom_library/submit_button.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class TestPrayerTimePage extends StatelessWidget {
  const TestPrayerTimePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.backgroundColor,
      appBar: CustomAppBar(
        backgroundColor: context.colors.cardColor,
        title: "Today, 13 February",
        subTitle: "25 Sha'ban 1447",
        titleStyle: context.textTheme.bodyLarge?.copyWith(
          color: context.colors.titleColor,
          fontWeight: FontWeight.bold,
        ),
        subTitleStyle: context.textTheme.labelSmall?.copyWith(
          color: context.colors.subTitleColor,
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.chevron_left,
              color: context.colors.titleColor,
              size: 28,
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(
              Icons.chevron_right,
              color: context.colors.titleColor,
              size: 28,
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(
              Icons.settings_outlined,
              color: context.colors.titleColor,
              size: 24,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            // Location Selection
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildLocationChip(
                  context,
                  "🇧🇩 Dhaka, Bangladesh",
                  isSelected: true,
                ),
                const SizedBox(width: 8),
                _buildLocationChip(context, "Karachi"),
              ],
            ),
            const SizedBox(height: 16),

            // Current Prayer Card
            _NowPrayerCard(),
            const SizedBox(height: 12),

            // Imsak/Sunrise Bar
            _ImsakSunriseBar(),
            const SizedBox(height: 12),

            // Iftar/Suhoor Card
            _IftarSuhoorCard(),
            const SizedBox(height: 12),

            // Prayer List
            const _PrayerListItem(
              prayerName: "Fajr",
              time: "05:16 AM",
              icon: Icons.wb_twilight_rounded,
              isNow: false,
            ),
            const SizedBox(height: 8),
            const _PrayerListItem(
              prayerName: "Dhuhr",
              time: "12:13 PM",
              icon: Icons.wb_sunny_rounded,
              isNow: false,
            ),
            const SizedBox(height: 8),
            const _PrayerListItem(
              prayerName: "Asr",
              time: "03:27 PM",
              icon: Icons.wb_cloudy_rounded,
              isNow: false,
            ),
            const SizedBox(height: 8),
            const _PrayerListItem(
              prayerName: "Maghrib",
              time: "05:52 PM",
              icon: Icons.landscape_rounded,
              isNow: false,
            ),
            const SizedBox(height: 8),
            const _PrayerListItem(
              prayerName: "Isha",
              time: "07:08 PM",
              icon: Icons.nightlight_round,
              isNow: true,
            ),
            const SizedBox(height: 16),

            // Mark all as prayed
            Center(
              child: IntrinsicWidth(
                child: SubmitButton(
                  title: "Mark all as prayed",
                  buttonColor: context.colors.primaryColor,
                  textColor: context.colors.buttonTextColor,
                  buttonHeight: 32,
                  fontSize: 12,
                  onTap: () {},
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Your Progress
            Text(
              "Your progress",
              style: context.textTheme.titleMedium?.copyWith(
                color: context.colors.titleColor,
                fontSize: context.headlineMediumFontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            const _ProgressCard(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationChip(
    BuildContext context,
    String label, {
    bool isSelected = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: context.colors.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.colors.borderColor),
      ),
      child: Text(
        label,
        style: context.textTheme.labelSmall?.copyWith(
          color: context.colors.titleColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _NowPrayerCard extends StatelessWidget {
  const _NowPrayerCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 130,
      padding: const EdgeInsets.only(left: 20, right: 20, top: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        gradient: LinearGradient(
          colors: [context.colors.primaryColor, context.colors.secondaryColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: context.colors.cardColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "Now",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colors.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    "Isha",
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colors.completedTextColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.nightlight_round,
                    color: context.colors.completedIconColor.withValues(
                      alpha: 0.6,
                    ),
                    size: 16,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                "07:08 PM",
                style: context.textTheme.titleLarge?.copyWith(
                  color: context.colors.completedTextColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Fajr in 9h 37m",
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colors.completedTextColor.withValues(
                    alpha: 0.9,
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            right: 0,
            top: 0,
            bottom: 10,
            child: SizedBox(
              width: 100,
              height: 100,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 95,
                    height: 95,
                    child: CircularProgressIndicator(
                      value: 0.1, // Small value to show some progress if needed
                      strokeWidth: 8,
                      backgroundColor: context.colors.completedTextColor
                          .withValues(alpha: 0.2),
                      color: context.colors.completedTextColor,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "0/5",
                        style: context.textTheme.titleLarge?.copyWith(
                          color: context.colors.completedTextColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "prayed",
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colors.completedTextColor.withValues(
                            alpha: 0.8,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImsakSunriseBar extends StatelessWidget {
  const _ImsakSunriseBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: context.colors.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.colors.borderColor.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Imsak 05:06 AM",
            style: context.textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: context.colors.titleColor.withValues(alpha: 0.87),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Icon(Icons.circle, size: 4, color: context.colors.grey600),
          ),
          Text(
            "Sunrise 06:32 AM",
            style: context.textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: context.colors.titleColor.withValues(alpha: 0.87),
            ),
          ),
        ],
      ),
    );
  }
}

class _IftarSuhoorCard extends StatelessWidget {
  const _IftarSuhoorCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: context.colors.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.colors.borderColor.withValues(alpha: 0.5),
        ),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.wb_sunny_rounded,
                    color: context.colors.salahColor,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Today Iftar At",
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colors.subTitleColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      gapH2,
                      Text(
                        "05:52 PM",
                        style: context.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            VerticalDivider(
              color: context.colors.borderColor.withValues(alpha: 0.5),
              width: 1,
              thickness: 1,
            ),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.nightlight_round,
                    color: context.colors.hardBlueColor,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Today Suhoor At",
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colors.subTitleColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      gapH2,
                      Text(
                        "05:06 AM",
                        style: context.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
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

class _PrayerListItem extends StatelessWidget {
  final String prayerName;
  final String time;
  final IconData icon;
  final bool isNow;

  const _PrayerListItem({
    required this.prayerName,
    required this.time,
    required this.icon,
    this.isNow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: context.colors.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isNow
              ? context.colors.primaryColor
              : context.colors.borderColor.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: context.colors.borderColor, width: 2),
            ),
          ),
          const SizedBox(width: 10),
          Icon(icon, color: _getIconColor(prayerName), size: 24),
          const SizedBox(width: 11),
          Text(
            prayerName,
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          Text(
            time,
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 12),
          SvgImage(
            SvgPath.icVolumeSlash,
            width: twentyPx,
            height: twentyPx,
            color: context.colors.subTitleColor,
          ),
        ],
      ),
    );
  }

  Color _getIconColor(String name) {
    switch (name) {
      case "Fajr":
        return Colors.orangeAccent;
      case "Dhuhr":
        return Colors.orange;
      case "Asr":
        return Colors.orangeAccent;
      case "Maghrib":
        return Colors.deepOrange;
      case "Isha":
        return Colors.indigo;
      default:
        return Colors.orange;
    }
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.cardColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: context.colors.borderColor.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: context.colors.primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Text(
                  "Week",
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colors.completedTextColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                decoration: BoxDecoration(
                  color: context.colors.grey100,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Text(
                  "Month",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.titleColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Spacer(),
              const Icon(Icons.chevron_left),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildDayItem(context, "Sun", "8", false),
              _buildDayItem(context, "Mon", "9", false),
              _buildDayItem(context, "Tue", "10", false),
              _buildDayItem(context, "Wed", "11", false),
              _buildDayItem(context, "Thu", "12", false),
              _buildDayItem(context, "Fri", "13", true),
              _buildDayItem(context, "Sat", "14", false),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: context.colors.primaryColor10,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 16,
                      color: context.colors.primaryColor,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "February 2026",
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colors.titleColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDayItem(
    BuildContext context,
    String day,
    String date,
    bool isSelected,
  ) {
    return Column(
      children: [
        Text(
          day,
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colors.subTitleColor,
            fontSize: context.labelExtraSmallFontSize,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          date,
          style: context.textTheme.labelSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),

        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.colors.cardColor,
            border: Border.all(
              width: fourPx,
              color: context.colors.primaryColor.withValues(alpha: 0.3),
            ),
          ),
        ),
      ],
    );
  }
}
