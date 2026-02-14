import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  LocationService();

  static const double defaultLatitude = 23.8103;
  static const double defaultLongitude = 90.4125;

  bool _isInitialized = false;
  bool _isFetchingHighAccuracy = false;

  final ValueNotifier<Position?> positionNotifier = ValueNotifier(null);
  final ValueNotifier<bool> locationUpdatedNotifier = ValueNotifier(false);

  double get latitude =>
      _manualLatitude ?? positionNotifier.value?.latitude ?? defaultLatitude;
  double get longitude =>
      _manualLongitude ?? positionNotifier.value?.longitude ?? defaultLongitude;

  bool get hasLocation => positionNotifier.value != null;
  bool get isInitialized => _isInitialized;
  bool get isUsingDefault =>
      positionNotifier.value == null && _manualLatitude == null;

  // Manual location override
  double? _manualLatitude;
  double? _manualLongitude;

  /// Set manual location coordinates (used when user selects a city)
  void setManualLocation(double latitude, double longitude) {
    _manualLatitude = latitude;
    _manualLongitude = longitude;
    // Trigger location update notification
    locationUpdatedNotifier.value = !locationUpdatedNotifier.value;
  }

  /// Clear manual location and use GPS
  void clearManualLocation() {
    _manualLatitude = null;
    _manualLongitude = null;
    locationUpdatedNotifier.value = !locationUpdatedNotifier.value;
  }

  Future<bool> checkPermission() async {
    final LocationPermission permission = await Geolocator.checkPermission();
    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  Future<bool> requestPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  Future<bool> isLocationServiceEnabled() async {
    return Geolocator.isLocationServiceEnabled();
  }

  Future<Position?> _getLastKnownPosition() async {
    try {
      return await Geolocator.getLastKnownPosition();
    } catch (_) {
      return null;
    }
  }

  Future<Position?> _fetchLocationWithAccuracy(
    LocationAccuracy accuracy,
    Duration timeout,
  ) async {
    try {
      final bool serviceEnabled = await isLocationServiceEnabled();
      if (!serviceEnabled) return null;

      final bool hasPermission = await checkPermission();
      if (!hasPermission) {
        final bool granted = await requestPermission();
        if (!granted) return null;
      }

      return await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: accuracy,
          timeLimit: timeout,
        ),
      );
    } catch (_) {
      return null;
    }
  }

  void initializeLocation() {
    if (_isInitialized) return;
    _isInitialized = true;

    _initializeAsync();
  }

  /// Force refresh location even if already initialized
  /// Call this when the app resumes or when user explicitly requests location update
  void refreshLocation() {
    _initializeAsync();
  }

  Future<void> _initializeAsync() async {
    final Position? lastKnown = await _getLastKnownPosition();
    if (lastKnown != null) {
      positionNotifier.value = lastKnown;
      locationUpdatedNotifier.value = true;
    }

    final Position? lowAccuracy = await _fetchLocationWithAccuracy(
      LocationAccuracy.low,
      const Duration(seconds: 2),
    );

    if (lowAccuracy != null) {
      positionNotifier.value = lowAccuracy;
      locationUpdatedNotifier.value = true;
    }

    _fetchHighAccuracyInBackground();
  }

  void _fetchHighAccuracyInBackground() {
    if (_isFetchingHighAccuracy) return;
    _isFetchingHighAccuracy = true;

    _fetchLocationWithAccuracy(
      LocationAccuracy.medium,
      const Duration(seconds: 5),
    ).then((position) {
      _isFetchingHighAccuracy = false;
      if (position != null) {
        final Position? current = positionNotifier.value;
        if (current == null || _isSignificantChange(current, position)) {
          positionNotifier.value = position;
          locationUpdatedNotifier.value = true;
        }
      }
    });
  }

  bool _isSignificantChange(Position old, Position newPos) {
    const double threshold = 0.01;
    return (old.latitude - newPos.latitude).abs() > threshold ||
        (old.longitude - newPos.longitude).abs() > threshold;
  }

  void dispose() {
    positionNotifier.dispose();
    locationUpdatedNotifier.dispose();
  }
}
