import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/constants/language_constants.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/language_service.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/core/utils/number_utility.dart';
import 'package:one_ummah/core/utils/formatters/time_formatter.dart';

extension ContextExtensions on BuildContext {
  // Language
  LanguageService get _languageService => locate<LanguageService>();

  /// Returns the current language code (e.g., 'en', 'bn')
  String get languageCode => _languageService.locale.languageCode;

  /// Returns true if the app is in Bengali language
  bool get isBengali => languageCode == LanguageConstants.bengali;

  /// Returns true if the app is in English language
  bool get isEnglish => languageCode == LanguageConstants.english;

  /// Returns true if the app is in Arabic language
  bool get isArabic => languageCode == LanguageConstants.arabic;

  // Theme & Colors
  AppThemeColor get colors {
    final extension = Theme.of(this).extension<AppThemeColor>();
    assert(extension != null, 'AppThemeColor not registered in theme!');
    return extension ?? AppThemeColor.light;
  }

  // Localization
  AppLocalizations get locale => AppLocalizations.of(this)!;
  AppLocalizations get l10n => AppLocalizations.of(this)!;

  bool get isDarkMode {
    return Theme.of(this).brightness == Brightness.dark;
  }

  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  // Screen Size
  Size get screenSize => MediaQuery.of(this).size;
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  // Safe Area
  EdgeInsets get viewPadding => MediaQuery.of(this).viewPadding;
  EdgeInsets get viewInsets => MediaQuery.of(this).viewInsets;
  double get bottomPadding => MediaQuery.of(this).viewPadding.bottom;
  double get topPadding => MediaQuery.of(this).viewPadding.top;

  // Navigation
  Future<T?> navigatorPush<T>(Widget page) async {
    if (!mounted) return null;
    FocusScope.of(this).unfocus(disposition: UnfocusDisposition.scope);
    return Navigator.push<T>(
      this,
      MaterialPageRoute<T>(builder: (context) => page),
    );
  }

  /// Navigates to a page with a slide-up animation (like a bottom sheet).
  ///
  /// The page slides up from the bottom of the screen.
  Future<T?> navigatorPushSlideUp<T>(Widget page) async {
    if (!mounted) return null;
    FocusScope.of(this).unfocus(disposition: UnfocusDisposition.scope);
    return Navigator.push<T>(
      this,
      PageRouteBuilder<T>(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const Offset begin = Offset(0.0, 1.0); // Start from bottom
          const Offset end = Offset.zero;
          const Curve curve = Curves.easeOutCubic;

          final Animatable<Offset> tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 250),
      ),
    );
  }

  Future<T?> navigatorPushReplacement<T>(Widget page) async {
    if (!mounted) return null;
    FocusScope.of(this).unfocus(disposition: UnfocusDisposition.scope);
    return Navigator.pushReplacement<T, Object?>(
      this,
      MaterialPageRoute<T>(builder: (context) => page),
    );
  }

  void navigatorPop<T>({T? result}) {
    if (!mounted) return;
    Navigator.pop(this, result);
  }

  Future<T?> navigatorPushNamed<T>(
    String routeName, {
    Object? arguments,
  }) async {
    if (!mounted) return null;
    FocusScope.of(this).unfocus(disposition: UnfocusDisposition.scope);
    return Navigator.pushNamed<T>(this, routeName, arguments: arguments);
  }

  Future<T?> navigatorPushReplacementNamed<T>(
    String routeName, {
    Object? arguments,
  }) async {
    if (!mounted) return null;
    FocusScope.of(this).unfocus(disposition: UnfocusDisposition.scope);
    return Navigator.pushReplacementNamed<T, Object?>(
      this,
      routeName,
      arguments: arguments,
    );
  }

  Future<T?> navigatorPushNamedAndRemoveUntil<T>(
    String routeName,
    bool Function(Route<dynamic>) predicate, {
    Object? arguments,
  }) async {
    if (!mounted) return null;
    FocusScope.of(this).unfocus(disposition: UnfocusDisposition.scope);
    return Navigator.pushNamedAndRemoveUntil<T>(
      this,
      routeName,
      predicate,
      arguments: arguments,
    );
  }

  bool navigatorCanPop() {
    if (!mounted) return false;
    return Navigator.canPop(this);
  }

  void navigatorPopUntil(bool Function(Route<dynamic>) predicate) {
    if (!mounted) return;
    Navigator.popUntil(this, predicate);
  }

  // Bottom Sheet
  Future<T?> showBottomSheet<T>(Widget bottomSheet) async {
    if (!mounted) return null;
    return showModalBottomSheet<T>(
      context: this,
      builder: (context) => bottomSheet,
      backgroundColor: AppColor.transparent,
      isScrollControlled: true,
      useSafeArea: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
    );
  }

  // Snackbar
  void showSnackBar(String message, {Duration? duration}) {
    if (!mounted) return;
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration ?? const Duration(seconds: 2),
      ),
    );
  }

  /// Cached Android SDK version for copy success snackbar
  static int? _cachedAndroidSdkVersion;

  /// Shows a snackbar for copy operations.
  /// On Android 13+ (API 33+), Android shows its own clipboard toast,
  /// so we skip showing our snackbar to avoid duplicate notifications.
  Future<void> showCopySuccessSnackBar(
    String message, {
    Duration? duration,
  }) async {
    if (!mounted) return;

    // On Android 13+ (API 33+), the system shows a clipboard toast automatically
    if (Platform.isAndroid) {
      _cachedAndroidSdkVersion ??=
          (await DeviceInfoPlugin().androidInfo).version.sdkInt;

      if (_cachedAndroidSdkVersion! >= 33) {
        return; // Skip showing snackbar on Android 13+
      }
    }

    if (!mounted) return;
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration ?? const Duration(seconds: 2),
      ),
    );
  }
}

