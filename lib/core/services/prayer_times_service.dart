import 'dart:async';

import 'package:adhan_dart/adhan_dart.dart';
import 'package:flutter/foundation.dart';

import 'package:one_ummah/core/domain/entities/daily_prayer_times.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/core/services/location_service.dart';
import 'package:one_ummah/core/services/localization_helper.dart';
import 'package:one_ummah/core/services/widget_data_service.dart';
import 'package:one_ummah/features/prayer_time/data/datasources/location_api_data_source.dart';

class PrayerTimesService {
  final LocationService _locationService;
  final LocalizationHelper _localizationHelper;
  final WidgetDataService _widgetDataService;
  final LocalCacheService _cacheService;
  final LocationApiDataSource? _locationApiDataSource;

  PrayerTimesService({
    required LocationService locationService,
    required LocalizationHelper localizationHelper,
    required WidgetDataService widgetDataService,
    required LocalCacheService cacheService,
    LocationApiDataSource? locationApiDataSource,
  }) : _locationService = locationService,
       _localizationHelper = localizationHelper,
       _widgetDataService = widgetDataService,
       _cacheService = cacheService,
       _locationApiDataSource = locationApiDataSource;

  CalculationParameters _calculationMethod =
      CalculationMethodParameters.karachi();
  String _calculationMethodId = 'karachi';
  Madhab _madhab = Madhab.shafi;
  String _asrMethodId = 'shafi';

  // Manual corrections in minutes for each prayer
  Map<PrayerType, int> _manualCorrections = {
    PrayerType.fajr: 0,
    PrayerType.sunrise: 0,
    PrayerType.dhuhr: 0,
    PrayerType.asr: 0,
    PrayerType.maghrib: 0,
    PrayerType.isha: 0,
  };

  // High latitude adjustment
  HighLatitudeRule? _highLatitudeRule;
  String _highLatitudeId = 'none';

  // DST mode: 'auto', 'on', 'off'
  String _dstMode = 'auto';

  // Imsak minutes before Fajr
  int _imsakMinutesBeforeFajr = 0;

  // Location settings
  String _locationName = 'Dhaka, Bangladesh';
  String _countryIso = 'BD';
  int _utcOffsetMinutes = 360; // Default to Bangladesh UTC+6 (360 minutes)
  bool _autoDetectLocation = true;
  bool _useAppRecommended = true;

  bool _isInitialized = false;
  Timer? _countdownTimer;
  int _cachedDateKey = 0;
  int _lastSeconds = -1;

  final ValueNotifier<DailyPrayerTimes?> prayerTimesNotifier =
      ValueNotifier<DailyPrayerTimes?>(null);
  final ValueNotifier<Duration> remainingTimeNotifier = ValueNotifier<Duration>(
    Duration.zero,
  );

  DailyPrayerTimes? get currentPrayerTimes => prayerTimesNotifier.value;
  Duration get remainingTime => remainingTimeNotifier.value;
  bool get isInitialized => _isInitialized;

  double get latitude => _locationService.latitude;
  double get longitude => _locationService.longitude;

  /// Returns the current time in the selected location's timezone.
  /// Use this for any time comparisons with prayer times.
  DateTime get currentLocationTime => _nowInLocation();

  // Getters for current settings
  String get calculationMethodId => _calculationMethodId;
  String get calculationMethodName =>
      _getCalculationMethodNameById(_calculationMethodId);
  String get asrMethodId => _asrMethodId;
  Map<PrayerType, int> get manualCorrections =>
      Map.unmodifiable(_manualCorrections);
  String get highLatitudeId => _highLatitudeId;
  String get dstMode => _dstMode;
  int get imsakMinutesBeforeFajr => _imsakMinutesBeforeFajr;
  String get locationName => _locationName;
  String get countryIso => _countryIso;
  int get utcOffsetMinutes => _utcOffsetMinutes;
  bool get autoDetectLocation => _autoDetectLocation;
  bool get useAppRecommended => _useAppRecommended;

  /// Returns "now" in the selected location's timezone as a UTC DateTime whose
  /// hour/minute fields match the location's local wall time.
  ///
  /// This service stores prayer times in the same "location wall time in UTC"
  /// representation (by applying [_utcOffsetMinutes] to UTC times). To keep all
  /// countdown / comparisons consistent even when the device timezone differs
  /// from the selected location, all "now" reads must use this helper.
  DateTime _nowInLocation() {
    return DateTime.now()
        .toUtc()
        .add(Duration(minutes: _utcOffsetMinutes));
  }

  DateTime _locationDate(DateTime nowInLocation) {
    return DateTime.utc(
      nowInLocation.year,
      nowInLocation.month,
      nowInLocation.day,
    );
  }

