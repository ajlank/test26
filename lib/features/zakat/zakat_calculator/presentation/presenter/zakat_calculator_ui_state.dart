import 'package:one_ummah/core/base/base_ui_state.dart';

/// Immutable UI state for Zakat Calculator feature
class ZakatCalculatorUiState extends BaseUiState {
  final ZakatStep currentStep;
  final bool shouldAnimate;
  final bool isForward;
  final double zakatableWealth;
  final double totalZakat;
  final double nisabValue;
  final double goldPricePerGram;
  final double silverPricePerGram;

  const ZakatCalculatorUiState({
    required super.isLoading,
    super.userMessage,
    this.currentStep = ZakatStep.personalAssets,
    this.shouldAnimate = true,
    this.isForward = true,
    this.zakatableWealth = 0.0,
    this.totalZakat = 0.0,
    this.nisabValue = 87480.0,
    this.goldPricePerGram = 0.0,
    this.silverPricePerGram = 0.0,
  });

  /// Factory for initial state
  factory ZakatCalculatorUiState.initial() {
    return const ZakatCalculatorUiState(isLoading: false);
  }

  /// Copy with method for immutable state updates
  @override
  ZakatCalculatorUiState copyWith({
    bool? isLoading,
    String? userMessage,
    ZakatStep? currentStep,
    bool? shouldAnimate,
    bool? isForward,
    double? zakatableWealth,
    double? totalZakat,
    double? nisabValue,
    double? goldPricePerGram,
    double? silverPricePerGram,
  }) {
    return ZakatCalculatorUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      currentStep: currentStep ?? this.currentStep,
      shouldAnimate: shouldAnimate ?? this.shouldAnimate,
      isForward: isForward ?? this.isForward,
      zakatableWealth: zakatableWealth ?? this.zakatableWealth,
      totalZakat: totalZakat ?? this.totalZakat,
      nisabValue: nisabValue ?? this.nisabValue,
      goldPricePerGram: goldPricePerGram ?? this.goldPricePerGram,
      silverPricePerGram: silverPricePerGram ?? this.silverPricePerGram,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    currentStep,
    shouldAnimate,
    isForward,
    zakatableWealth,
    totalZakat,
    nisabValue,
    goldPricePerGram,
    silverPricePerGram,
  ];
}

/// Navigation steps for Zakat Calculator
enum ZakatStep {
  personalAssets,
  businessSoleProprietorship,
  jointProprietorship,
  zakatableAssetsInvested,
  resultScreen,
  entireReport,
}
