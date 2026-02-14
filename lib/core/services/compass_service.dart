import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_compass/flutter_compass.dart';

class CompassReading {
  final double heading;
  final double? accuracy;
  final DateTime timestamp;

  const CompassReading({
    required this.heading,
    this.accuracy,
    required this.timestamp,
  });

  bool get needsCalibration => accuracy != null && accuracy! > 15.0;

  CompassReading copyWith({
    double? heading,
    double? accuracy,
    DateTime? timestamp,
  }) {
    return CompassReading(
      heading: heading ?? this.heading,
      accuracy: accuracy ?? this.accuracy,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}

class CompassService {
  CompassService();

  bool _isInitialized = false;
  bool _isListening = false;
  StreamSubscription<CompassEvent>? _compassSubscription;

  final ValueNotifier<CompassReading?> compassNotifier = ValueNotifier(null);
  final ValueNotifier<bool> isCalibrationNeededNotifier = ValueNotifier(false);
  final ValueNotifier<bool> hasCompassNotifier = ValueNotifier(false);

  double? get heading => compassNotifier.value?.heading;
  double? get accuracy => compassNotifier.value?.accuracy;
  bool get hasCompassSensor => hasCompassNotifier.value;
  bool get isInitialized => _isInitialized;
  bool get isListening => _isListening;

  Future<void> initialize() async {
    if (_isInitialized) return;
    _isInitialized = true;

    final bool? supported = await FlutterCompass.events?.isEmpty
        .timeout(const Duration(seconds: 2))
        .then((_) => true)
        .catchError((_) => false);

    hasCompassNotifier.value = supported ?? false;

    if (hasCompassNotifier.value) {
      startListening();
    }
  }

  void startListening() {
    if (_isListening) return;
    _isListening = true;

    _compassSubscription = FlutterCompass.events?.listen(
      (CompassEvent event) {
        final double? heading = event.heading;
        if (heading != null) {
          final reading = CompassReading(
            heading: _normalizeHeading(heading),
            accuracy: event.accuracy,
            timestamp: DateTime.now(),
          );
          compassNotifier.value = reading;
          isCalibrationNeededNotifier.value = reading.needsCalibration;
        }
      },
      onError: (error) {
        hasCompassNotifier.value = false;
        _isListening = false;
      },
    );
  }

  void stopListening() {
    _compassSubscription?.cancel();
    _compassSubscription = null;
    _isListening = false;
  }

  double _normalizeHeading(double heading) {
    double normalized = heading % 360;
    if (normalized < 0) normalized += 360;
    return normalized;
  }

  Stream<CompassReading> get compassStream {
    return FlutterCompass.events?.map((event) {
          final double heading = event.heading ?? 0;
          return CompassReading(
            heading: _normalizeHeading(heading),
            accuracy: event.accuracy,
            timestamp: DateTime.now(),
          );
        }) ??
        const Stream.empty();
  }

  void dispose() {
    stopListening();
    compassNotifier.dispose();
    isCalibrationNeededNotifier.dispose();
    hasCompassNotifier.dispose();
  }
}