  /// Load saved settings from cache
  Future<void> loadSavedSettings() async {
    // Load location settings
    final savedLat = _cacheService.getData<double>(
      key: CacheKeys.prayerLatitude,
    );
    final savedLng = _cacheService.getData<double>(
      key: CacheKeys.prayerLongitude,
    );
    final savedLocationName = _cacheService.getData<String>(
      key: CacheKeys.prayerLocationName,
    );
    final savedAutoDetect = _cacheService.getData<bool>(
      key: CacheKeys.prayerAutoDetect,
    );

    // Load auto-detect setting first to determine location behavior
    if (savedAutoDetect != null) {
      _autoDetectLocation = savedAutoDetect;
    }

    // Only set manual location if auto-detect is disabled
    // When auto-detect is enabled, clear manual location to allow fresh GPS data
    if (_autoDetectLocation) {
      _locationService.clearManualLocation();
    } else if (savedLat != null && savedLng != null) {
      _locationService.setManualLocation(savedLat, savedLng);
    }

    if (savedLocationName != null) {
      _locationName = savedLocationName;
    }
    final savedCountryIso = _cacheService.getData<String>(
      key: CacheKeys.prayerCountryIso,
    );
    if (savedCountryIso != null) {
      _countryIso = savedCountryIso;
    }
    final savedUtcOffsetMinutes = _cacheService.getData<int>(
      key: CacheKeys.prayerUtcOffsetMinutes,
    );
    if (savedUtcOffsetMinutes != null) {
      _utcOffsetMinutes = savedUtcOffsetMinutes;
    } else if (savedLng != null) {
      // Calculate offset from longitude if not cached
      _utcOffsetMinutes = _calculateUtcOffsetMinutes(savedLng, _countryIso);
    }

    // Load calculation settings
    final savedUseAppRecommended = _cacheService.getData<bool>(
      key: CacheKeys.prayerUseAppRecommended,
    );
    if (savedUseAppRecommended != null) {
      _useAppRecommended = savedUseAppRecommended;
    }

    final savedMethodId = _cacheService.getData<String>(
      key: CacheKeys.prayerCalculationMethod,
    );
    if (savedMethodId != null) {
      _calculationMethodId = savedMethodId;
      _calculationMethod = _getCalculationParametersById(savedMethodId);
    }

    final savedAsrMethod = _cacheService.getData<String>(
      key: CacheKeys.prayerAsrMethod,
    );
    if (savedAsrMethod != null) {
      _asrMethodId = savedAsrMethod;
      _madhab = savedAsrMethod == 'hanafi' ? Madhab.hanafi : Madhab.shafi;
    }

    // Load manual corrections
    _manualCorrections[PrayerType.fajr] =
        _cacheService.getData<int>(key: CacheKeys.prayerFajrCorrection) ?? 0;
    _manualCorrections[PrayerType.sunrise] =
        _cacheService.getData<int>(key: CacheKeys.prayerSunriseCorrection) ?? 0;
    _manualCorrections[PrayerType.dhuhr] =
        _cacheService.getData<int>(key: CacheKeys.prayerDhuhrCorrection) ?? 0;
    _manualCorrections[PrayerType.asr] =
        _cacheService.getData<int>(key: CacheKeys.prayerAsrCorrection) ?? 0;
    _manualCorrections[PrayerType.maghrib] =
        _cacheService.getData<int>(key: CacheKeys.prayerMaghribCorrection) ?? 0;
    _manualCorrections[PrayerType.isha] =
        _cacheService.getData<int>(key: CacheKeys.prayerIshaCorrection) ?? 0;

    // Load high latitude setting
    final savedHighLatitude = _cacheService.getData<String>(
      key: CacheKeys.prayerHighLatitude,
    );
    if (savedHighLatitude != null) {
      _highLatitudeId = savedHighLatitude;
      _highLatitudeRule = _getHighLatitudeRuleById(savedHighLatitude);
    }

    // Load DST mode
    final savedDstMode = _cacheService.getData<String>(
      key: CacheKeys.prayerDstMode,
    );
    if (savedDstMode != null) {
      _dstMode = savedDstMode;
    }

    // Load Imsak minutes
    final savedImsakMinutes = _cacheService.getData<int>(
      key: CacheKeys.prayerImsakMinutes,
    );
    if (savedImsakMinutes != null) {
      _imsakMinutesBeforeFajr = savedImsakMinutes;
    }
  }

