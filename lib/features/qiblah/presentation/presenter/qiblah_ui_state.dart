import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/qiblah/domain/entities/qiblah_direction.dart';

enum CompassAccuracyLevel { unknown, low, medium, high }

class QiblahUiState extends BaseUiState {
  final QiblahDirection? qiblahDirection;
  final bool hasCompass;
  final bool isCalibrationNeeded;
  final bool showCalibrationOverlay;
  final CompassAccuracyLevel accuracyLevel;
  final String? errorMessage;

  const QiblahUiState({
    required super.isLoading,
    super.userMessage,
    this.qiblahDirection,
    this.hasCompass = false,
    this.isCalibrationNeeded = false,
    this.showCalibrationOverlay = false,
    this.accuracyLevel = CompassAccuracyLevel.unknown,
    this.errorMessage,
  });

  factory QiblahUiState.initial() {
    return const QiblahUiState(
      isLoading: true,
      qiblahDirection: null,
      hasCompass: false,
      isCalibrationNeeded: false,
      showCalibrationOverlay: false,
      accuracyLevel: CompassAccuracyLevel.unknown,
      errorMessage: null,
    );
  }

  double get compassRotation => qiblahDirection?.currentHeading ?? 0;

  double get needleRotation => qiblahDirection?.rotationAngle ?? 0;

  bool get isReady => !isLoading && qiblahDirection != null;

  bool get isAligned => qiblahDirection?.isAligned ?? false;

  @override
  QiblahUiState copyWith({
    bool? isLoading,
    String? userMessage,
    QiblahDirection? qiblahDirection,
    bool? hasCompass,
    bool? isCalibrationNeeded,
    bool? showCalibrationOverlay,
    CompassAccuracyLevel? accuracyLevel,
    String? errorMessage,
  }) {
    return QiblahUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      qiblahDirection: qiblahDirection ?? this.qiblahDirection,
      hasCompass: hasCompass ?? this.hasCompass,
      isCalibrationNeeded: isCalibrationNeeded ?? this.isCalibrationNeeded,
      showCalibrationOverlay:
          showCalibrationOverlay ?? this.showCalibrationOverlay,
      accuracyLevel: accuracyLevel ?? this.accuracyLevel,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    qiblahDirection,
    hasCompass,
    isCalibrationNeeded,
    showCalibrationOverlay,
    accuracyLevel,
    errorMessage,
  ];
}
