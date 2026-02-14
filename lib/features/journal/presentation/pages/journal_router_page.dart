import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/journal/domain/repositories/journal_repository.dart';
import 'package:one_ummah/features/journal/presentation/pages/journal_home_page.dart';
import 'package:one_ummah/features/journal/presentation/pages/journal_welcome_page.dart';

/// Router page that checks onboarding status and navigates accordingly.
///
/// If user has completed onboarding (set a monthly goal), navigates to JournalHomePage.
/// Otherwise, shows the JournalWelcomePage for first-time onboarding.
class JournalRouterPage extends StatefulWidget {
  const JournalRouterPage({super.key});

  @override
  State<JournalRouterPage> createState() => _JournalRouterPageState();
}

class _JournalRouterPageState extends State<JournalRouterPage> {
  @override
  void initState() {
    super.initState();
    _checkOnboardingStatus();
  }

  Future<void> _checkOnboardingStatus() async {
    final hasCompleted = await locate<JournalRepository>().hasCompletedOnboarding();
    if (!mounted) return;

    if (hasCompleted) {
      context.navigatorPushReplacement(const JournalHomePage());
    } else {
      context.navigatorPushReplacement(const JournalWelcomePage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