  /// Get calculation method display name by ID
  String _getCalculationMethodNameById(String methodId) {
    switch (methodId) {
      case 'mwl':
        return 'Muslim World League';
      case 'isna':
        return 'ISNA';
      case 'egypt':
        return 'Egyptian General Authority';
      case 'makkah':
        return 'Umm Al-Qura';
      case 'karachi':
        return 'Karachi';
      case 'tehran':
        return 'Tehran';
      case 'jafari':
        return 'Jafari';
      case 'singapore':
        return 'Singapore';
      case 'france':
        return 'France';
      case 'turkey':
        return 'Turkey (Diyanet)';
      default:
        return 'Karachi';
    }
  }

  /// Get CalculationParameters by method ID
  CalculationParameters _getCalculationParametersById(String methodId) {
    switch (methodId) {
      case 'mwl':
        return CalculationMethodParameters.muslimWorldLeague();
      case 'isna':
        return CalculationMethodParameters.northAmerica();
      case 'egypt':
        return CalculationMethodParameters.egyptian();
      case 'makkah':
        return CalculationMethodParameters.ummAlQura();
      case 'karachi':
        return CalculationMethodParameters.karachi();
      case 'tehran':
        return CalculationMethodParameters.tehran();
      case 'jafari':
        // Jafari uses custom parameters (Fajr: 16, Isha: 14)
        return CalculationMethodParameters.other()
          ..fajrAngle = 16.0
          ..ishaAngle = 14.0;
      case 'singapore':
        return CalculationMethodParameters.singapore();
      case 'france':
        // France uses custom parameters (Fajr: 12, Isha: 12)
        return CalculationMethodParameters.other()
          ..fajrAngle = 12.0
          ..ishaAngle = 12.0;
      case 'turkey':
        // Turkey (Diyanet) uses Fajr: 18, Isha: 17
        return CalculationMethodParameters.other()
          ..fajrAngle = 18.0
          ..ishaAngle = 17.0;
      default:
        return CalculationMethodParameters.karachi();
    }
  }

  /// Get HighLatitudeRule by ID
  HighLatitudeRule? _getHighLatitudeRuleById(String ruleId) {
    switch (ruleId) {
      case 'angle':
        return HighLatitudeRule.twilightAngle;
      case 'middle':
        return HighLatitudeRule.middleOfTheNight;
      case 'seventh':
        return HighLatitudeRule.seventhOfTheNight;
      case 'none':
      default:
        return null;
    }
  }

  /// Update calculation method by ID and persist
  Future<void> updateCalculationMethodById(String methodId) async {
    _calculationMethodId = methodId;
    _calculationMethod = _getCalculationParametersById(methodId);
    await _cacheService.saveData(
      key: CacheKeys.prayerCalculationMethod,
      value: methodId,
    );
    _cachedDateKey = 0;
    refreshPrayerTimes();
  }

  void updateCalculationMethod(CalculationParameters method) {
    _calculationMethod = method;
    _cachedDateKey = 0;
    refreshPrayerTimes();
  }

  /// Update Asr method (madhab) by ID and persist
  Future<void> updateAsrMethodById(String methodId) async {
    _asrMethodId = methodId;
    _madhab = methodId == 'hanafi' ? Madhab.hanafi : Madhab.shafi;
    await _cacheService.saveData(
      key: CacheKeys.prayerAsrMethod,
      value: methodId,
    );
    _cachedDateKey = 0;
    refreshPrayerTimes();
  }

  void updateMadhab(Madhab madhab) {
    _madhab = madhab;
    _asrMethodId = madhab == Madhab.hanafi ? 'hanafi' : 'shafi';
    _cachedDateKey = 0;
    refreshPrayerTimes();
  }

  /// Update manual corrections and persist
  Future<void> updateManualCorrections(Map<PrayerType, int> corrections) async {
    _manualCorrections = Map.from(corrections);

    await _cacheService.saveData(
      key: CacheKeys.prayerFajrCorrection,
      value: corrections[PrayerType.fajr] ?? 0,
    );
    await _cacheService.saveData(
      key: CacheKeys.prayerSunriseCorrection,
      value: corrections[PrayerType.sunrise] ?? 0,
    );
    await _cacheService.saveData(
      key: CacheKeys.prayerDhuhrCorrection,
      value: corrections[PrayerType.dhuhr] ?? 0,
    );
    await _cacheService.saveData(
      key: CacheKeys.prayerAsrCorrection,
      value: corrections[PrayerType.asr] ?? 0,
    );
    await _cacheService.saveData(
      key: CacheKeys.prayerMaghribCorrection,
      value: corrections[PrayerType.maghrib] ?? 0,
    );
    await _cacheService.saveData(
      key: CacheKeys.prayerIshaCorrection,
      value: corrections[PrayerType.isha] ?? 0,
    );

    _cachedDateKey = 0;
    refreshPrayerTimes();
  }

