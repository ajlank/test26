import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/static/svg_path.dart';

class PrayerIconMapper {
  PrayerIconMapper._();

  static String getIconPath(PrayerType type) {
    switch (type) {
      case PrayerType.fajr:
        return SvgPath.icSunrise;
      case PrayerType.sunrise:
        return SvgPath.icSunrise;
      case PrayerType.duha:
        return SvgPath.icSun2;
      case PrayerType.dhuhr:
        return SvgPath.icSun2;
      case PrayerType.asr:
        return SvgPath.icSunset;
      case PrayerType.sunset:
        return SvgPath.icSunset;
      case PrayerType.maghrib:
        return SvgPath.icMoon;
      case PrayerType.isha:
        return SvgPath.icMoon2;
    }
  }
}
