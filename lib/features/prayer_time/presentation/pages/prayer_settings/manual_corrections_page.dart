import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

/// Page for manually adjusting prayer time corrections.
class ManualCorrectionsPage extends StatefulWidget {
  const ManualCorrectionsPage({super.key, this.initialCorrections});

  /// Initial correction values for each prayer type
  final Map<PrayerType, int>? initialCorrections;

  @override
  State<ManualCorrectionsPage> createState() => _ManualCorrectionsPageState();
}

class _ManualCorrectionsPageState extends State<ManualCorrectionsPage> {
  // Correction values in minutes (-30 to +30)
  late int _fajrCorrection;
  late int _sunriseCorrection;
  late int _dhuhrCorrection;
  late int _asrCorrection;
  late int _maghribCorrection;
  late int _ishaCorrection;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialCorrections;
    _fajrCorrection = initial?[PrayerType.fajr] ?? 0;
    _sunriseCorrection = initial?[PrayerType.sunrise] ?? 0;
    _dhuhrCorrection = initial?[PrayerType.dhuhr] ?? 0;
    _asrCorrection = initial?[PrayerType.asr] ?? 0;
    _maghribCorrection = initial?[PrayerType.maghrib] ?? 0;
    _ishaCorrection = initial?[PrayerType.isha] ?? 0;
  }

  /// Format corrections as display string
  String get correctionsDisplayString =>
      '($_fajrCorrection, $_sunriseCorrection, $_dhuhrCorrection, '
      '$_asrCorrection, $_maghribCorrection, $_ishaCorrection)';

  /// Get corrections as a Map for returning
  Map<PrayerType, int> get _correctionsMap => {
    PrayerType.fajr: _fajrCorrection,
    PrayerType.sunrise: _sunriseCorrection,
    PrayerType.dhuhr: _dhuhrCorrection,
    PrayerType.asr: _asrCorrection,
    PrayerType.maghrib: _maghribCorrection,
    PrayerType.isha: _ishaCorrection,
  };

  void _saveAndPop() {
    Navigator.of(context).pop(_correctionsMap);
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Manual Corrections',
        actions: [
          TextButton(
            onPressed: _saveAndPop,
            child: Text(
              'Save',
              style: TextStyle(
                color: themeColor.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: twelvePx),
        children: [
          _buildInfoCard(context, themeColor),
          gapH16,
          _buildCorrectionsCard(context, themeColor),
        ],
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, AppThemeColor themeColor) {
    final theme = Theme.of(context);

    return Container(
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.primaryColor.withValues(alpha: 0.08),
        borderRadius: radius12,
        border: Border.all(
          color: themeColor.primaryColor.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: themeColor.primaryColor,
            size: twentyPx,
          ),
          gapW12,
          Expanded(
            child: Text(
              'Adjust prayer times by adding or subtracting minutes. '
              'Use this if your local mosque times differ slightly from calculated times.',
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: context.bodySmallFontSize,
                color: themeColor.titleColor,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCorrectionsCard(BuildContext context, AppThemeColor themeColor) {
    return Container(
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
        border: Border.all(color: themeColor.borderColor),
      ),
      child: Column(
        children: [
          _CorrectionItem(
            title: 'Fajr',
            value: _fajrCorrection,
            onChanged: (v) => setState(() => _fajrCorrection = v),
          ),
          _buildDivider(themeColor),
          _CorrectionItem(
            title: 'Sunrise',
            value: _sunriseCorrection,
            onChanged: (v) => setState(() => _sunriseCorrection = v),
          ),
          _buildDivider(themeColor),
          _CorrectionItem(
            title: 'Dhuhr',
            value: _dhuhrCorrection,
            onChanged: (v) => setState(() => _dhuhrCorrection = v),
          ),
          _buildDivider(themeColor),
          _CorrectionItem(
            title: 'Asr',
            value: _asrCorrection,
            onChanged: (v) => setState(() => _asrCorrection = v),
          ),
          _buildDivider(themeColor),
          _CorrectionItem(
            title: 'Maghrib',
            value: _maghribCorrection,
            onChanged: (v) => setState(() => _maghribCorrection = v),
          ),
          _buildDivider(themeColor),
          _CorrectionItem(
            title: 'Isha',
            value: _ishaCorrection,
            onChanged: (v) => setState(() => _ishaCorrection = v),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(AppThemeColor themeColor) {
    return Divider(
      height: onePx,
      color: themeColor.borderColor,
      indent: sixteenPx,
      endIndent: sixteenPx,
    );
  }
}

class _CorrectionItem extends StatelessWidget {
  const _CorrectionItem({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final theme = Theme.of(context);

    return Padding(
      padding: paddingH12V12,
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: context.bodyMediumFontSize,
                fontWeight: FontWeight.w500,
                color: themeColor.titleColor,
              ),
            ),
          ),
          _AdjustButton(
            icon: Icons.remove_rounded,
            onTap: value > -30 ? () => onChanged(value - 1) : null,
          ),
          gapW12,
          SizedBox(
            width: fiftyPx,
            child: Text(
              '${value >= 0 ? '+' : ''}$value min',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: context.bodySmallFontSize,
                fontWeight: FontWeight.w600,
                color: value == 0
                    ? themeColor.subTitleColor
                    : themeColor.primaryColor,
              ),
            ),
          ),
          gapW12,
          _AdjustButton(
            icon: Icons.add_rounded,
            onTap: value < 30 ? () => onChanged(value + 1) : null,
          ),
        ],
      ),
    );
  }
}

class _AdjustButton extends StatelessWidget {
  const _AdjustButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final isEnabled = onTap != null;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: thirtyTwoPx,
        height: thirtyTwoPx,
        decoration: BoxDecoration(
          color: isEnabled
              ? themeColor.primaryColor.withValues(alpha: 0.1)
              : themeColor.borderColor.withValues(alpha: 0.5),
          borderRadius: radius8,
        ),
        child: Icon(
          icon,
          size: twentyPx,
          color: isEnabled
              ? themeColor.primaryColor
              : themeColor.subTitleColor.withValues(alpha: 0.5),
        ),
      ),
    );
  }
}

/// Helper to format corrections map to display string
String formatCorrectionsDisplay(Map<PrayerType, int> corrections) {
  return '(${corrections[PrayerType.fajr] ?? 0}, '
      '${corrections[PrayerType.sunrise] ?? 0}, '
      '${corrections[PrayerType.dhuhr] ?? 0}, '
      '${corrections[PrayerType.asr] ?? 0}, '
      '${corrections[PrayerType.maghrib] ?? 0}, '
      '${corrections[PrayerType.isha] ?? 0})';
}
