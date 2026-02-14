import 'dart:async';

import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/services/compass_service.dart';
import 'package:one_ummah/core/services/location_service.dart';
import 'package:one_ummah/features/qiblah/domain/use_cases/get_qiblah_direction_usecase.dart';
import 'package:one_ummah/features/qiblah/presentation/presenter/qiblah_ui_state.dart';

class QiblahPresenter extends BasePresenter<QiblahUiState>
    with CommonPresenterMixin<QiblahUiState> {
  final GetQiblahDirectionUseCase _getQiblahDirectionUseCase;
  final CompassService _compassService;
  final LocationService _locationService;

  StreamSubscription<CompassReading>? _compassSubscription;

  QiblahPresenter({
    required GetQiblahDirectionUseCase getQiblahDirectionUseCase,
    required CompassService compassService,
    required LocationService locationService,
  }) : _getQiblahDirectionUseCase = getQiblahDirectionUseCase,
       _compassService = compassService,
       _locationService = locationService;

  @override
  final Obs<QiblahUiState> uiState = Obs<QiblahUiState>(
    QiblahUiState.initial(),
  );

  @override
  QiblahUiState get currentUiState => uiState.value;

  @override
  void onInit() {
    super.onInit();
    _initialize();
  }

  Future<void> _initialize() async {
    _locationService.initializeLocation();
    await _compassService.initialize();

    final hasCompass = _compassService.hasCompassSensor;

    uiState.value = currentUiState.copyWith(
      hasCompass: hasCompass,
      isLoading: false,
    );

    if (hasCompass) {
      _startCompassListening();
    } else {
      _calculateStaticQiblah();
    }

    _locationService.locationUpdatedNotifier.addListener(_onLocationUpdated);
  }

  void _onLocationUpdated() {
    if (isClosed) return;
    if (!_compassService.hasCompassSensor) {
      _calculateStaticQiblah();
    }
  }

  void _startCompassListening() {
    _compassSubscription?.cancel();
    _compassSubscription = _compassService.compassStream.listen(
      _onCompassUpdate,
      onError: (_) {
        uiState.value = currentUiState.copyWith(
          hasCompass: false,
          errorMessage: 'Compass sensor error',
        );
        _calculateStaticQiblah();
      },
    );
  }

  void _onCompassUpdate(CompassReading reading) {
    if (isClosed) return;

    final qiblahDirection = _getQiblahDirectionUseCase(
      latitude: _locationService.latitude,
      longitude: _locationService.longitude,
      currentHeading: reading.heading,
      accuracy: reading.accuracy,
    );

    final accuracyLevel = _getAccuracyLevel(reading.accuracy);

    uiState.value = currentUiState.copyWith(
      qiblahDirection: qiblahDirection,
      isCalibrationNeeded: reading.needsCalibration,
      accuracyLevel: accuracyLevel,
    );
  }

  void _calculateStaticQiblah() {
    final qiblahDirection = _getQiblahDirectionUseCase(
      latitude: _locationService.latitude,
      longitude: _locationService.longitude,
      currentHeading: 0,
      accuracy: null,
    );

    uiState.value = currentUiState.copyWith(
      qiblahDirection: qiblahDirection,
      accuracyLevel: CompassAccuracyLevel.unknown,
    );
  }

  CompassAccuracyLevel _getAccuracyLevel(double? accuracy) {
    if (accuracy == null) return CompassAccuracyLevel.unknown;
    if (accuracy <= 5) return CompassAccuracyLevel.high;
    if (accuracy <= 15) return CompassAccuracyLevel.medium;
    return CompassAccuracyLevel.low;
  }

  void startCompass() {
    if (_compassService.hasCompassSensor) {
      _compassService.startListening();
      _startCompassListening();
    }
  }

  void stopCompass() {
    _compassSubscription?.cancel();
    _compassService.stopListening();
  }

  void showCalibration() {
    uiState.value = currentUiState.copyWith(showCalibrationOverlay: true);
  }

  void hideCalibration() {
    uiState.value = currentUiState.copyWith(showCalibrationOverlay: false);
  }

  @override
  void onClose() {
    _compassSubscription?.cancel();
    _locationService.locationUpdatedNotifier.removeListener(_onLocationUpdated);
    super.onClose();
  }
}