  /// Update high latitude rule by ID and persist
  Future<void> updateHighLatitudeById(String ruleId) async {
    _highLatitudeId = ruleId;
    _highLatitudeRule = _getHighLatitudeRuleById(ruleId);
    await _cacheService.saveData(
      key: CacheKeys.prayerHighLatitude,
      value: ruleId,
    );
    _cachedDateKey = 0;
    refreshPrayerTimes();
  }

  /// Update DST mode and persist
  Future<void> updateDstMode(String mode) async {
    _dstMode = mode;
    await _cacheService.saveData(key: CacheKeys.prayerDstMode, value: mode);
    _cachedDateKey = 0;
    refreshPrayerTimes();
  }

  /// Update Imsak minutes and persist
  Future<void> updateImsakMinutes(int minutes) async {
    _imsakMinutesBeforeFajr = minutes;
    await _cacheService.saveData(
      key: CacheKeys.prayerImsakMinutes,
      value: minutes,
    );
    _cachedDateKey = 0;
    refreshPrayerTimes();
  }

  /// Update location and persist
  Future<void> updateLocation(
    double lat,
    double lng,
    String name, {
    String? countryIso,
    int? utcOffsetMinutes,
  }) async {
    _locationName = name;
    if (countryIso != null) {
      _countryIso = countryIso;
    }
    // Calculate or use provided UTC offset
    _utcOffsetMinutes =
        utcOffsetMinutes ?? _calculateUtcOffsetMinutes(lng, _countryIso);
    _locationService.setManualLocation(lat, lng);

    await _cacheService.saveData(key: CacheKeys.prayerLatitude, value: lat);
    await _cacheService.saveData(key: CacheKeys.prayerLongitude, value: lng);
    await _cacheService.saveData(
      key: CacheKeys.prayerLocationName,
      value: name,
    );
    await _cacheService.saveData(
      key: CacheKeys.prayerUtcOffsetMinutes,
      value: _utcOffsetMinutes,
    );
    if (countryIso != null) {
      await _cacheService.saveData(
        key: CacheKeys.prayerCountryIso,
        value: countryIso,
      );
    }

    _cachedDateKey = 0;
    refreshPrayerTimes();
  }

  /// Update auto-detect location setting and persist
  Future<void> updateAutoDetectLocation(bool value) async {
    _autoDetectLocation = value;
    await _cacheService.saveData(key: CacheKeys.prayerAutoDetect, value: value);

    if (value) {
      // Clear manual location and refresh GPS
      _locationService.clearManualLocation();
      _locationService.refreshLocation();
    }
  }

  /// Update use app recommended setting and persist
  Future<void> updateUseAppRecommended(bool value) async {
    _useAppRecommended = value;
    await _cacheService.saveData(
      key: CacheKeys.prayerUseAppRecommended,
      value: value,
    );
  }

  /// Apply manual correction to a prayer time
  DateTime _applyCorrection(DateTime time, int correctionMinutes) {
    if (correctionMinutes == 0) return time;
    return time.add(Duration(minutes: correctionMinutes));
  }

