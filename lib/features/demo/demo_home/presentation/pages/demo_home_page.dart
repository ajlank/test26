import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/features/names_of_allah/presentation/pages/names_of_allah_page.dart';
import 'package:one_ummah/features/qibla_direction/qibla_direction.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/bookmark_bottom_sheet.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_home/presentation/pages/dua_home_page.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/pages/hadith_home_page.dart';
import 'package:one_ummah/features/masayel/masayel_home/presentation/pages/masayel_home_page.dart';
import 'package:one_ummah/features/quran/quran_home/presentation/pages/quran_home_page.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/pages/settings_page.dart';
import 'package:one_ummah/features/test_home/test_home.dart';
import 'package:one_ummah/features/tiktik_task/presentation/pages/tiktik_task_home_page.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/pages/zakat_calculator_page.dart';
import 'package:one_ummah/features/prayer_time/presentation/pages/prayer_time_page.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/external_libs/custom_library/submit_button.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';
import 'package:one_ummah/shared/widgets/content_card/src/content_card_widget.dart';
import 'package:one_ummah/features/hajj_videos/presentation/pages/hajj_videos_page.dart';
import 'package:one_ummah/features/home/presentation/pages/home_page.dart';

class DemoHomePage extends StatelessWidget {
  const DemoHomePage({super.key});
  //this
  @override
  Widget build(BuildContext context) {
    final AppThemeColor contextColor = context.colors;

    return Scaffold(
      appBar: CustomAppBar(title: "One_ummah demo"),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: paddingH12,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: fiftySixPx,
                  child: ElevatedButton(
                    onPressed: () {
                      context.navigatorPush(const QiblaScreen());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primaryColorLight100,
                      foregroundColor: AppColor.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(eightPx),
                      ),
                    ),
                    child: Text(
                      'Qibla Direction',
                      style: context.textTheme.titleMedium?.copyWith(
                        color: AppColor.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                gapH10,
                SizedBox(
                  width: double.infinity,
                  height: fiftySixPx,
                  child: ElevatedButton(
                    onPressed: () {
                      context.navigatorPush(const TestHome());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primaryColorLight100,
                      foregroundColor: AppColor.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(eightPx),
                      ),
                    ),
                    child: Text(
                      'Test Home',
                      style: context.textTheme.titleMedium?.copyWith(
                        color: AppColor.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                gapH20,
                // Current Home Page Button
                SizedBox(
                  width: double.infinity,
                  height: fiftySixPx,
                  child: ElevatedButton(
                    onPressed: () {
                      context.navigatorPush(const HomePage());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primaryColorLight100,
                      foregroundColor: AppColor.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(eightPx),
                      ),
                    ),
                    child: Text(
                      'Current Home',
                      style: context.textTheme.titleMedium?.copyWith(
                        color: AppColor.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                gapH20,

                // Settings Button
                SizedBox(
                  width: double.infinity,
                  height: fiftySixPx,
                  child: ElevatedButton(
                    onPressed: () {
                      context.navigatorPush(const SettingsPage());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: contextColor.primaryColor,
                      foregroundColor: contextColor.buttonTextColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(eightPx),
                      ),
                    ),
                    child: Text(
                      'Settings',
                      style: context.textTheme.titleMedium?.copyWith(
                        color: contextColor.buttonTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                gapH20,

                // Dua Home Button
                SizedBox(
                  width: double.infinity,
                  height: fiftySixPx,
                  child: ElevatedButton(
                    onPressed: () {
                      context.navigatorPush(const DuaHomePage());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: contextColor.primaryColor,
                      foregroundColor: contextColor.buttonTextColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(eightPx),
                      ),
                    ),
                    child: Text(
                      context.l10n.duaHomePage,
                      style: context.textTheme.titleMedium?.copyWith(
                        color: contextColor.buttonTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                gapH20,
                // Hadith Home Button
                SizedBox(
                  width: double.infinity,
                  height: fiftySixPx,
                  child: ElevatedButton(
                    onPressed: () {
                      context.navigatorPush(const HadithHomePage());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: contextColor.primaryColor,
                      foregroundColor: contextColor.buttonTextColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(eightPx),
                      ),
                    ),
                    child: Text(
                      context.l10n.hadithHomePage,
                      style: context.textTheme.titleMedium?.copyWith(
                        color: contextColor.buttonTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                gapH20,

                ElevatedButton(
                  onPressed: () => BookmarkBottomSheet.show(
                    context: context,
                    surahNumber: 1,
                    ayahNumber: 1,
                  ),
                  child: Text('Open Bottomsheet'),
                ),
                // Masayel Home Button
                SizedBox(
                  width: double.infinity,
                  height: fiftySixPx,
                  child: ElevatedButton(
                    onPressed: () {
                      context.navigatorPush(const MasayelHomePage());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: contextColor.primaryColor,
                      foregroundColor: contextColor.buttonTextColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(eightPx),
                      ),
                    ),
                    child: Text(
                      context.l10n.masayelHomePage,
                      style: context.textTheme.titleMedium?.copyWith(
                        color: contextColor.buttonTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                gapH20,
                // Quran Home Button
                SizedBox(
                  width: double.infinity,
                  height: fiftySixPx,
                  child: ElevatedButton(
                    onPressed: () {
                      context.navigatorPush(const QuranHomePage());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: contextColor.primaryColor,
                      foregroundColor: contextColor.buttonTextColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(eightPx),
                      ),
                    ),
                    child: Text(
                      'Quran Home Page',
                      style: context.textTheme.titleMedium?.copyWith(
                        color: contextColor.buttonTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                gapH20,

                SizedBox(
                  width: double.infinity,
                  height: fiftySixPx,
                  child: ElevatedButton(
                    onPressed: () {
                      context.navigatorPush(const NamesOfAllahPage());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: contextColor.primaryColor,
                      foregroundColor: contextColor.buttonTextColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(eightPx),
                      ),
                    ),
                    child: Text(
                      'NamesOfAllahPage',
                      style: context.textTheme.titleMedium?.copyWith(
                        color: contextColor.buttonTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                gapH20,

                // Zakat
                SubmitButton(
                  title: "Zakat Calculator",
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  onTap: () {
                    context.navigatorPush(const ZakatCalculatorPage());
                  },
                  buttonColor: AppColor.primaryColorLight100,
                  textColor: AppColor.primaryColorLight01,
                  buttonRadius: 8,
                ),
                gapH20,

                // Tiktik Task
                SubmitButton(
                  title: "Tiktik Task",
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  onTap: () {
                    context.navigatorPush(const TiktikTaskHomePage());
                  },
                  buttonColor: AppColor.primaryColorLight100,
                  textColor: AppColor.primaryColorLight01,
                  buttonRadius: 8,
                ),

                gapH20,
                InkWell(
                  onTap: () => showMessage(message: 'Hello from demo page!'),
                  child: Text(
                    "eta quran tree",
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                // Dua Card Example
                SizedBox(
                  width: double.infinity,
                  height: fiftySixPx,
                  child: ElevatedButton(
                    onPressed: () {
                      context.navigatorPush(
                        const HajjVideosPage(
                          topTitle: 'Hajj Videos',
                          liveTitle: 'Live',
                          videoTitle:
                              'Card widget that displays a video thumbnail and its title underneath.',
                          timerTitle: '52:25:00',
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: contextColor.primaryColor,
                      foregroundColor: contextColor.buttonTextColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(eightPx),
                      ),
                    ),
                    child: Text(
                      'Hajj Videos',
                      style: context.textTheme.titleMedium?.copyWith(
                        color: contextColor.buttonTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                gapH20,
                // Prayer Time Button
                SizedBox(
                  width: double.infinity,
                  height: fiftySixPx,
                  child: ElevatedButton(
                    onPressed: () {
                      context.navigatorPush(const PrayerTimePage());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: contextColor.primaryColor,
                      foregroundColor: contextColor.buttonTextColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(eightPx),
                      ),
                    ),
                    child: Text(
                      'Prayer Time',
                      style: context.textTheme.titleMedium?.copyWith(
                        color: contextColor.buttonTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                // gapH20,
                // SizedBox(
                //   width: double.infinity,
                //   height: fiftySixPx,
                //   child: ElevatedButton(
                //     onPressed: () {
                //       context.navigatorPush(
                // HajjVideosTwoPage(
                //   appBarTitle: 'Hajj Videos',
                //   subTitle: 'Live',
                //   videoTitle:
                //       'Card widget that displays a video thumbnail and its title underneath.',
                //   duration: '52:25:00',
                //   isLive: true,
                // ),
                //       );
                //     },
                //     style: ElevatedButton.styleFrom(
                //       backgroundColor: contextColor.primaryColor,
                //       foregroundColor: contextColor.buttonTextColor,
                //       shape: RoundedRectangleBorder(
                //         borderRadius: BorderRadius.circular(eightPx),
                //       ),
                //     ),
                //     child: Text(
                //       'Hajj Videos 2',
                //       style: context.textTheme.titleMedium?.copyWith(
                //         color: contextColor.buttonTextColor,
                //         fontWeight: FontWeight.w600,
                //       ),
                //     ),
                //   ),
                // ),
                gapH20,

                ContentCard.dua(
                  headerTitle: context.l10n.morningDua,
                  arabicText: 'بِسْمِ اللهِ الرَّحْمٰنِ الرَّحِيْمِ',
                  transliterationText: context.l10n.bismillahirRahmanirRaheem,
                  translationText: context.l10n.bismillahTranslation,
                  referenceText: context.l10n.quranReference,
                  note: context.l10n.forStartingTheDayWithBlessings,
                  showTranslation: true,
                  showTransliteration: true,
                  showReference: true,
                  showPlayAction: true,
                  showActions: true,
                  checkContainerTappable: true,
                  checkIcon: SvgPath.icRefresh,

                  backgroundColor: contextColor.primaryColor.withValues(
                    alpha: 0.1,
                  ),
                ),
                gapH20,
                // Hadith Card Example
                ContentCard.hadith(
                  headerTitle: context.l10n.sahihBukhari,
                  headerSubtitle: context.l10n.bookOfFaith,
                  hadithGrade: context.l10n.sahih,
                  hasithGradeBackgroundColor: contextColor.hadithSahihColor
                      .withValues(alpha: 0.2),
                  arabicText: 'إِنَّمَا الْأَعْمَالُ بِالنِّيَّاتِ',
                  narrator: context.l10n.narratedByUmar,
                  translationText: context.l10n.hadithTranslationExample,
                  hadithNote: context.l10n.thisIsNote,
                  hadithFooter: context.l10n.hadithFooterExample,
                  showTranslation: true,
                  showNarrator: true,
                  showFooter: true,
                  avatarData: 'UB',
                  checkContainerTappable: true,
                  backgroundColor: const Color.fromARGB(
                    255,
                    224,
                    16,
                    16,
                  ).withValues(alpha: 0.1),
                  onHeaderTrailingPressed: () {
                    // TODO: Handle hadith trailing pressed
                  },

                  menuIconSvg: SvgPath.icGoto,

                  onHeaderTrailingTextPressed: () {
                    // TODO: Handle hadith trailing text pressed
                  },
                ),
                gapH20,
                // Quran Card Example
                ContentCard.quran(
                  ayahNumber: 1,
                  arabicText: 'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
                  translationText:
                      'In the name of Allah, the Entirely Merciful, the Especially Merciful.',
                  isBookmarked: false,
                  isPinned: false,
                  isSajdah: false,
                  showArabicText: true,
                  showTranslation: true,
                  showActions: true,
                  showOptionsAction: true,
                  backgroundColor: contextColor.primaryColor.withValues(
                    alpha: 0.05,
                  ),
                  onHeaderTrailingPressed: () {
                    // TODO: Handle options pressed
                  },
                  onCopyPressed: () {
                    // TODO: Handle copy pressed
                  },
                  onBookmarkPressed: () {
                    // TODO: Handle bookmark pressed
                  },
                  onPlayPressed: () {
                    // TODO: Handle play pressed
                  },
                ),
                gapH20,
                // Quran Card Example - With Bookmark
                ContentCard.quran(
                  ayahNumber: 2,
                  arabicText: 'ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَٰلَمِينَ',
                  translationText:
                      '[All] praise is [due] to Allah, Lord of the worlds.',
                  isBookmarked: true,
                  isPinned: false,
                  showArabicText: true,
                  showTranslation: true,
                  showActions: false,
                  showOptionsAction: true,
                  onHeaderTrailingPressed: () {
                    // TODO: Handle options pressed
                  },
                ),
                gapH20,
                // Quran Card Example - With Pin & Sajdah
                ContentCard.quran(
                  ayahNumber: 206,
                  arabicText:
                      'إِنَّ ٱلَّذِينَ عِندَ رَبِّكَ لَا يَسْتَكْبِرُونَ عَنْ عِبَادَتِهِۦ وَيُسَبِّحُونَهُۥ وَلَهُۥ يَسْجُدُونَ',
                  translationText:
                      'Indeed, those who are near your Lord are not too proud to worship Him, and they glorify Him, and to Him they prostrate.',
                  note: 'This is a verse of prostration (Sajdah)',
                  isBookmarked: true,
                  isPinned: true,
                  isSajdah: true,
                  showArabicText: true,
                  showTranslation: true,
                  showNote: true,
                  showActions: false,
                  showOptionsAction: true,
                  backgroundColor: contextColor.primaryColor.withValues(
                    alpha: 0.08,
                  ),
                  onHeaderTrailingPressed: () {
                    // TODO: Handle options pressed
                  },
                ),
                gapH30,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