extension StringExtensions on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String capitalizeWords() {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize()).join(' ');
  }

  /// Convert string number to localized format
  String toLocalizedNumber(BuildContext context) {
    final AppLocalizations? localizations = AppLocalizations.of(context);
    return NumberConverter.convertNumber(
      number: this,
      locale: localizations?.localeName ?? LanguageConstants.english,
    );
  }

  /// Converts period string (AM/PM) to localized version
  /// Returns localized "AM" (পূর্বাহ্ন in Bengali) or "PM" (অপরাহ্ন in Bengali)
  String toLocalizedPeriod(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return this;
    final upperCase = toUpperCase();
    if (upperCase == 'AM') {
      return l10n.am;
    } else if (upperCase == 'PM') {
      return l10n.pm;
    }
    return this; // Return original if not AM/PM
  }

  /// Converts time string with AM/PM (e.g., "05:13 AM") to fully localized version
  /// Localizes both numbers and period: "05:13 AM" -> "০৫:১৩ পূর্বাহ্ন" in Bengali
  String toLocalizedTime(BuildContext context) {
    // Split by space to separate time and period
    final parts = trim().split(' ');
    if (parts.isEmpty) return this;

    // Localize the time numbers
    String localizedTime = parts[0].toLocalizedNumber(context);

    // Localize the period if present
    if (parts.length > 1) {
      final localizedPeriod = parts[1].toLocalizedPeriod(context);
      return '$localizedTime $localizedPeriod';
    }

    return localizedTime;
  }

  /// Converts time range string (e.g., "05:13 AM - 06:30 AM") to fully localized version
  /// Localizes both times: "05:13 AM - 06:30 AM" -> "০৫:১৩ পূর্বাহ্ন - ০৬:৩০ পূর্বাহ্ন" in Bengali
  String toLocalizedTimeRange(BuildContext context) {
    // Split by dash to separate start and end times
    final rangeParts = split('-').map((part) => part.trim()).toList();
    if (rangeParts.length != 2) return this;

    // Localize both times
    final startTime = rangeParts[0].toLocalizedTime(context);
    final endTime = rangeParts[1].toLocalizedTime(context);

    return '$startTime - $endTime';
  }
}

extension IntExtensions on int {
  Duration get seconds => Duration(seconds: this);
  Duration get minutes => Duration(minutes: this);
  Duration get hours => Duration(hours: this);
  Duration get days => Duration(days: this);

  // SizedBox helpers
  SizedBox get height => SizedBox(height: toDouble());
  SizedBox get width => SizedBox(width: toDouble());

  /// Convert int to localized string
  String toLocalizedString(BuildContext context) {
    final AppLocalizations? localizations = AppLocalizations.of(context);
    return NumberConverter.convertNumber(
      number: toString(),
      locale: localizations?.localeName ?? LanguageConstants.english,
    );
  }
}

extension DoubleExtensions on double {
  Duration get seconds => Duration(milliseconds: (this * 1000).round());

  // SizedBox helpers
  SizedBox get height => SizedBox(height: this);
  SizedBox get width => SizedBox(width: this);
}

extension ColorExtensions on Color {
  /// Create a color with an alpha value (0-100)
  Color withAlphaInt(int alpha) {
    return withValues(alpha: alpha / 100.0);
  }
}

extension DateTimeExtensions on DateTime {
  /// Returns the localized period (AM/PM) for this DateTime.
  /// Example: For English, returns "AM" or "PM"
  /// For Bengali, returns "পূর্বাহ্ন" or "অপরাহ্ন"
  String getLocalizedPeriod(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return TimeFormatter.getPeriod(
      this,
      amText: l10n?.am ?? 'AM',
      pmText: l10n?.pm ?? 'PM',
    );
  }

  /// Returns the formatted time with localized period.
  /// Example: "09:30 AM" in English, "09:30 পূর্বাহ্ন" in Bengali
  String toLocalizedTimeString(BuildContext context, {bool use24Hour = false}) {
    final l10n = AppLocalizations.of(context);
    return TimeFormatter.formatTime(
      this,
      use24Hour: use24Hour,
      amText: l10n?.am ?? 'AM',
      pmText: l10n?.pm ?? 'PM',
    );
  }
}

extension TimeOfDayExtensions on TimeOfDay {
  /// Returns the formatted time with localized period.
  /// Example: "9:30 AM" in English, "9:30 পূর্বাহ্ন" in Bengali
  String toLocalizedString(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return TimeFormatter.formatTimeOfDay(
      this,
      amText: l10n?.am ?? 'AM',
      pmText: l10n?.pm ?? 'PM',
    );
  }
}

ColorFilter buildColorFilter({
  Color? color,
  BlendMode blendMode = BlendMode.srcATop,
}) => ColorFilter.mode(color ?? Colors.black, blendMode);