  /// Calculate UTC offset in minutes based on longitude and country ISO
  /// Uses country-specific timezone when available, otherwise estimates from longitude
  int _calculateUtcOffsetMinutes(double longitude, String countryIso) {
    // Country-specific timezone offsets (for countries with non-standard timezones)
    // These are the most commonly used/capital city timezones
    const countryTimezones = <String, int>{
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

  /// Convert UTC time to location's local time using stored UTC offset
  DateTime _convertToLocationTime(DateTime utcTime) {
    return utcTime.add(Duration(minutes: _utcOffsetMinutes));
  }

  /// Apply DST adjustment if needed
  DateTime _applyDstAdjustment(DateTime time) {
    switch (_dstMode) {
      case 'on':
        return time.add(const Duration(hours: 1));
      case 'off':
        // Force standard time - subtract 1 hour if system is in DST
        // This is a simplification; in real implementation you'd check actual DST status
        return time;
      case 'auto':
      default:
        // Auto mode - system already handles DST via toLocal()
        return time;
    }
  }

  /// Calculate Imsak time from Fajr
  DateTime calculateImsakTime(DateTime fajrTime) {
    return fajrTime.subtract(Duration(minutes: _imsakMinutesBeforeFajr));
  }

  /// Initialize the prayer times service.
  /// Call this before using the service. It loads saved settings from cache.
  Future<void> initialize() async {
    if (_isInitialized) return;
    _isInitialized = true;

    // Load saved settings from cache - must await to ensure settings
    // are available before any UI reads them
    await loadSavedSettings();
    refreshPrayerTimes();

    _startCountdownTimer();

    if (_autoDetectLocation) {
      // Always refresh location at startup to get accurate prayer times
      _locationService.refreshLocation();
    }
    _locationService.locationUpdatedNotifier.addListener(_onLocationUpdated);
  }

  void _onLocationUpdated() {
    _cachedDateKey = 0;
    refreshPrayerTimes();

    // Fetch location name from API when auto-detect is enabled
    if (_autoDetectLocation) {
      _fetchLocationName();
    }
  }

  /// Fetches location name from coordinates using the API
  Future<void> _fetchLocationName() async {
    if (_locationApiDataSource == null) return;

    try {
      final locationData = await _locationApiDataSource
          .getLocationFromCoordinates(latitude: latitude, longitude: longitude);

      if (locationData != null) {
        _locationName = locationData.displayName;
        _countryIso = locationData.countryIso;
        _utcOffsetMinutes = locationData.utcOffsetMinutes;
        await _cacheService.saveData(
          key: CacheKeys.prayerLocationName,
          value: _locationName,
        );
        await _cacheService.saveData(
          key: CacheKeys.prayerCountryIso,
          value: _countryIso,
        );
        await _cacheService.saveData(
          key: CacheKeys.prayerUtcOffsetMinutes,
          value: _utcOffsetMinutes,
        );
        // Refresh to notify listeners about location name change
        refreshPrayerTimes();
      }
    } catch (e) {
      // Keep existing location name on error
    }
  }

  /// Public method to fetch and update location name from current coordinates
  Future<void> fetchLocationNameFromCoordinates() async {
    await _fetchLocationName();
  }

  void _startCountdownTimer() {
    _countdownTimer?.cancel();
    _updateRemainingTime();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateRemainingTime();
    });
  }

  void _updateRemainingTime() {
    final DailyPrayerTimes? times = prayerTimesNotifier.value;
    if (times == null || times.nextPrayerEntity == null) {
      if (remainingTimeNotifier.value != Duration.zero) {
        remainingTimeNotifier.value = Duration.zero;
      }
      return;
    }

    final int nowMillis = _nowInLocation().millisecondsSinceEpoch;
    final int nextMillis = times.nextPrayerEntity!.time.millisecondsSinceEpoch;
    final int diffMillis = nextMillis - nowMillis;

    if (diffMillis <= 0) {
      if (remainingTimeNotifier.value != Duration.zero) {
        remainingTimeNotifier.value = Duration.zero;
      }
      // Refresh prayer times when next prayer time is reached
      // This ensures currentPrayer and nextPrayer are updated
      refreshPrayerTimes();
      return;
    }

    final int totalSeconds = diffMillis ~/ 1000;
    if (totalSeconds != _lastSeconds) {
      _lastSeconds = totalSeconds;
      remainingTimeNotifier.value = Duration(seconds: totalSeconds);
    }

    _checkAndRefreshIfNeeded();
  }

  void _checkAndRefreshIfNeeded() {
    final DateTime now = _nowInLocation();
    final int currentDateKey = now.year * 10000 + now.month * 100 + now.day;
    if (currentDateKey != _cachedDateKey) {
      refreshPrayerTimes();
    }
  }

  void refreshPrayerTimes() {
    final DateTime nowInLocation = _nowInLocation();
    _cachedDateKey = nowInLocation.year * 10000 +
        nowInLocation.month * 100 +
        nowInLocation.day;
    prayerTimesNotifier.value = _calculatePrayerTimes(
      _locationDate(nowInLocation),
    );
    _syncWidgetData();
  }

  /// Calculate prayer times for a specific date
  /// This is useful for viewing prayer times of past/future dates
  DailyPrayerTimes getPrayerTimesForDate(DateTime date) {
    return _calculatePrayerTimes(date);
  }

