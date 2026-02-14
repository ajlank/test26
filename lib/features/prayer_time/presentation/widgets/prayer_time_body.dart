import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/formatters/time_formatter.dart';
import 'package:one_ummah/features/prayer_time/data/datasources/location_search_data_source.dart';
import 'package:one_ummah/features/prayer_time/domain/entities/prayer_alarm_settings.dart';
import 'package:one_ummah/features/prayer_time/presentation/pages/prayer_settings/location_search_page.dart';
import 'package:one_ummah/features/prayer_time/presentation/pages/prayer_settings/prayer_settings_page.dart';
import 'package:one_ummah/features/prayer_time/presentation/presenter/prayer_time_presenter.dart';
import 'package:one_ummah/features/prayer_time/presentation/widgets/current_prayer_status_card.dart';
import 'package:one_ummah/features/prayer_time/presentation/widgets/imsak_sunrise_row.dart';
import 'package:one_ummah/features/prayer_time/presentation/widgets/sehri_iftar_row.dart';
import 'package:one_ummah/features/prayer_time/presentation/widgets/location_calculation_row.dart';
import 'package:one_ummah/features/prayer_time/presentation/widgets/prayer_notification_settings_bottom_sheet.dart';
import 'package:one_ummah/features/prayer_time/presentation/widgets/prayer_time_list_item.dart';
import 'package:one_ummah/features/prayer_time/presentation/widgets/salat_progress_report.dart';
import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/external_libs/custom_library/submit_button.dart';

class PrayerTimeBody extends StatelessWidget {
  final PrayerTimePresenter presenter;

  const PrayerTimeBody({super.key, required this.presenter});

