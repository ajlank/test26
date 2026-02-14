import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/services/prayer_times_service.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/switches/app_switch/src/app_switch_theme.dart';
import 'package:one_ummah/shared/components/switches/app_switch/src/app_switch_widget.dart';

import 'package:one_ummah/features/prayer_time/data/datasources/location_search_data_source.dart';

import 'asr_method_page.dart';
import 'calculation_method_page.dart';
import 'high_latitude_page.dart';
import 'location_search_page.dart';
import 'manual_corrections_page.dart';

/// Main Prayer Settings page with all configuration options.
class PrayerSettingsPage extends StatefulWidget {
  const PrayerSettingsPage({super.key});

  @override
  State<PrayerSettingsPage> createState() => _PrayerSettingsPageState();
}

class _PrayerSettingsPageState extends State<PrayerSettingsPage> {
  late final PrayerTimesService _prayerTimesService;

  // Current settings state (loaded from service)
  String _currentLocation = 'Dhaka, Bangladesh';
  bool _autoDetectLocation = true;
  bool _appRecommended = true;
  String _calculationMethodId = 'mwl';
  String _calculationMethod = 'Muslim World League (MWL)';
  String _calculationAngles = 'Fajr: 18.0° / Isha\'a: 17.0°';
  String _asrMethodId = 'shafi';
  String _asrMethod = 'Shafi, Maliki, Hanbali';
  Map<PrayerType, int> _manualCorrections = {};
  String _manualCorrectionsDisplay = '(0, 0, 0, 0, 0, 0)';
  String _highLatitudeId = 'angle';
  String _highLatitude = 'Angle-based method';
  String _daylightSaving = 'Auto';
  int _imsakMinutes = 0;
  String _imsak = '0 minutes before Fajr';

  @override
  void initState() {
    super.initState();
    _prayerTimesService = locate<PrayerTimesService>();
    _loadCurrentSettings();
    // Listen for prayer times updates (which includes location changes)
    _prayerTimesService.prayerTimesNotifier.addListener(_onPrayerTimesUpdated);
  }

  @override
  void dispose() {
    _prayerTimesService.prayerTimesNotifier.removeListener(_onPrayerTimesUpdated);
    super.dispose();
  }

  void _onPrayerTimesUpdated() {
    // Update location when prayer times refresh (location name may have changed)
    final newLocation = _prayerTimesService.locationName;
    if (newLocation != _currentLocation && mounted) {
      setState(() {
        _currentLocation = newLocation;
      });
    }
  }

  void _loadCurrentSettings() {
    // Load current values from service
    _currentLocation = _prayerTimesService.locationName;
    _autoDetectLocation = _prayerTimesService.autoDetectLocation;
    _appRecommended = _prayerTimesService.useAppRecommended;

    // Calculation method
    _calculationMethodId = _prayerTimesService.calculationMethodId;
    final method = CalculationMethod.findById(_calculationMethodId);
    if (method != null) {
      _calculationMethod = method.name;
      _calculationAngles = method.anglesDisplay;
    }

    // Asr method
    _asrMethodId = _prayerTimesService.asrMethodId;
    _asrMethod = _asrMethodId == 'hanafi' ? 'Hanafi' : 'Shafi, Maliki, Hanbali';

    // Manual corrections
    _manualCorrections = Map.from(_prayerTimesService.manualCorrections);
    _manualCorrectionsDisplay = formatCorrectionsDisplay(_manualCorrections);

    // High latitude
    _highLatitudeId = _prayerTimesService.highLatitudeId;
    _highLatitude = HighLatitudeMethod.getNameById(_highLatitudeId);

    // DST
    _daylightSaving = _capitalizeFirst(_prayerTimesService.dstMode);

    // Imsak
    _imsakMinutes = _prayerTimesService.imsakMinutesBeforeFajr;
    _imsak =
        '$_imsakMinutes minute${_imsakMinutes == 1 ? '' : 's'} before Fajr';

    if (mounted) setState(() {});
  }