  /// Sync prayer data to Android home screen widget
  Future<void> _syncWidgetData() async {
    final times = prayerTimesNotifier.value;
    if (times == null) return;

    final remaining = remainingTimeNotifier.value;
    final hours = remaining.inHours;
    final minutes = remaining.inMinutes.remainder(60);
    final seconds = remaining.inSeconds.remainder(60);
    final remainingFormatted = hours > 0
        ? '${hours}h ${minutes}m'
        : '${minutes}m';
    // HH:MM:SS format for circular countdown
    final remainingTimeHMS =
        '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

    // Calculate progress percentage based on time elapsed between current and next prayer
    final progressPercentage = _calculateProgressPercentage(times);

    await _widgetDataService.updateWidgetData(
      fajr: _formatTimeForWidget(times.fajr.time),
      sunrise: _formatTimeForWidget(times.sunrise.time),
      dhuhr: _formatTimeForWidget(times.dhuhr.time),
      asr: _formatTimeForWidget(times.asr.time),
      maghrib: _formatTimeForWidget(times.maghrib.time),
      isha: _formatTimeForWidget(times.isha.time),
      currentPrayer: _capitalizeFirst(times.currentPrayer?.name ?? ''),
      nextPrayer: times.nextPrayerEntity?.name ?? '',
      nextPrayerTime: times.nextPrayerEntity != null
          ? _formatTimeForWidget(times.nextPrayerEntity!.time)
          : '',
      remainingTime: remainingFormatted,
      remainingTimeFormatted: remainingTimeHMS,
      islamicDate: _getIslamicDate(),
      gregorianDate: _getGregorianDate(),
      progressPercentage: progressPercentage,
      location: _locationName,
      latitude: latitude,
      longitude: longitude,
      // Pass localized strings for notification
      localizedNext: _localizationHelper.l10n.notificationNext,
      localizedFajr: _localizationHelper.l10n.fajr,
      localizedDhuhr: _localizationHelper.l10n.dhuhr,
      localizedAsr: _localizationHelper.l10n.asr,
      localizedMaghrib: _localizationHelper.l10n.maghrib,
      localizedIsha: _localizationHelper.l10n.isha,
    );
  }

  /// Get formatted Gregorian date
  String _getGregorianDate() {
    final now = _nowInLocation();
    final weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${weekdays[now.weekday - 1]}, ${months[now.month - 1]} ${now.day} ${now.year}';
  }

  /// Calculate progress percentage for the circular progress bar
  int _calculateProgressPercentage(DailyPrayerTimes times) {
    final now = _nowInLocation();
    final nextPrayerTime = times.nextPrayerEntity?.time;
    if (nextPrayerTime == null) return 0;

    // Get the current prayer start time
    DateTime? currentPrayerTime;
    switch (times.currentPrayer) {
      case PrayerType.fajr:
        currentPrayerTime = times.fajr.time;
        break;
      case PrayerType.dhuhr:
        currentPrayerTime = times.dhuhr.time;
        break;
      case PrayerType.asr:
        currentPrayerTime = times.asr.time;
        break;
      case PrayerType.maghrib:
        currentPrayerTime = times.maghrib.time;
        break;
      case PrayerType.isha:
        currentPrayerTime = times.isha.time;
        break;
      default:
        // Before Fajr, use yesterday's Isha as reference
        currentPrayerTime = times.isha.time.subtract(const Duration(days: 1));
    }

    final totalDuration = nextPrayerTime
        .difference(currentPrayerTime)
        .inSeconds;
    final elapsedDuration = now.difference(currentPrayerTime).inSeconds;

    if (totalDuration <= 0) return 0;
    final percentage = ((elapsedDuration / totalDuration) * 100)
        .clamp(0, 100)
        .toInt();
    return percentage;
  }

  /// Calculate Islamic (Hijri) date from Gregorian date
  String _getIslamicDate() {
    final now = _nowInLocation();
    // Using the Kuwaiti algorithm for Hijri date conversion
    final jd = _gregorianToJulian(now.year, now.month, now.day);
    final hijri = _julianToHijri(jd);
    final monthNames = [
      'Muharram',
      'Safar',
      'Rabi\' al-Awwal',
      'Rabi\' al-Thani',
      'Jumada al-Awwal',
      'Jumada al-Thani',
      'Rajab',
      'Sha\'ban',
      'Ramadan',
      'Shawwal',
      'Dhu al-Qi\'dah',
      'Dhu al-Hijjah',
    ];
    return '${hijri['day']} ${monthNames[hijri['month']! - 1]}, ${hijri['year']}';
  }

  int _gregorianToJulian(int year, int month, int day) {
    if (month <= 2) {
      year -= 1;
      month += 12;
    }
    final a = (year / 100).floor();
    final b = 2 - a + (a / 4).floor();
    return (365.25 * (year + 4716)).floor() +
        (30.6001 * (month + 1)).floor() +
        day +
        b -
        1524;
  }

  Map<String, int> _julianToHijri(int jd) {
    final l = jd - 1948440 + 10632;
    final n = ((l - 1) / 10631).floor();
    final l2 = l - 10631 * n + 354;
    final j =
        ((10985 - l2) / 5316).floor() * ((50 * l2 / 17719).floor()) +
        (l2 / 5670).floor() * ((43 * l2 / 15238).floor());
    final l3 =
        l2 -
        ((30 - j) / 15).floor() * ((17719 * j / 50).floor()) -
        (j / 16).floor() * ((15238 * j / 43).floor()) +
        29;
    final month = (24 * l3 / 709).floor();
    final day = l3 - (709 * month / 24).floor();
    final year = 30 * n + j - 30;
    return {'year': year, 'month': month, 'day': day};
  }

