import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/qiblah/domain/entities/qiblah_direction.dart';
import 'package:one_ummah/features/qiblah/presentation/presenter/qiblah_ui_state.dart';

class QiblahInfoDisplay extends StatelessWidget {
  final QiblahDirection? direction;
  final CompassAccuracyLevel accuracyLevel;

  const QiblahInfoDisplay({
    super.key,
    required this.direction,
    required this.accuracyLevel,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    if (direction == null) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: twelvePx),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _InfoItem(
                icon: Icons.explore_outlined,
                label: 'Bearing',
                value:
                    '${direction!.formattedBearing} ${direction!.cardinalDirection}',
                themeColor: themeColor,
              ),
              Container(
                width: 1,
                height: fortyPx,
                color: themeColor.shadeColor,
              ),
              _InfoItem(
                icon: Icons.place_outlined,
                label: 'Distance',
                value: direction!.formattedDistance,
                themeColor: themeColor,
              ),
            ],
          ),
          gapH12,
          _AccuracyIndicator(
            accuracyLevel: accuracyLevel,
            themeColor: themeColor,
          ),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final AppThemeColor themeColor;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.themeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColor.primaryColorLight100, size: twentyFourPx),
        gapH4,
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: themeColor.subTitleColor,
            fontSize: twelvePx,
          ),
        ),
        gapH2,
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: themeColor.titleColor,
            fontSize: sixteenPx,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _AccuracyIndicator extends StatelessWidget {
  final CompassAccuracyLevel accuracyLevel;
  final AppThemeColor themeColor;

  const _AccuracyIndicator({
    required this.accuracyLevel,
    required this.themeColor,
  });

  @override
  Widget build(BuildContext context) {
    final (color, text) = switch (accuracyLevel) {
      CompassAccuracyLevel.high => (AppColor.successColor, 'High Accuracy'),
      CompassAccuracyLevel.medium => (AppColor.warningColor, 'Medium Accuracy'),
      CompassAccuracyLevel.low => (
        AppColor.errorColor,
        'Low Accuracy - Calibrate',
      ),
      CompassAccuracyLevel.unknown => (AppColor.grey600, 'No Compass'),
    };

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: eightPx,
          height: eightPx,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        gapW8,
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: themeColor.subTitleColor,
            fontSize: twelvePx,
          ),
        ),
      ],
    );
  }
}
