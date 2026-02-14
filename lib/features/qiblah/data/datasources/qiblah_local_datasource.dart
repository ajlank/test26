import 'dart:math';

class QiblahLocalDataSource {
  static const double kaabaLatitude = 21.4225;
  static const double kaabaLongitude = 39.8262;
  static const double earthRadiusKm = 6371.0;

  double calculateBearing({
    required double latitude,
    required double longitude,
  }) {
    final double lat1 = _toRadians(latitude);
    final double lat2 = _toRadians(kaabaLatitude);
    final double deltaLon = _toRadians(kaabaLongitude - longitude);

    final double x = cos(lat2) * sin(deltaLon);
    final double y =
        cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(deltaLon);

    double bearing = atan2(x, y);
    bearing = _toDegrees(bearing);
    bearing = _normalizeAngle(bearing);

    return bearing;
  }

  double calculateDistance({
    required double latitude,
    required double longitude,
  }) {
    final double lat1 = _toRadians(latitude);
    final double lat2 = _toRadians(kaabaLatitude);
    final double deltaLat = _toRadians(kaabaLatitude - latitude);
    final double deltaLon = _toRadians(kaabaLongitude - longitude);

    final double a =
        sin(deltaLat / 2) * sin(deltaLat / 2) +
        cos(lat1) * cos(lat2) * sin(deltaLon / 2) * sin(deltaLon / 2);

    final double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadiusKm * c * 1000;
  }

  double _toRadians(double degrees) => degrees * (pi / 180);

  double _toDegrees(double radians) => radians * (180 / pi);

  double _normalizeAngle(double angle) {
    double normalized = angle % 360;
    if (normalized < 0) normalized += 360;
    return normalized;
  }
}