  void _openPrayerSettings(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const PrayerSettingsPage()));
  }

  Future<void> _openLocationSearch(BuildContext context) async {
    final result = await Navigator.of(context).push<CityData>(
      MaterialPageRoute(builder: (context) => const LocationSearchPage()),
    );
    if (result != null) {
      await presenter.updateLocation(
        latitude: result.latitude,
        longitude: result.longitude,
        name: result.fullName,
        countryIso: result.countryIso,
      );
    }
  }

  String _formatCountdown(BuildContext context, Duration duration) {
    final l10n = AppLocalizations.of(context)!;
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return l10n.countdownHoursMinutes(hours, minutes);
    }
    return l10n.countdownMinutesSeconds(minutes, seconds);
  }

  String _getTimeUntilPrayer(BuildContext context, DateTime prayerTime) {
    final l10n = AppLocalizations.of(context)!;
    // Use location time for accurate countdown calculation
    final now = presenter.currentLocationTime;
    final diff = prayerTime.difference(now);
    if (diff.isNegative) return '';

    final hours = diff.inHours;
    final minutes = diff.inMinutes.remainder(60);
    final time =
        '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}';

    return '$time ${l10n.remaining}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = presenter.currentUiState;
    final prayerTimes = state.prayerTimes;
    final trackerSummary = state.trackerSummary;

    final completedCount = trackerSummary?.completedCount ?? 0;
    final currentPrayerEntity = prayerTimes?.currentPrayerEntity;
    final nextPrayerEntity = prayerTimes?.nextPrayerEntity;

    return SingleChildScrollView(
      padding: paddingH12,
      child: Column(
        children: [
          gapH8,
          LocationCalculationRow(
            countryIso: state.countryIso,
            cityName: state.locationName,
            calculationMethod: state.calculationMethod,
            onLocationTap: () => _openLocationSearch(context),
            onCalculationTap: () => _openPrayerSettings(context),
          ),
          gapH8,
          CurrentPrayerStatusCard(
            prayerName: currentPrayerEntity?.name ?? '-',
            prayerTime: currentPrayerEntity != null
                ? TimeFormatter.formatTime(currentPrayerEntity.time)
                : '-',
            nextPrayer: nextPrayerEntity?.name ?? '-',
            countdown: _formatCountdown(context, state.remainingTime),
            completedPrayers: completedCount,
            totalPrayers: 5,
          ),
          gapH8,
          ImsakSunriseRow(
            imsakTime: prayerTimes != null
                ? prayerTimes.formattedSuhoorTime
                : '-',
            sunriseTime: prayerTimes != null
                ? TimeFormatter.formatTime(prayerTimes.sunrise.time)
                : '-',
          ),
          gapH10,
          SehriIftarRow(
            sehriTime: prayerTimes != null
                ? prayerTimes.formattedSuhoorTime
                : '-',
            iftarTime: prayerTimes != null
                ? prayerTimes.formattedIftarTime
                : '-',
          ),
          gapH10,
          if (prayerTimes != null) ...[
            _buildPrayerListItem(
              context: context,
              prayerType: PrayerType.fajr,
              prayerName: l10n.fajr,
              prayerTime: prayerTimes.fajr.time,
              trackerSummary: trackerSummary,
              nextPrayerType: nextPrayerEntity?.type,
            ),
            gapH10,
            _buildPrayerListItem(
              context: context,
              prayerType: PrayerType.dhuhr,
              prayerName: l10n.dhuhr,
              prayerTime: prayerTimes.dhuhr.time,
              trackerSummary: trackerSummary,
              nextPrayerType: nextPrayerEntity?.type,
            ),
            gapH10,
            _buildPrayerListItem(
              context: context,
              prayerType: PrayerType.asr,
              prayerName: l10n.asr,
              prayerTime: prayerTimes.asr.time,
              trackerSummary: trackerSummary,
              nextPrayerType: nextPrayerEntity?.type,
            ),
            gapH10,
            _buildPrayerListItem(
              context: context,
              prayerType: PrayerType.maghrib,
              prayerName: l10n.maghrib,
              prayerTime: prayerTimes.maghrib.time,
              trackerSummary: trackerSummary,
              nextPrayerType: nextPrayerEntity?.type,
            ),
            gapH10,
            _buildPrayerListItem(
              context: context,
              prayerType: PrayerType.isha,
              prayerName: l10n.isha,
              prayerTime: prayerTimes.isha.time,
              trackerSummary: trackerSummary,
              nextPrayerType: nextPrayerEntity?.type,
            ),
          ],
          gapH10,
          Center(
            child: IntrinsicWidth(
              child: presenter.areAllMarkablePrayersCompleted()
                  ? SubmitButton(
                      title: l10n.unmarkAllAsPrayed,
                      buttonColor: Theme.of(context).colorScheme.error,
                      textColor: AppColor.white,
                      buttonHeight: 30,
                      fontSize: 12,
                      onTap: () => presenter.unmarkAllAsPrayed(),
                    )
                  : SubmitButton(
                      title: l10n.markAllAsPrayed,
                      buttonColor: Theme.of(context).colorScheme.primary,
                      textColor: AppColor.white,
                      buttonHeight: 30,
                      fontSize: 12,
                      onTap: () => presenter.markAllAsPrayed(),
                    ),
            ),
          ),
          gapH16,
          SalatProgressReport(
            weeklyProgress: state.weeklyProgress,
            monthlyProgress: state.monthlyProgress,
            selectedDate: state.selectedDate,
            selectedTabIndex: state.progressTabIndex,
            onTabSelected: presenter.setProgressTabIndex,
            onPreviousNavigation: state.progressTabIndex == 0
                ? presenter.goToPreviousWeek
                : presenter.goToPreviousMonth,
            onNextNavigation: state.progressTabIndex == 0
                ? presenter.goToNextWeek
                : presenter.goToNextMonth,
          ),
          gapH75,
        ],
      ),
    );
  }

  Widget _buildPrayerListItem({
    required BuildContext context,
    required PrayerType prayerType,
    required String prayerName,
    required DateTime prayerTime,
    required DailyTrackerSummary? trackerSummary,
    required PrayerType? nextPrayerType,
  }) {
    final state = presenter.currentUiState;
    final isCompleted = trackerSummary?.isCompleted(prayerType) ?? false;
    final isNextPrayer = nextPrayerType == prayerType;
    final timeUntil = isNextPrayer
        ? _getTimeUntilPrayer(context, prayerTime)
        : null;
    final isAlarmOn = state.isAlarmEnabled(prayerType);

    // Check if this prayer can be marked
    // Use location time for accurate comparison with prayer times
    final now = presenter.currentLocationTime;
    final selectedDate = state.selectedDate;
    final isToday =
        selectedDate.year == now.year &&
        selectedDate.month == now.month &&
        selectedDate.day == now.day;
    final isPastDate = selectedDate.isBefore(
      DateTime(now.year, now.month, now.day),
    );

    // Can mark if: past date, or today and prayer time has passed
    final canMark = isPastDate || (isToday && now.isAfter(prayerTime));

    return PrayerTimeListItem(
      prayerName: prayerName,
      prayerTime: TimeFormatter.formatTime(
        prayerTime,
      ).toLocalizedNumber(context),
      isCompleted: isCompleted,
      isAlarmOn: isAlarmOn,
      isEnabled: canMark,
      timeUntilStart: timeUntil,
      onCheckboxTap: () => presenter.togglePrayerCompletion(prayerType),
      onAlarmTap: () => _handleAlarmTap(context, prayerType),
    );
  }

  Future<void> _handleAlarmTap(
    BuildContext context,
    PrayerType prayerType,
  ) async {
    // Check notification permission first
    final isAllowed = await presenter.isNotificationAllowed();

    if (!isAllowed) {
      // Request permission
      final granted = await presenter.requestNotificationPermission();
      if (!granted) {
        // User denied permission, show a snackbar
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Notification permission is required for prayer alarms',
              ),
              duration: Duration(seconds: 3),
            ),
          );
        }
        return;
      }
    }

    // Get current settings for this prayer
    final currentSettings = presenter.getAlarmSettings(prayerType);

    // Show the settings bottom sheet
    if (context.mounted) {
      await PrayerNotificationSettingsBottomSheet.show(
        context: context,
        prayerType: prayerType,
        initialSettings: currentSettings,
        onSave: (PrayerAlarmSettings settings) {
          presenter.saveAlarmSettings(settings);
        },
      );
    }
  }
}
