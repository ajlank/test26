import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/shared/components/toasts/flutter_toast/toast_utility.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/domain/entities/daily_prayer_times.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/services/prayer_times_service.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/formatters/time_formatter.dart';
import 'package:one_ummah/features/home/domain/entities/update_info_entity.dart';
import 'package:one_ummah/features/home/domain/use_cases/get_update_info_usecase.dart';
import 'package:one_ummah/features/home/presentation/widgets/update_dialog.dart';
import 'package:one_ummah/features/home/domain/use_cases/get_daily_content_usecase.dart';
import 'package:one_ummah/core/services/language_service.dart';
import 'package:one_ummah/features/home/domain/use_cases/get_announcement_usecase.dart';
import 'package:one_ummah/features/home/domain/use_cases/close_announcement_usecase.dart';
import 'package:one_ummah/features/home/presentation/presenter/home_ui_state.dart';
import 'package:one_ummah/features/qiblah/domain/entities/qiblah_direction.dart';
import 'package:one_ummah/features/qiblah/domain/use_cases/get_qiblah_direction_usecase.dart';
import 'package:one_ummah/core/services/location_service.dart';
import 'package:one_ummah/core/services/compass_service.dart';
import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/can_track_prayer_usecase.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/get_daily_tracker_usecase.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/toggle_prayer_completion_usecase.dart';

