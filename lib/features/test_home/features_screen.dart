import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/test_dua_page/test_dua_page/presentation/pages/test_dua_page.dart';
import 'package:one_ummah/features/test_hadith_page/test_hadith_page.dart';
import 'package:one_ummah/features/test_islamic_calendar/test_islamic_calendar_page.dart';
import 'package:one_ummah/features/test_prayer_times/test_prayer_time_page.dart';
import 'package:one_ummah/features/test_quran_page/test_quran_home_page/presentation/pages/test_quran_home_page.dart';

class AppColors {
  // Background and Card colors
  static const Color overlayBackground = Color(0xFFB3B3B3); // Greyed background
  static const Color modalBackground = Color(0xFFC2C2C2);
  static const Color cardBackground = Color(0xFFD9D9D9);

  // Theme colors
  static const Color primaryGreen = Color(0xFF0C7347);
  static const Color secondaryGold = Color(0xFFC1A559);
  static const Color textDark = Color(0xFF1A1A1A);
  static const Color textGrey = Color(0xFF5F5F5F);
}

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Section
        Row(
          children: [
            const Icon(
              Icons.grid_view_rounded,
              color: AppColors.textDark,
              size: 28,
            ),
            const SizedBox(width: 10),
            const Text(
              "Features",
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),

        // Grid of Features
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 15,
          crossAxisSpacing: 16,
          childAspectRatio: 2,
          children: [
            _buildFeatureCard(
              icon: Icons.menu_book_rounded,
              title: "Quran",
              subtitle: "Read & Listen",
              iconColor: AppColors.primaryGreen,
              secondaryColor: AppColors.secondaryGold,
              isQuran: true,
              onTap: () {
                context.navigatorPush(const TestQuranPage());
              },
            ),
            _buildFeatureCard(
              icon: Icons.book_rounded,
              title: "Hadith",
              subtitle: "Prophetic Sa...",
              iconColor: AppColors.primaryGreen,
              onTap: () {
                context.navigatorPush(const TestHadithPage());
              },
            ),
            _buildFeatureCard(
              icon: Icons.pan_tool_alt_rounded, // Best match for Dua hands
              title: "Dua",
              subtitle: "Supplications",
              iconColor: AppColors.primaryGreen,
              isDua: true,
              onTap: () => context.navigatorPush(const TestDuaPage()),
            ),
            _buildFeatureCard(
              icon: Icons.pan_tool_alt_rounded, // Best match for Dua hands
              title: "Salah",
              subtitle: "Supplications",
              iconColor: AppColors.primaryGreen,
              isDua: true,
              onTap: () {
                context.navigatorPush(const TestPrayerTimePage());
              },
            ),

            _buildFeatureCard(
              icon: Icons.calendar_month_rounded,
              title: "Calendar",
              subtitle: "Islamic Dates",
              iconColor: AppColors.primaryGreen,
              secondaryColor: AppColors.secondaryGold,
              onTap: () {
                context.navigatorPush(const TestIslamicCalendarPage());
              },
            ),
            _buildFeatureCard(
              icon: Icons.favorite_rounded,
              title: "Support Us",
              subtitle: "Donate",
              iconColor: AppColors.primaryGreen,
              secondaryColor: AppColors.secondaryGold,
              isSupport: true,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
    VoidCallback? onTap,
    Color? secondaryColor,
    bool isQuran = false,
    bool isDua = false,
    bool isSupport = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            // Icon Representation
            _buildCustomIcon(
              icon,
              iconColor,
              secondaryColor,
              isQuran,
              isDua,
              isSupport,
            ),
            const SizedBox(width: 12),
            // Text Details
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                      color: AppColors.textDark,
                    ),
                  ),
                  Text(
                    subtitle,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textGrey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper to mimic the multi-colored icons in the image
  Widget _buildCustomIcon(
    IconData icon,
    Color mainColor,
    Color? secColor,
    bool isQuran,
    bool isDua,
    bool isSupport,
  ) {
    if (isQuran) {
      return Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.auto_stories, color: mainColor, size: 40),
          Positioned(
            top: 5,
            child: Icon(
              Icons.minimize,
              color: secColor ?? Colors.transparent,
              size: 20,
            ),
          ),
        ],
      );
    }
    if (isDua) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.front_hand, color: mainColor, size: 30),
          const SizedBox(width: 2),
          Transform.scale(
            scaleX: -1,
            child: Icon(Icons.front_hand, color: mainColor, size: 30),
          ),
        ],
      );
    }
    if (isSupport) {
      return Stack(
        children: [
          Icon(Icons.favorite, color: mainColor, size: 35),
          Positioned(
            bottom: 0,
            right: 0,
            child: Icon(Icons.favorite, color: secColor, size: 22),
          ),
        ],
      );
    }

    return Icon(icon, color: mainColor, size: 38);
  }
}
