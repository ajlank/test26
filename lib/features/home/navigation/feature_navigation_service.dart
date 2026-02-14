import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/calendar/presentation/pages/islamic_calendar_page.dart';
import 'package:one_ummah/features/dua/dua_home/presentation/pages/dua_home_page.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/pages/hadith_home_page.dart';
import 'package:one_ummah/features/names_of_allah/presentation/pages/names_of_allah_page.dart';
import 'package:one_ummah/features/qiblah/presentation/pages/qiblah_compass_page.dart';
import 'package:one_ummah/features/quran/quran_home/presentation/pages/quran_home_page.dart';
import 'package:one_ummah/features/ramadan/presentation/pages/ramadan_page.dart';
import 'package:one_ummah/features/prayer_time/presentation/pages/prayer_time_page.dart';
import 'package:one_ummah/features/tasbih/presentation/pages/tasbih_categories_page.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/pages/zakat_calculator_page.dart';
import 'package:one_ummah/features/aamal/checklist_home/presentation/pages/aamal_home_page.dart';
import 'package:one_ummah/features/inspiration/presentation/pages/inspiration_page.dart';
import 'package:one_ummah/features/journal/presentation/pages/journal_router_page.dart';
import 'package:one_ummah/features/tiktik_task/presentation/pages/tiktik_task_home_page.dart';
import 'package:one_ummah/features/journey/presentation/pages/journey_page.dart';

/// Abstract service for handling feature navigation from home screen
abstract class FeatureNavigationService {
  void navigateToQuran(BuildContext context);
  void navigateToHadith(BuildContext context);
  void navigateToDua(BuildContext context);
  void navigateToQiblah(BuildContext context);
  void navigateToSalahTime(BuildContext context);
  void navigateToNamesOfAllah(BuildContext context);
  void navigateToZakat(BuildContext context);
  void navigateToRamadan(BuildContext context);
  void navigateToTasbih(BuildContext context);
  void navigateToCalendar(BuildContext context);
  void navigateToAamal(BuildContext context);
  void navigateToInspiration(BuildContext context);
  void navigateToJournal(BuildContext context);
    void navigateToTiktikTask(BuildContext context);
  void navigateToJourney(BuildContext context);
}

/// Implementation of feature navigation service
class FeatureNavigationServiceImpl implements FeatureNavigationService {
  const FeatureNavigationServiceImpl();

  @override
  void navigateToQuran(BuildContext context) {
    context.navigatorPush(const QuranHomePage());
  }

  @override
  void navigateToHadith(BuildContext context) {
    context.navigatorPush(const HadithHomePage());
  }

  @override
  void navigateToDua(BuildContext context) {
    context.navigatorPush(const DuaHomePage());
  }

  @override
  void navigateToQiblah(BuildContext context) {
    context.navigatorPush(const QiblahCompassPage());
  }

  @override
  void navigateToSalahTime(BuildContext context) {
    context.navigatorPush(const PrayerTimePage());
  }

  @override
  void navigateToNamesOfAllah(BuildContext context) {
    context.navigatorPush(const NamesOfAllahPage());
  }

  @override
  void navigateToZakat(BuildContext context) {
    context.navigatorPush(const ZakatCalculatorPage());
  }

  @override
  void navigateToRamadan(BuildContext context) {
    context.navigatorPush(const RamadanPage());
  }

  @override
  void navigateToTasbih(BuildContext context) {
    context.navigatorPush(const TasbihCategoriesPage());
  }

  @override
  void navigateToCalendar(BuildContext context) {
    context.navigatorPush(const IslamicCalendarPage());
  }

  @override
  void navigateToAamal(BuildContext context) {
    context.navigatorPush(const AamalHomePage());
  }

  @override
  void navigateToInspiration(BuildContext context) {
    context.navigatorPush(const InspirationPage());
  }

  @override
  void navigateToJournal(BuildContext context) {
    context.navigatorPush(const JournalRouterPage());
  }

  @override
  void navigateToTiktikTask(BuildContext context) {
    context.navigatorPush(const TiktikTaskHomePage());
  }

  @override
  void navigateToJourney(BuildContext context) {
    context.navigatorPush(const JourneyPage());
  }
}
