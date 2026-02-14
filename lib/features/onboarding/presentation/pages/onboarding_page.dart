import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:one_ummah/features/onboarding/presentation/pages/app_intro_page.dart';
import 'package:one_ummah/features/onboarding/presentation/pages/database_loading_page.dart';
import 'package:one_ummah/features/onboarding/presentation/pages/language_selection_page.dart';
import 'package:one_ummah/features/onboarding/presentation/pages/notification_permission_page.dart';
import 'package:one_ummah/features/onboarding/presentation/presenter/onboarding_presenter.dart';

/// Main onboarding container page that manages the PageView navigation.
///
/// This page contains:
/// - A PageView with NeverScrollableScrollPhysics for controlled navigation
/// - Skip button in the top-right corner (hidden on database loading screen)
/// - Multiple onboarding screens:
///   - Screen 0: AppIntroPage (Welcome/Intro)
///   - Screen 1: NotificationPermissionPage (Notification permission request)
///   - Screen 2: LanguageSelectionPage (Language selection)
///   - Screen 3: DatabaseLoadingPage (Database initialization)
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late final OnBoardingPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = Get.put(OnBoardingPresenter());
    // Hide status bar and navigation bar for full screen onboarding experience
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    Get.delete<OnBoardingPresenter>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // Main PageView
          Obx(() {
            final currentIndex = _presenter.currentUiState.currentIndex;
            return PageView(
              controller: _presenter.pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (index) =>
                  _presenter.onScreenChanges(index, context),
              children: [
                // Screen 0: Welcome/Intro
                AppIntroPage(
                  isActive: currentIndex == 0,
                  onNext: () => _presenter.onTapNextButton(context),
                  onSkip: () => _presenter.skipOnboarding(context),
                ),
                // Screen 1: Notification Permission
                NotificationPermissionPage(
                  isActive: currentIndex == 1,
                  onNext: () => _presenter.onTapNextButton(context),
                  onSkip: () => _presenter.goToNextPage(),
                ),
                // Screen 2: Language Selection
                LanguageSelectionPage(
                  isActive: currentIndex == 2,
                  initialLanguageCode:
                      _presenter.currentUiState.selectedLanguageIndex == 0
                      ? 'en'
                      : 'bn',
                  onLanguageSelected: (languageCode) {
                    final index = languageCode == 'en' ? 0 : 1;
                    _presenter.selectLanguage(index);
                    _presenter.onTapNextButton(context);
                  },
                  onSkip: () => _presenter.skipOnboarding(context),
                ),
                // Screen 3: Database Loading
                DatabaseLoadingPage(
                  isActive: currentIndex == 3,
                  progress: _presenter.currentUiState.progressValue / 100,
                  progressMessage: _presenter.currentUiState.progressMessage,
                  isComplete: _presenter.currentUiState.progressValue >= 100,
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