class HomePresenter extends BasePresenter<HomeUiState>
    with CommonPresenterMixin<HomeUiState> {
  late final PrayerTimesService _prayerTimesService;
  late final LocationService _locationService;
  late final CompassService _compassService;
  GetQiblahDirectionUseCase? _getQiblahDirectionUseCase;
  GetDailyTrackerUseCase? _getDailyTrackerUseCase;
  TogglePrayerCompletionUseCase? _togglePrayerCompletionUseCase;
  CanTrackPrayerUseCase? _canTrackPrayerUseCase;
  GetDailyContentUseCase? _getDailyContentUseCase;
  LanguageService? _languageService;
  GetUpdateInfoUseCase? _getUpdateInfoUseCase;
  GetAnnouncementUseCase? _getAnnouncementUseCase;
  CloseAnnouncementUseCase? _closeAnnouncementUseCase;
  StreamSubscription<DailyTrackerSummary>? _trackerSubscription;
  StreamSubscription<CompassReading>? _compassSubscription;

  @override
  final Obs<HomeUiState> uiState = Obs<HomeUiState>(HomeUiState.initial());

  @override
  HomeUiState get currentUiState => uiState.value;

  ValueNotifier<Duration> get countdownNotifier =>
      _prayerTimesService.remainingTimeNotifier;

  @override
  void onInit() {
    super.onInit();
    _prayerTimesService = locate<PrayerTimesService>();
    _locationService = locate<LocationService>();
    _compassService = locate<CompassService>();

    _initializePrayerService();
    _initializeTracker();
    _initializeAnnouncement();
    _initializeQiblah();
    _initializeUpdateCheck();
  }

  Future<void> _initializePrayerService() async {
    await _prayerTimesService.initialize();
    _updatePrayerTimesState();
    _prayerTimesService.prayerTimesNotifier.addListener(
      _updatePrayerTimesState,
    );
  }

  void _initializeQiblah() {
    try {
      _getQiblahDirectionUseCase = locate<GetQiblahDirectionUseCase>();
      _locationService.initializeLocation();
      _compassService.initialize();

      _calculateQiblah();
      _locationService.locationUpdatedNotifier.addListener(_onLocationUpdated);

      if (_compassService.hasCompassSensor) {
        _startCompassListening();
      }
    } catch (e) {
      // Qiblah features not registered yet
    }
  }

  void _initializeUpdateCheck() {
    try {
      _getUpdateInfoUseCase = locate<GetUpdateInfoUseCase>();
      // Delay the check to let UI settle
      Future.delayed(const Duration(seconds: 4), () {
        _checkForUpdate();
      });
    } catch (e) {
      // Update check not registered yet, skip
    }
  }

  Future<void> _checkForUpdate() async {
    if (_getUpdateInfoUseCase == null || isClosed) return;
    try {
      final updateInfo = await _getUpdateInfoUseCase!();
      if (isClosed) return;
      if (updateInfo.askToUpdate) {
        // We need a valid context to show dialog
        // Use WidgetsBinding to get the context safely
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final context = Get.context;
          if (context != null && context.mounted) {
            UpdateDialog.show(context, updateInfo);
          }
        });
      }
    } catch (e) {
      // Silently fail - don't block app usage
    }
  }

  void _onLocationUpdated() {
    if (isClosed) return;
    _calculateQiblah();
  }

  void _startCompassListening() {
    _compassSubscription?.cancel();
    _compassSubscription = _compassService.compassStream.listen((reading) {
      if (isClosed) return;
      _calculateQiblah(heading: reading.heading, accuracy: reading.accuracy);
    });
  }

  void _calculateQiblah({double heading = 0, double? accuracy}) {
    if (_getQiblahDirectionUseCase == null) return;

    final QiblahDirection qiblahDirection = _getQiblahDirectionUseCase!(
      latitude: _locationService.latitude,
      longitude: _locationService.longitude,
      currentHeading: heading,
      accuracy: accuracy,
    );

    uiState.value = currentUiState.copyWith(qiblahDirection: qiblahDirection);
  }

  void _initializeTracker() {
    try {
      _getDailyTrackerUseCase = locate<GetDailyTrackerUseCase>();
      _togglePrayerCompletionUseCase = locate<TogglePrayerCompletionUseCase>();
      _canTrackPrayerUseCase = locate<CanTrackPrayerUseCase>();
      _loadTodayTracker();
      _setupTrackerWatcher();
    } catch (e) {
      // Tracker not initialized yet, skip
    }

    // Try to get daily content use case
    try {
      _getDailyContentUseCase = locate<GetDailyContentUseCase>();
      _languageService = locate<LanguageService>();
      _loadDailyContent();
    } catch (e) {
      // Daily content use case not registered yet
    }
  }

  void _initializeAnnouncement() {
    try {
      _getAnnouncementUseCase = locate<GetAnnouncementUseCase>();
      _closeAnnouncementUseCase = locate<CloseAnnouncementUseCase>();
      _fetchAnnouncement();
    } catch (e) {
      // Announcement features not registered yet
    }
  }

  void _fetchAnnouncement() {
    if (_getAnnouncementUseCase == null) return;
    _getAnnouncementUseCase!(
      onAnnouncement: (announcement) {
        if (isClosed) return;
        uiState.value = currentUiState.copyWith(announcement: announcement);
      },
    );
  }

  Future<void> closeAnnouncement({bool userSeen = false}) async {
    if (_closeAnnouncementUseCase == null) return;
    await _closeAnnouncementUseCase!(userSeen: userSeen);
    if (!isClosed) {
      uiState.value = currentUiState.copyWith(announcement: null);
    }
  }

  Future<void> _loadDailyContent() async {
    if (_getDailyContentUseCase == null) return;

    uiState.value = currentUiState.copyWith(isDailyContentLoading: true);

    try {
      final languageCode = _languageService?.locale.languageCode ?? 'en';
      final content = await _getDailyContentUseCase!(languageCode: languageCode);

      if (isClosed) return;
      uiState.value = currentUiState.copyWith(
        dailyContent: content,
        isDailyContentLoading: false,
      );
    } catch (e) {
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(isDailyContentLoading: false);
    }
  }

  Future<void> _loadTodayTracker() async {
    if (_getDailyTrackerUseCase == null) return;
    try {
      final tracker = await _getDailyTrackerUseCase!(DateTime.now());
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(trackerSummary: tracker);
    } catch (e) {
      // Silently fail
    }
  }

  void _setupTrackerWatcher() {
    if (_getDailyTrackerUseCase == null) return;
    _trackerSubscription?.cancel();
    _trackerSubscription = _getDailyTrackerUseCase!
        .watch(DateTime.now())
        .listen((tracker) {
          if (isClosed) return;
          uiState.value = currentUiState.copyWith(trackerSummary: tracker);
        });
  }

  Future<void> togglePrayerCompletion(PrayerType prayerType) async {
    if (_togglePrayerCompletionUseCase == null) return;
    try {
      await _togglePrayerCompletionUseCase!(
        date: DateTime.now(),
        prayerType: prayerType,
      );
    } catch (e) {
      // Silently fail
    }
  }

  /// Check if a prayer can be tracked for today
  bool canTrackPrayer(PrayerType prayerType) {
    if (_canTrackPrayerUseCase == null) return false;
    // Use location time for accurate comparison with prayer times
    final locationTime = _prayerTimesService.currentLocationTime;
    return _canTrackPrayerUseCase!(
      prayerType: prayerType,
      selectedDate: locationTime,
      currentTime: locationTime,
      prayerTimes: currentUiState.prayerTimes,
    );
  }

  void _updatePrayerTimesState() {
    if (isClosed) return;
    final DailyPrayerTimes? prayerTimes =
        _prayerTimesService.currentPrayerTimes;
    if (prayerTimes != currentUiState.prayerTimes) {
      uiState.value = currentUiState.copyWith(prayerTimes: prayerTimes);
    }
  }

  String formatCountdown(Duration duration) =>
      TimeFormatter.formatCountdown(duration);

  @override
  void onClose() {
    _trackerSubscription?.cancel();
    _compassSubscription?.cancel();
    _prayerTimesService.prayerTimesNotifier.removeListener(
      _updatePrayerTimesState,
    );
    _locationService.locationUpdatedNotifier.removeListener(_onLocationUpdated);
    super.onClose();
  }

  /// Toggle banner expansion state
  void toggleBannerExpansion() {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(
      isBannerExpanded: !currentUiState.isBannerExpanded,
    );
  }

  /// Change bottom navigation bar index
  void changeTabIndex(int index) {
    uiState.value = currentUiState.copyWith(currentIndex: index);
  }

  /// Handle back button behavior for HomePage
  Future<bool> showExitDialog(BuildContext context) async {
    final bool currentlyAtHome = currentUiState.currentIndex == 0;
    // Show warning only on Android and when on home tab
    final bool showWarningToCloseApp = currentlyAtHome && Platform.isAndroid;
    if (showWarningToCloseApp) {
      return _handleClosingAppWarning(context);
    }
    return true;
  }

  Future<bool> _handleClosingAppWarning(BuildContext context) async {
    if (currentUiState.isBackPressedOnce) {
      SystemNavigator.pop();
      return true;
    } else {
      uiState.value = currentUiState.copyWith(isBackPressedOnce: true);
      final l10n = context.l10n;

      ToastUtility.showCustomToast(
        message: l10n.pressBackAgainToExit,
        duration: const Duration(seconds: 2),
      );

      await Future.delayed(const Duration(seconds: 2));
      if (!isClosed) {
        uiState.value = currentUiState.copyWith(isBackPressedOnce: false);
      }
      return false;
    }
  }

  /// Set navigation bar index explicitly (used for back navigation)
  Future<void> setNavBarIndex(int index) async {
    uiState.value = currentUiState.copyWith(currentIndex: index);
  }

  Future<void> onCheckIfNeedForceUpdate({
    required void Function(UpdateInfoEntity) onForceUpdate,
  }) async {
    if (_getUpdateInfoUseCase == null) return;
    await Future<void>.delayed(const Duration(seconds: 4));
    try {
      final updateInfo = await _getUpdateInfoUseCase!();
      if (updateInfo.askToUpdate) {
        onForceUpdate(updateInfo);
      }
    } catch (e) {
      // Silently fail
    }
  }
}
