import 'package:equatable/equatable.dart';

class QiblahDirection extends Equatable {
  final double bearingToKaaba;
  final double distanceToKaaba;
  final double currentHeading;
  final double? accuracy;
  final DateTime calculatedAt;

  const QiblahDirection({
    required this.bearingToKaaba,
    required this.distanceToKaaba,
    required this.currentHeading,
    this.accuracy,
    required this.calculatedAt,
  });

  double get qiblahOffset {
    double offset = bearingToKaaba - currentHeading;
    while (offset > 180) {
      offset -= 360;
    }
    while (offset < -180) {
      offset += 360;
    }
    return offset;
  }

  double get rotationAngle => -qiblahOffset;

  bool get isCalibrationNeeded => accuracy != null && accuracy! > 15.0;

  bool get isAligned => qiblahOffset.abs() < 5.0;

  String get formattedDistance {
    if (distanceToKaaba >= 1000) {
      return '${(distanceToKaaba / 1000).toStringAsFixed(0)} km';
    }
    return '${distanceToKaaba.toStringAsFixed(0)} m';
  }

  String get formattedBearing => bearingToKaaba.toStringAsFixed(1);

  String get cardinalDirection {
    final bearing = bearingToKaaba;
    if (bearing >= 337.5 || bearing < 22.5) return 'N';
    if (bearing >= 22.5 && bearing < 67.5) return 'NE';
    if (bearing >= 67.5 && bearing < 112.5) return 'E';
    if (bearing >= 112.5 && bearing < 157.5) return 'SE';
    if (bearing >= 157.5 && bearing < 202.5) return 'S';
    if (bearing >= 202.5 && bearing < 247.5) return 'SW';
    if (bearing >= 247.5 && bearing < 292.5) return 'W';
    if (bearing >= 292.5 && bearing < 337.5) return 'NW';
    return 'N';
  }

  QiblahDirection copyWith({
    double? bearingToKaaba,
    double? distanceToKaaba,
    double? currentHeading,
    double? accuracy,
    DateTime? calculatedAt,
  }) {
    return QiblahDirection(
      bearingToKaaba: bearingToKaaba ?? this.bearingToKaaba,
      distanceToKaaba: distanceToKaaba ?? this.distanceToKaaba,
      currentHeading: currentHeading ?? this.currentHeading,
      accuracy: accuracy ?? this.accuracy,
      calculatedAt: calculatedAt ?? this.calculatedAt,
    );
  }

  @override
  List<Object?> get props => [
    bearingToKaaba,
    distanceToKaaba,
    currentHeading,
    accuracy,
    calculatedAt,
  ];
}
