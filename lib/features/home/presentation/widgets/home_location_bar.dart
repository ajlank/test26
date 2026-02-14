import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/prayer_times_service.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class HomeLocationBar extends StatefulWidget {
  const HomeLocationBar({super.key});

  @override
  State<HomeLocationBar> createState() => _HomeLocationBarState();
}

class _HomeLocationBarState extends State<HomeLocationBar> {
  final PrayerTimesService _prayerTimesService = locate<PrayerTimesService>();

  @override
  void initState() {
    super.initState();
    _prayerTimesService.prayerTimesNotifier.addListener(_onLocationChanged);
  }

  @override
  void dispose() {
    _prayerTimesService.prayerTimesNotifier.removeListener(_onLocationChanged);
    super.dispose();
  }

  void _onLocationChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: paddingH12,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgImage(SvgPath.icLocationPin, width: twentyPx, height: twentyPx),
          gapW4,
          Text(
            _prayerTimesService.locationName,
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w500,
              color: AppColor.textPrimaryColorLight,
            ),
          ),
          gapW4,
          Icon(Icons.keyboard_arrow_down_rounded, size: twentyPx, color: AppColor.textPrimaryColorLight),
        ],
      ),
    );
  }
}
