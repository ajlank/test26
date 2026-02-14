import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class LocationCalculationRow extends StatelessWidget {
  final String countryIso;
  final String cityName;
  final String calculationMethod;
  final VoidCallback? onLocationTap;
  final VoidCallback? onCalculationTap;

  const LocationCalculationRow({
    super.key,
    required this.countryIso,
    required this.cityName,
    required this.calculationMethod,
    this.onLocationTap,
    this.onCalculationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Location Chip (flag + city name)
        _LocationChip(
          countryIso: countryIso,
          cityName: cityName,
          onTap: onLocationTap,
        ),
        const Spacer(),
        // Calculation Method Chip
        _InfoChip(label: calculationMethod, onTap: onCalculationTap),
      ],
    );
  }
}

/// Converts ISO country code to emoji flag
/// e.g., "BD" -> "🇧🇩", "DZ" -> "🇩🇿"
String _countryIsoToEmoji(String countryCode) {
  if (countryCode.length != 2) return '🌍';

  final String upper = countryCode.toUpperCase();
  final int firstChar = upper.codeUnitAt(0) - 0x41 + 0x1F1E6;
  final int secondChar = upper.codeUnitAt(1) - 0x41 + 0x1F1E6;

  return String.fromCharCodes([firstChar, secondChar]);
}

class _LocationChip extends StatelessWidget {
  final String countryIso;
  final String cityName;
  final VoidCallback? onTap;

  const _LocationChip({
    required this.countryIso,
    required this.cityName,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: tenPx, vertical: sixPx),
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius20,
          border: Border.all(color: themeColor.borderColor, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _countryIsoToEmoji(countryIso),
              style: TextStyle(fontSize: context.bodyLargeFontSize),
            ),
            const SizedBox(width: sixPx),
            Text(
              cityName,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: themeColor.titleColor,
                fontSize: context.bodySmallFontSize,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;

  const _InfoChip({required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: tenPx, vertical: sixPx),
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius20,
          border: Border.all(color: themeColor.borderColor, width: 1),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: themeColor.titleColor,
            fontSize: context.bodySmallFontSize,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
