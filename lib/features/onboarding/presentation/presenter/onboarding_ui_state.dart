import 'package:one_ummah/core/base/base_ui_state.dart';

/// Model class representing an onboarding screen with localization keys
class OnBoardingScreen {
  final String titleKey;
  final String descriptionKey;

  const OnBoardingScreen({
    required this.titleKey,
    required this.descriptionKey,
  });

  /// Screen index constants
  static const int welcomeScreenIndex = 0;
  static const int notificationScreenIndex = 1;
  static const int languageSelectionIndex = 2;
  static const int databaseLoadingIndex = 3;
}

/// UI State for Onboarding screen
/// Immutable state class following MVP architecture
class OnBoardingUiState extends BaseUiState {
  /// Current page index in the onboarding flow
  final int currentIndex;

  /// Progress value for database loading (0-100)
  final double progressValue;

  /// Progress message for database loading
  final String progressMessage;

  /// Selected language index (0 for English, 1 for Bangla)
  final int selectedLanguageIndex;

  /// Whether notification permission is enabled
  final bool isNotificationEnabled;

  /// Whether location permission is enabled
  final bool isLocationEnabled;

  /// Whether this is the first time the user is opening the app
  final bool isFirstTime;

  /// List of onboarding screens with their title and description keys
  static const List<OnBoardingScreen> screenList = [
    OnBoardingScreen(
      titleKey: 'onboardingWelcomeTitle',
      descriptionKey: 'onboardingWelcomeDescription',
    ),
    OnBoardingScreen(
      titleKey: 'onboardingNotificationTitle',
      descriptionKey: 'onboardingNotificationDescription',
    ),
    OnBoardingScreen(
      titleKey: 'onboardingLanguageTitle',
      descriptionKey: 'onboardingLanguageDescription',
    ),
    OnBoardingScreen(
      titleKey: 'onboardingLoadingTitle',
      descriptionKey: 'onboardingLoadingDescription',
    ),
  ];

  const OnBoardingUiState({
    super.isLoading = false,
    super.userMessage,
    this.currentIndex = 0,
    this.progressValue = 0,
    this.progressMessage = '',
    this.selectedLanguageIndex = 0,
    this.isNotificationEnabled = false,
    this.isLocationEnabled = false,
    this.isFirstTime = true,
  });

  /// Factory constructor for initial state
  factory OnBoardingUiState.initial() {
    return const OnBoardingUiState(
      isLoading: false,
      userMessage: null,
      currentIndex: 0,
      progressValue: 0,
      progressMessage: '',
      selectedLanguageIndex: 0,
      isNotificationEnabled: false,
      isLocationEnabled: false,
      isFirstTime: true,
    );
  }

  @override
  OnBoardingUiState copyWith({
    bool? isLoading,
    String? userMessage,
    int? currentIndex,
    double? progressValue,
    String? progressMessage,
    int? selectedLanguageIndex,
    bool? isNotificationEnabled,
    bool? isLocationEnabled,
    bool? isFirstTime,
  }) {
    return OnBoardingUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      currentIndex: currentIndex ?? this.currentIndex,
      progressValue: progressValue ?? this.progressValue,
      progressMessage: progressMessage ?? this.progressMessage,
      selectedLanguageIndex:
          selectedLanguageIndex ?? this.selectedLanguageIndex,
      isNotificationEnabled:
          isNotificationEnabled ?? this.isNotificationEnabled,
      isLocationEnabled: isLocationEnabled ?? this.isLocationEnabled,
      isFirstTime: isFirstTime ?? this.isFirstTime,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    currentIndex,
    progressValue,
    progressMessage,
    selectedLanguageIndex,
    isNotificationEnabled,
    isLocationEnabled,
    isFirstTime,
  ];
}
