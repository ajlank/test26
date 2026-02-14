import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/features/prayer_time/presentation/pages/prayer_settings/prayer_settings_page.dart';
import 'package:one_ummah/features/prayer_time/presentation/presenter/prayer_time_presenter.dart';
import 'package:one_ummah/features/prayer_time/presentation/widgets/prayer_time_body.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

class PrayerTimePage extends StatefulWidget {
  const PrayerTimePage({super.key});

  @override
  State<PrayerTimePage> createState() => _PrayerTimePageState();
}

class _PrayerTimePageState extends State<PrayerTimePage> {
  late final PrayerTimePresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = loadPresenter(locate<PrayerTimePresenter>());
    _presenter.resetToToday();
  }

  void _openPrayerSettings(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => const PrayerSettingsPage()));
  }

  String _formatDate(BuildContext context, DateTime date) {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final isToday = date.year == now.year && date.month == now.month && date.day == now.day;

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

    if (isToday) {
      return l10n.todayWithDate(date.day, months[date.month - 1]);
    }
    return l10n.dateWithMonth(date.day, months[date.month - 1]);
  }

  String _getHijriDate(BuildContext context, DateTime date) {
    final l10n = AppLocalizations.of(context)!;
    final jd = _gregorianToJulian(date.year, date.month, date.day);
    final hijri = _julianToHijri(jd);
    final monthNames = [
      l10n.muharram,
      l10n.safar,
      l10n.rabiAlAwwal,
      l10n.rabiAlThani,
      l10n.jumadaAlAwwal,
      l10n.jumadaAlThani,
      l10n.rajab,
      l10n.shaban,
      l10n.ramadan,
      l10n.shawwal,
      l10n.dhuAlQidah,
      l10n.dhuAlHijjah,
    ];
    return l10n.hijriDateFull(hijri['day']!, monthNames[hijri['month']! - 1], hijri['year']!);
  }

  int _gregorianToJulian(int year, int month, int day) {
    if (month <= 2) {
      year -= 1;
      month += 12;
    }
    final a = (year / 100).floor();
    final b = 2 - a + (a / 4).floor();
    return (365.25 * (year + 4716)).floor() + (30.6001 * (month + 1)).floor() + day + b - 1524;
  }

  Map<String, int> _julianToHijri(int jd) {
    final l = jd - 1948440 + 10632;
    final n = ((l - 1) / 10631).floor();
    final l2 = l - 10631 * n + 354;
    final j =
        ((10985 - l2) / 5316).floor() * ((50 * l2 / 17719).floor()) + (l2 / 5670).floor() * ((43 * l2 / 15238).floor());
    final l3 =
        l2 - ((30 - j) / 15).floor() * ((17719 * j / 50).floor()) - (j / 16).floor() * ((15238 * j / 43).floor()) + 29;
    final month = (24 * l3 / 709).floor();
    final day = l3 - (709 * month / 24).floor();
    final year = 30 * n + j - 30;
    return {'year': year, 'month': month, 'day': day};
  }

  @override
  Widget build(BuildContext context) {
    return PresentableWidgetBuilder<PrayerTimePresenter>(
      presenter: _presenter,
      builder: () {
        final state = _presenter.currentUiState;

        return Scaffold(
          appBar: CustomAppBar(
            title: _formatDate(context, state.selectedDate),
            titleStyle: TextStyle(fontSize: context.bodyMediumFontSize, fontWeight: FontWeight.w600),
            subTitle: _getHijriDate(context, state.selectedDate),
            actions: [
              IconButton(onPressed: _presenter.goToPreviousDay, icon: const Icon(Icons.chevron_left, size: 28)),
              IconButton(onPressed: _presenter.goToNextDay, icon: const Icon(Icons.chevron_right, size: 28)),
              IconButton(
                onPressed: () => _openPrayerSettings(context),
                icon: const Icon(Icons.settings_outlined, size: 24),
              ),
            ],
          ),
          body: state.isLoading
              ? const Center(child: CircularProgressIndicator())
              : PrayerTimeBody(presenter: _presenter),
        );
      },
    );
  }
}