  String _capitalizeFirst(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  void _navigateToLocationSearch() async {
    final result = await Navigator.of(context).push<CityData>(
      MaterialPageRoute(builder: (context) => const LocationSearchPage()),
    );
    if (result != null && mounted) {
      await _prayerTimesService.updateLocation(
        result.latitude,
        result.longitude,
        result.fullName,
        countryIso: result.countryIso,
        utcOffsetMinutes: result.utcOffsetMinutes,
      );
      // Turn off auto-detect when custom location is selected
      if (_autoDetectLocation) {
        await _prayerTimesService.updateAutoDetectLocation(false);
      }
      setState(() {
        _currentLocation = result.fullName;
        _autoDetectLocation = false;
      });
    }
  }

  void _navigateToCalculationMethod() async {
    final result = await Navigator.of(context).push<Map<String, dynamic>>(
      MaterialPageRoute(
        builder: (context) =>
            CalculationMethodPage(initialMethodId: _calculationMethodId),
      ),
    );
    if (result != null && mounted) {
      final methodId = result['id'] as String;
      await _prayerTimesService.updateCalculationMethodById(methodId);
      setState(() {
        _calculationMethodId = methodId;
        _calculationMethod = result['name'] as String;
        _calculationAngles = result['angles'] as String;
      });
    }
  }

  void _navigateToAsrMethod() async {
    final result = await Navigator.of(context).push<Map<String, dynamic>>(
      MaterialPageRoute(
        builder: (context) => AsrMethodPage(initialMethodId: _asrMethodId),
      ),
    );
    if (result != null && mounted) {
      final methodId = result['id'] as String;
      await _prayerTimesService.updateAsrMethodById(methodId);
      setState(() {
        _asrMethodId = methodId;
        _asrMethod = result['name'] as String;
      });
    }
  }

  void _navigateToManualCorrections() async {
    final result = await Navigator.of(context).push<Map<PrayerType, int>>(
      MaterialPageRoute(
        builder: (context) =>
            ManualCorrectionsPage(initialCorrections: _manualCorrections),
      ),
    );
    if (result != null && mounted) {
      await _prayerTimesService.updateManualCorrections(result);
      setState(() {
        _manualCorrections = result;
        _manualCorrectionsDisplay = formatCorrectionsDisplay(result);
      });
    }
  }

  void _navigateToHighLatitude() async {
    final result = await Navigator.of(context).push<Map<String, dynamic>>(
      MaterialPageRoute(
        builder: (context) =>
            HighLatitudePage(initialMethodId: _highLatitudeId),
      ),
    );
    if (result != null && mounted) {
      final ruleId = result['id'] as String;
      await _prayerTimesService.updateHighLatitudeById(ruleId);
      setState(() {
        _highLatitudeId = ruleId;
        _highLatitude = result['name'] as String;
      });
    }
  }

  void _showDaylightSavingDialog() {
    showDialog(
      context: context,
      builder: (context) => _DaylightSavingDialog(
        initialValue: _daylightSaving,
        onSelect: (value) async {
          final mode = value.toLowerCase();
          await _prayerTimesService.updateDstMode(mode);
          setState(() => _daylightSaving = value);
        },
      ),
    );
  }

  void _showImsakDialog() {
    showDialog(
      context: context,
      builder: (context) => _ImsakDialog(
        initialMinutes: _imsakMinutes,
        onSelect: (minutes) async {
          await _prayerTimesService.updateImsakMinutes(minutes);
          setState(() {
            _imsakMinutes = minutes;
            _imsak = '$minutes minute${minutes == 1 ? '' : 's'} before Fajr';
          });
        },
      ),
    );
  }

  void _onAutoDetectChanged(bool value) async {
    await _prayerTimesService.updateAutoDetectLocation(value);
    setState(() => _autoDetectLocation = value);
  }

  void _onAppRecommendedChanged(bool value) async {
    await _prayerTimesService.updateUseAppRecommended(value);
    setState(() => _appRecommended = value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Prayer Settings'),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: twelvePx),
        children: [
          // Location Section
          _SectionLabel(title: 'Location'),
          gapH8,
          _SettingsCard(
            title: 'Location',
            subtitle: _currentLocation,
            onTap: _navigateToLocationSearch,
            showArrow: true,
          ),
          gapH8,
          _SettingsCardWithSwitch(
            title: 'Auto-detect Location',
            subtitle: 'Use device location for accurate prayer times',
            value: _autoDetectLocation,
            onChanged: _onAutoDetectChanged,
          ),

          gapH20Pixels,

          // Prayer Calculation Section
          _SectionLabel(title: 'Prayer Calculation'),
          gapH8,
          _CalculationMethodCard(
            isAppRecommended: _appRecommended,
            onToggle: _onAppRecommendedChanged,
            calculationMethod: _calculationMethod,
            calculationAngles: _calculationAngles,
            onMoreMethodsTap: _navigateToCalculationMethod,
          ),
          // Only show advanced settings when Fixed calculation is selected
          if (!_appRecommended) ...[
            gapH8,
            _SettingsCard(
              title: 'Asr Calculation Method',
              subtitle: _asrMethod,
              onTap: _navigateToAsrMethod,
              showArrow: true,
            ),
            gapH8,
            _SettingsCard(
              title: 'Manual Corrections',
              subtitle: _manualCorrectionsDisplay,
              onTap: _navigateToManualCorrections,
              showArrow: true,
            ),
            gapH8,
            _SettingsCard(
              title: 'High Latitude Adjustment',
              subtitle: _highLatitude,
              onTap: _navigateToHighLatitude,
              showArrow: true,
            ),
            gapH8,
            _SettingsCard(
              title: 'Daylight Saving Time',
              subtitle: _daylightSaving,
              onTap: _showDaylightSavingDialog,
              showArrow: true,
            ),
            gapH8,
            _SettingsCard(
              title: 'Imsak',
              subtitle: _imsak,
              onTap: _showImsakDialog,
              showArrow: true,
            ),
          ],
          gapH20Pixels,
        ],
      ),
    );
  }
}

