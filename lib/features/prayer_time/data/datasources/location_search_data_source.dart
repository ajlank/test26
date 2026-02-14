import 'package:dio/dio.dart';

/// Model representing a country from the IRD Foundation API
class CountryData {
  final String slug;
  final String name;
  final String iso;
  final String capitalSlug;
  final String capitalName;
  final double capitalLatitude;
  final double capitalLongitude;

  const CountryData({
    required this.slug,
    required this.name,
    required this.iso,
    required this.capitalSlug,
    required this.capitalName,
    required this.capitalLatitude,
    required this.capitalLongitude,
  });

  factory CountryData.fromJson(Map<String, dynamic> json) {
    final capital = json['capital'] as Map<String, dynamic>?;

    return CountryData(
      slug: json['countrySlug'] as String? ?? '',
      name: json['name'] as String? ?? '',
      iso: json['iso'] as String? ?? '',
      capitalSlug: json['capitalSlug'] as String? ?? '',
      capitalName: capital?['name'] as String? ?? '',
      capitalLatitude: (capital?['latitude'] as num?)?.toDouble() ?? 0.0,
      capitalLongitude: (capital?['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

/// Model representing a city from the IRD Foundation API
class CityData {
  final String name;
  final String slug;
  final String countryName;
  final String countryIso;
  final double latitude;
  final double longitude;
  final double? distanceKm;

  const CityData({
    required this.name,
    required this.slug,
    required this.countryName,
    required this.countryIso,
    required this.latitude,
    required this.longitude,
    this.distanceKm,
  });

  /// Returns formatted display name (e.g., "Dhaka")
  String get displayName => name;

  /// Returns full location name (e.g., "Dhaka, Bangladesh")
  String get fullName => '$name, $countryName';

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

  factory CityData.fromJson(
    Map<String, dynamic> json, {
    required String countryName,
    required String countryIso,
  }) {
    return CityData(
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      countryName: countryName,
      countryIso: countryIso,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      distanceKm: (json['distanceKm'] as num?)?.toDouble(),
    );
  }
}

/// Data source for searching locations (countries and cities)
abstract class LocationSearchDataSource {
  /// Fetches all available countries
  Future<List<CountryData>> getCountries();

  /// Searches cities within a country
  /// [countrySlug] - The country slug (e.g., "bangladesh")
  /// [near] - Optional city name to search near (for relevance)
  /// [limit] - Maximum number of results to return
  Future<List<CityData>> searchCities({
    required String countrySlug,
    String? near,
    int limit = 20,
  });
}

class LocationSearchDataSourceImpl implements LocationSearchDataSource {
  final Dio _dio;

  static const String _baseUrl =
      'https://dashboard.irdfoundation.com/api/v1/countries/en';

  LocationSearchDataSourceImpl(this._dio);

  @override
  Future<List<CountryData>> getCountries() async {
    try {
      final response = await _dio.get('$_baseUrl/');

      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> jsonList = response.data as List<dynamic>;
        return jsonList
            .map((json) => CountryData.fromJson(json as Map<String, dynamic>))
            .toList();
      }

      return [];
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<CityData>> searchCities({
    required String countrySlug,
    String? near,
    int limit = 20,
  }) async {
    try {
      final queryParams = <String, dynamic>{'limit': limit};

      if (near != null && near.isNotEmpty) {
        queryParams['near'] = near;
      }

      final response = await _dio.get(
        '$_baseUrl/$countrySlug',
        queryParameters: queryParams,
      );

      if (response.statusCode == 200 && response.data != null) {
        final Map<String, dynamic> data = response.data as Map<String, dynamic>;
        final String countryName = data['name'] as String? ?? '';
        final String countryIso = data['iso'] as String? ?? '';
        final List<dynamic> citiesJson = data['cities'] as List<dynamic>? ?? [];

        return citiesJson
            .map(
              (json) => CityData.fromJson(
                json as Map<String, dynamic>,
                countryName: countryName,
                countryIso: countryIso,
              ),
            )
            .toList();
      }

      return [];
    } catch (e) {
      return [];
    }
  }
}