  String _formatTimeForWidget(DateTime time) {
    final hour12 = time.hour == 0
        ? 12
        : (time.hour > 12 ? time.hour - 12 : time.hour);
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour >= 12 ? 'PM' : 'AM';
    return '$hour12:$minute $period';
  }

  String _capitalizeFirst(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  DailyPrayerTimes _calculatePrayerTimes(DateTime date) {
    final Coordinates coordinates = Coordinates(latitude, longitude);
    final CalculationParameters params = _calculationMethod;
    params.madhab = _madhab;

    // Apply high latitude rule if set
    if (_highLatitudeRule != null) {
      params.highLatitudeRule = _highLatitudeRule!;
    }

    final PrayerTimes prayerTimes = PrayerTimes(
      coordinates: coordinates,
      date: date,
      calculationParameters: params,
      precision: true,
    );

    // Use UTC time for currentPrayer/nextPrayer as adhan_dart stores times in UTC
    final DateTime nowUtc = DateTime.now().toUtc();
    final Prayer current = prayerTimes.currentPrayer(date: nowUtc);
    final Prayer next = prayerTimes.nextPrayer(date: nowUtc);

    // Apply timezone conversion, manual corrections and DST adjustments to each prayer time
    // Convert from UTC to the location's timezone (not device's local timezone)
    final fajrTime = _applyDstAdjustment(
      _applyCorrection(
        _convertToLocationTime(prayerTimes.fajr),
        _manualCorrections[PrayerType.fajr] ?? 0,
      ),
    );
    final sunriseTime = _applyDstAdjustment(
      _applyCorrection(
        _convertToLocationTime(prayerTimes.sunrise),
        _manualCorrections[PrayerType.sunrise] ?? 0,
      ),
    );
    final dhuhrTime = _applyDstAdjustment(
      _applyCorrection(
        _convertToLocationTime(prayerTimes.dhuhr),
        _manualCorrections[PrayerType.dhuhr] ?? 0,
      ),
    );
    final asrTime = _applyDstAdjustment(
      _applyCorrection(
        _convertToLocationTime(prayerTimes.asr),
        _manualCorrections[PrayerType.asr] ?? 0,
      ),
    );
    final maghribTime = _applyDstAdjustment(
      _applyCorrection(
        _convertToLocationTime(prayerTimes.maghrib),
        _manualCorrections[PrayerType.maghrib] ?? 0,
      ),
    );
    final ishaTime = _applyDstAdjustment(
      _applyCorrection(
        _convertToLocationTime(prayerTimes.isha),
        _manualCorrections[PrayerType.isha] ?? 0,
      ),
    );

    final PrayerTimeEntity fajrEntity = PrayerTimeEntity(
      type: PrayerType.fajr,
      name: _localizationHelper.l10n.fajr,
      time: fajrTime,
      isCurrent: current == Prayer.fajr,
    );
    final PrayerTimeEntity sunriseEntity = PrayerTimeEntity(
      type: PrayerType.sunrise,
      name: _localizationHelper.l10n.sunrise,
      time: sunriseTime,
      isCurrent: current == Prayer.sunrise,
    );
    final PrayerTimeEntity dhuhrEntity = PrayerTimeEntity(
      type: PrayerType.dhuhr,
      name: _localizationHelper.l10n.dhuhr,
      time: dhuhrTime,
      isCurrent: current == Prayer.dhuhr,
    );
    final PrayerTimeEntity asrEntity = PrayerTimeEntity(
      type: PrayerType.asr,
      name: _localizationHelper.l10n.asr,
      time: asrTime,
      isCurrent: current == Prayer.asr,
    );
    final PrayerTimeEntity sunsetEntity = PrayerTimeEntity(
      type: PrayerType.sunset,
      name: _localizationHelper.l10n.sunset,
      time: maghribTime,
      isCurrent: false,
    );
    final PrayerTimeEntity maghribEntity = PrayerTimeEntity(
      type: PrayerType.maghrib,
      name: _localizationHelper.l10n.maghrib,
      time: maghribTime,
      isCurrent: current == Prayer.maghrib,
    );
    final PrayerTimeEntity ishaEntity = PrayerTimeEntity(
      type: PrayerType.isha,
      name: _localizationHelper.l10n.isha,
      time: ishaTime,
      isCurrent: current == Prayer.isha,
    );

    // Calculate Duha time (10 minutes after sunrise to 10 minutes before dhuhr)
    final duhaStartTime = sunriseTime.add(const Duration(minutes: 10));
    final duhaEndTime = dhuhrTime.subtract(const Duration(minutes: 10));

    // Get current location time and create a comparable DateTime on the same day
    final currentUtc = DateTime.now().toUtc();
    final nowLocal = _applyDstAdjustment(_convertToLocationTime(currentUtc));

    // Compare only time-of-day by creating DateTime objects on the same date
    final todayDate = date;
    final nowOnSameDay = DateTime(
      todayDate.year,
      todayDate.month,
      todayDate.day,
      nowLocal.hour,
      nowLocal.minute,
      nowLocal.second,
    );
    final duhaStartOnSameDay = DateTime(
      todayDate.year,
      todayDate.month,
      todayDate.day,
      duhaStartTime.hour,
      duhaStartTime.minute,
      duhaStartTime.second,
    );
    final duhaEndOnSameDay = DateTime(
      todayDate.year,
      todayDate.month,
      todayDate.day,
      duhaEndTime.hour,
      duhaEndTime.minute,
      duhaEndTime.second,
    );

    // Check if we're viewing today and if current time is in Duha window
    final now = DateTime.now();
    final isToday = date.year == now.year &&
                    date.month == now.month &&
                    date.day == now.day;
    final isInDuhaTime = isToday &&
                         nowOnSameDay.isAfter(duhaStartOnSameDay) &&
                         nowOnSameDay.isBefore(duhaEndOnSameDay);

    final PrayerTimeEntity duhaEntity = PrayerTimeEntity(
      type: PrayerType.duha,
      name: _localizationHelper.l10n.duha,
      time: duhaStartTime,
      isCurrent: isInDuhaTime,
    );

    PrayerTimeEntity? nextEntity;
    final PrayerType? nextType = _mapPrayerToType(next);

    if (nextType != null) {
      nextEntity = switch (nextType) {
        PrayerType.fajr => fajrEntity,
        PrayerType.sunrise => sunriseEntity,
        PrayerType.dhuhr => dhuhrEntity,
        PrayerType.asr => asrEntity,
        PrayerType.maghrib => maghribEntity,
        PrayerType.isha => ishaEntity,
        _ => null,
      };
      // Note: sunset is not usually a 'next' prayer target for Muslims, Maghrib is.
    } else {
      // Next is null, likely after Isha. Next prayer is Tomorrow's Fajr.
      final DateTime tomorrow = date.add(const Duration(days: 1));
      final PrayerTimes tomorrowTimes = PrayerTimes(
        coordinates: coordinates,
        date: tomorrow,
        calculationParameters: params,
        precision: true,
      );

      final tomorrowFajrTime = _applyDstAdjustment(
        _applyCorrection(
          _convertToLocationTime(tomorrowTimes.fajr),
          _manualCorrections[PrayerType.fajr] ?? 0,
        ),
      );

      nextEntity = PrayerTimeEntity(
        type: PrayerType.fajr,
        name: _localizationHelper.l10n.fajr,
        time: tomorrowFajrTime,
        isCurrent: false,
      );
    }

    // Determine current prayer - use Duha if we're in Duha time
    final PrayerType? currentPrayerType = isInDuhaTime
        ? PrayerType.duha
        : _mapPrayerToType(current);

    return DailyPrayerTimes(
      date: date,
      fajr: fajrEntity,
      sunrise: sunriseEntity,
      duha: duhaEntity,
      dhuhr: dhuhrEntity,
      asr: asrEntity,
      sunset: sunsetEntity,
      maghrib: maghribEntity,
      isha: ishaEntity,
      currentPrayer: currentPrayerType,
      nextPrayer: nextEntity,
    );
  }

  PrayerType? _mapPrayerToType(Prayer prayer) {
    switch (prayer) {
      case Prayer.fajr:
        return PrayerType.fajr;
      case Prayer.sunrise:
        return PrayerType.sunrise;
      case Prayer.dhuhr:
        return PrayerType.dhuhr;
      case Prayer.asr:
        return PrayerType.asr;
      case Prayer.maghrib:
        return PrayerType.maghrib;
      case Prayer.isha:
        return PrayerType.isha;
      default:
        return null;
    }
  }

  void dispose() {
    _countdownTimer?.cancel();
    _locationService.locationUpdatedNotifier.removeListener(_onLocationUpdated);
    prayerTimesNotifier.dispose();
    remainingTimeNotifier.dispose();
  }
}