/// Section label widget
class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final theme = Theme.of(context);

    return Text(
      title,
      style: theme.textTheme.bodySmall?.copyWith(
        fontSize: context.bodySmallFontSize,
        fontWeight: FontWeight.w600,
        color: themeColor.primaryColor,
      ),
    );
  }
}

/// Individual settings card with navigation arrow
class _SettingsCard extends StatelessWidget {
  const _SettingsCard({
    required this.title,
    this.subtitle,
    this.onTap,
    this.showArrow = false,
  });

  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final theme = Theme.of(context);

    return Material(
      color: themeColor.cardBgColor,
      borderRadius: radius12,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius12,
        child: Container(
          padding: padding16,
          decoration: BoxDecoration(
            borderRadius: radius12,
            border: Border.all(color: themeColor.borderColor),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: context.bodyMediumFontSize,
                        fontWeight: FontWeight.w500,
                        color: themeColor.titleColor,
                      ),
                    ),
                    if (subtitle != null) ...[
                      gapH4,
                      Text(
                        subtitle!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: context.bodySmallFontSize,
                          color: themeColor.subTitleColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (showArrow)
                Icon(
                  Icons.chevron_right_rounded,
                  color: themeColor.subTitleColor,
                  size: twentyFourPx,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Individual settings card with switch toggle
class _SettingsCardWithSwitch extends StatelessWidget {
  const _SettingsCardWithSwitch({
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final theme = Theme.of(context);

    return Container(
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
        border: Border.all(color: themeColor.borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: context.bodyMediumFontSize,
                    fontWeight: FontWeight.w500,
                    color: themeColor.titleColor,
                  ),
                ),
                if (subtitle != null) ...[
                  gapH4,
                  Text(
                    subtitle!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontSize: context.bodySmallFontSize,
                      color: themeColor.subTitleColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
          gapW12,
          AppSwitch(
            key: ValueKey(value),
            initialValue: value,
            onChanged: onChanged,
            switchTheme: AppSwitchTheme(
              activeTrackColor: theme.primaryColor.withValues(alpha: 0.3),
              activeThumbColor: theme.primaryColor,
              inactiveThumbColor: theme.textTheme.bodyMedium?.color?.withValues(
                alpha: 0.5,
              ),
              inactiveTrackColor: theme.textTheme.bodyMedium?.color?.withValues(
                alpha: 0.2,
              ),
              trackOutlineWidth: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// Calculation method card with toggle between App recommended and Fixed calculation
class _CalculationMethodCard extends StatelessWidget {
  const _CalculationMethodCard({
    required this.isAppRecommended,
    required this.onToggle,
    required this.calculationMethod,
    required this.calculationAngles,
    required this.onMoreMethodsTap,
  });

  final bool isAppRecommended;
  final ValueChanged<bool> onToggle;
  final String calculationMethod;
  final String calculationAngles;
  final VoidCallback onMoreMethodsTap;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final theme = Theme.of(context);

    return Container(
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
        border: Border.all(color: themeColor.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          isAppRecommended
                              ? 'App recommended'
                              : 'Fixed calculation',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontSize: context.bodyMediumFontSize,
                            fontWeight: FontWeight.w500,
                            color: themeColor.titleColor,
                          ),
                        ),
                        if (!isAppRecommended) ...[
                          gapW8,
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: twelvePx,
                              vertical: twoPx,
                            ),
                            decoration: BoxDecoration(
                              color: themeColor.primaryColor.withValues(
                                alpha: 0.1,
                              ),
                              borderRadius: radius4,
                            ),
                            child: Text(
                              'Advanced',
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontSize: context.labelExtraSmallFontSize,
                                fontWeight: FontWeight.w500,
                                color: themeColor.primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    gapH4,
                    Text(
                      isAppRecommended
                          ? 'Get prayer times using nearby mosque or method based on your location'
                          : 'Prayer times calculated using fixed angles, not based on location',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: context.bodySmallFontSize,
                        color: themeColor.subTitleColor,
                      ),
                    ),
                  ],
                ),
              ),
              gapW12,
              AppSwitch(
                initialValue: isAppRecommended,
                onChanged: onToggle,
                switchTheme: AppSwitchTheme(
                  activeTrackColor: theme.primaryColor.withValues(alpha: 0.3),
                  activeThumbColor: theme.primaryColor,
                  inactiveThumbColor: theme.textTheme.bodyMedium?.color
                      ?.withValues(alpha: 0.5),
                  inactiveTrackColor: theme.textTheme.bodyMedium?.color
                      ?.withValues(alpha: 0.2),
                  trackOutlineWidth: 1.5,
                ),
              ),
            ],
          ),
          gapH12,
          // Method preview card
          Container(
            padding: padding12,
            decoration: BoxDecoration(
              color: themeColor.primaryColor.withValues(alpha: 0.08),
              borderRadius: radius10,
              border: Border.all(
                color: themeColor.primaryColor.withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: twelvePx,
                          vertical: fourPx,
                        ),
                        decoration: BoxDecoration(
                          color: themeColor.cardBgColor,
                          borderRadius: radius4,
                        ),
                        child: Text(
                          calculationAngles,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontSize: context.labelExtraSmallFontSize,
                            color: themeColor.subTitleColor,
                          ),
                        ),
                      ),
                      gapH8,
                      Text(
                        calculationMethod,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: context.bodyMediumFontSize,
                          fontWeight: FontWeight.w500,
                          color: themeColor.titleColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: twentyFourPx,
                  height: twentyFourPx,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: themeColor.primaryColor,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size: sixteenPx,
                  ),
                ),
              ],
            ),
          ),
          // More Calculation Methods button (only when Fixed calculation)
          if (!isAppRecommended) ...[
            gapH8,
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onMoreMethodsTap,
                borderRadius: radius10,
                child: Container(
                  padding: padding12,
                  decoration: BoxDecoration(
                    color: themeColor.cardBgColor,
                    borderRadius: radius10,
                    border: Border.all(color: themeColor.borderColor),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'More Calculation Methods',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: context.bodyMediumFontSize,
                          fontWeight: FontWeight.w500,
                          color: themeColor.titleColor,
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: themeColor.subTitleColor,
                        size: twentyFourPx,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Dialog for selecting Imsak minutes
class _ImsakDialog extends StatefulWidget {
  const _ImsakDialog({required this.initialMinutes, required this.onSelect});

  final int initialMinutes;
  final ValueChanged<int> onSelect;

  @override
  State<_ImsakDialog> createState() => _ImsakDialogState();
}

class _ImsakDialogState extends State<_ImsakDialog> {
  late int _selectedMinutes;

  @override
  void initState() {
    super.initState();
    _selectedMinutes = widget.initialMinutes;
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final theme = Theme.of(context);

    return AlertDialog(
      title: Text(
        'Imsak',
        style: theme.textTheme.titleMedium?.copyWith(
          fontSize: context.titleMediumFontSize,
          fontWeight: FontWeight.w600,
          color: themeColor.titleColor,
        ),
      ),
      contentPadding: const EdgeInsets.only(top: twelvePx),
      content: SizedBox(
        width: double.maxFinite,
        child: RadioGroup<int>(
          groupValue: _selectedMinutes,
          onChanged: (value) {
            if (value != null) {
              setState(() => _selectedMinutes = value);
              widget.onSelect(value);
              Navigator.of(context).pop();
            }
          },
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: 15, // 0 to 14 minutes
            itemBuilder: (context, index) {
              return ListTile(
                leading: Radio<int>(
                  value: index,
                  activeColor: themeColor.primaryColor,
                ),
                title: Text(
                  '$index minute${index == 1 ? '' : 's'}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: context.bodyMediumFontSize,
                    color: themeColor.titleColor,
                  ),
                ),
                onTap: () {
                  setState(() => _selectedMinutes = index);
                  widget.onSelect(index);
                  Navigator.of(context).pop();
                },
                contentPadding: const EdgeInsets.symmetric(horizontal: twelvePx),
                dense: true,
                visualDensity: VisualDensity.compact,
              );
            },
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            'Cancel',
            style: TextStyle(color: themeColor.primaryColor),
          ),
        ),
      ],
    );
  }
}

/// Dialog for selecting Daylight Saving Time option
class _DaylightSavingDialog extends StatefulWidget {
  const _DaylightSavingDialog({
    required this.initialValue,
    required this.onSelect,
  });

  final String initialValue;
  final ValueChanged<String> onSelect;

  @override
  State<_DaylightSavingDialog> createState() => _DaylightSavingDialogState();
}

class _DaylightSavingDialogState extends State<_DaylightSavingDialog> {
  late String _selectedValue;

  static const List<_DaylightSavingOption> _options = [
    _DaylightSavingOption(id: 'Auto', title: 'Auto'),
    _DaylightSavingOption(id: 'On', title: 'On'),
    _DaylightSavingOption(id: 'Off', title: 'Off'),
  ];

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final theme = Theme.of(context);

    return AlertDialog(
      title: Text(
        'Daylight Saving Time',
        style: theme.textTheme.titleMedium?.copyWith(
          fontSize: context.titleMediumFontSize,
          fontWeight: FontWeight.w600,
          color: themeColor.titleColor,
        ),
      ),
      contentPadding: const EdgeInsets.only(top: twelvePx),
      content: SizedBox(
        width: double.maxFinite,
        child: RadioGroup<String>(
          groupValue: _selectedValue,
          onChanged: (value) {
            if (value != null) {
              setState(() => _selectedValue = value);
              widget.onSelect(value);
              Navigator.of(context).pop();
            }
          },
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: _options.length,
            itemBuilder: (context, index) {
              final option = _options[index];
              return ListTile(
                leading: Radio<String>(
                  value: option.id,
                  activeColor: themeColor.primaryColor,
                ),
                title: Text(
                  option.title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: context.bodyMediumFontSize,
                    color: themeColor.titleColor,
                  ),
                ),
                onTap: () {
                  setState(() => _selectedValue = option.id);
                  widget.onSelect(option.id);
                  Navigator.of(context).pop();
                },
                contentPadding: const EdgeInsets.symmetric(horizontal: twelvePx),
                dense: true,
                visualDensity: VisualDensity.compact,
              );
            },
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            'Cancel',
            style: TextStyle(color: themeColor.primaryColor),
          ),
        ),
      ],
    );
  }
}

class _DaylightSavingOption {
  const _DaylightSavingOption({required this.id, required this.title});
  final String id;
  final String title;
}
