import 'package:dio/dio.dart';

/// Model representing location data from the IRD Foundation API
class LocationData {
  final String cityName;
  final String countryName;
  final String countryIso;
  final double latitude;
  final double longitude;
  final double distanceKm;

  const LocationData({
    required this.cityName,
    required this.countryName,
    required this.countryIso,
    required this.latitude,
    required this.longitude,
    required this.distanceKm,
  });

  /// Returns formatted location name (e.g., "Gopalganj, Bangladesh")
  String get displayName => '$cityName, $countryName';

  /// Calculates UTC offset in minutes based on longitude and country
  /// Uses country-specific timezone when available, otherwise estimates from longitude
  int get utcOffsetMinutes {
    // Country-specific timezone offsets (for countries with non-standard timezones)
    // These are the most commonly used/capital city timezones
    final countryTimezones = <String, int>{
      // Countries with unusual timezones (offset in minutes from UTC)
      'IN': 330, // India: UTC+5:30
      'IR': 210, // Iran: UTC+3:30
      'AF': 270, // Afghanistan: UTC+4:30
      'MM': 390, // Myanmar: UTC+6:30
      'NP': 345, // Nepal: UTC+5:45
      'CN': 480, // China: UTC+8 (whole country uses Beijing time)
      'AU': 600, // Australia: UTC+10 (Eastern, most populated)
      'RU': 180, // Russia: UTC+3 (Moscow time, most populated)
      'US': -300, // USA: UTC-5 (Eastern, most populated)
      'CA': -300, // Canada: UTC-5 (Eastern)
      'BR': -180, // Brazil: UTC-3 (Brasilia)
      'MX': -360, // Mexico: UTC-6 (Central)
      'ID': 420, // Indonesia: UTC+7 (Western, most populated)
      'KZ': 360, // Kazakhstan: UTC+6 (Astana)
      'ES': 60, // Spain: UTC+1
      'PT': 0, // Portugal: UTC+0
    };

    // Check if we have a country-specific timezone
    if (countryTimezones.containsKey(countryIso)) {
      return countryTimezones[countryIso]!;
    }

    // Otherwise, estimate from longitude
    // Each 15 degrees of longitude ≈ 1 hour (60 minutes)
    // This works well for most countries that follow standard timezone rules
    final offsetHours = (longitude / 15).round();
    return offsetHours * 60;
  }

  factory LocationData.fromJson(Map<String, dynamic> json) {
    final closest = json['closest'] as Map<String, dynamic>;
    final city = closest['city'] as Map<String, dynamic>;
    final country = closest['country'] as Map<String, dynamic>;

    return LocationData(
      cityName: city['name'] as String? ?? '',
      countryName: country['name'] as String? ?? '',
      countryIso: country['iso'] as String? ?? '',
      latitude: (city['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (city['longitude'] as num?)?.toDouble() ?? 0.0,
      distanceKm: (closest['distanceKm'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

/// Data source for fetching location information from coordinates
abstract class LocationApiDataSource {
  /// Fetches the closest location (city, country) for given coordinates
  Future<LocationData?> getLocationFromCoordinates({
    required double latitude,
    required double longitude,
  });
}

class LocationApiDataSourceImpl implements LocationApiDataSource {
  final Dio _dio;

  static const String _baseUrl =
      'https://dashboard.irdfoundation.com/api/v1/countries/en/closest';

  LocationApiDataSourceImpl(this._dio);

  @override
  Future<LocationData?> getLocationFromCoordinates({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final response = await _dio.get(
        _baseUrl,
        queryParameters: {'latitude': latitude, 'longitude': longitude},
      );

      if (response.statusCode == 200 && response.data != null) {
        return LocationData.fromJson(response.data as Map<String, dynamic>);
      }

      return null;
    } catch (e) {
      // Return null on error, caller can handle fallback
      return null;
    }
  }
}
