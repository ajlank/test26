import 'package:flutter/material.dart';

/// AppScreen provides responsive sizing utilities based on device screen dimensions.
/// Initialize with AppScreen.setUp(context) at app startup.
class AppScreen {
  AppScreen._();

  static double? _width;
  static double? _height;

  /// Initialize screen dimensions
  static void setUp(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    _height = size.height;
    _width = size.width;
    _resetIfInvalid();
  }

  /// Get current screen width
  static double get width {
    _width ??= 375.0; // Default fallback width
    return _width!;
  }

  /// Get current screen height
  static double get height {
    _height ??= 812.0; // Default fallback height
    return _height!;
  }

  /// Reset dimensions if invalid
  static void _resetIfInvalid() {
    if (_width != null && _height != null) {
      if (_width! < 10 || _height! < 10) {
        _width = null;
        _height = null;
      }
    }
  }

  /// Check if current screen is desktop size
  static bool isDesktop(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    return size.width >= 1024;
  }

  /// Check if current screen is tablet size
  static bool isTablet(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    return size.width >= 600 && size.width < 1024;
  }

  /// Check if current screen is mobile size
  static bool isMobile(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    return size.width < 600;
  }
}

/// Extension for percentage-based width calculations
extension AppScreenWidth on Widget {
  static double? _onePercentWidth;
  double get onePercentWidth {
    const double onePercent = 0.01;
    _onePercentWidth ??= AppScreen.width * onePercent;
    return _onePercentWidth!;
  }

  static double? _twoPercentWidth;
  double get twoPercentWidth {
    const double twoPercent = 0.02;
    _twoPercentWidth ??= AppScreen.width * twoPercent;
    return _twoPercentWidth!;
  }

  static double? _threePercentWidth;
  double get threePercentWidth {
    const double threePercent = 0.03;
    _threePercentWidth ??= AppScreen.width * threePercent;
    return _threePercentWidth!;
  }

  static double? _fourPercentWidth;
  double get fourPercentWidth {
    _fourPercentWidth ??= 4.percentWidth;
    return _fourPercentWidth!;
  }

  static double? _fivePercentWidth;
  double get fivePercentWidth {
    _fivePercentWidth ??= 5.percentWidth;
    return _fivePercentWidth!;
  }

  static double? _sixPercentWidth;
  double get sixPercentWidth {
    const double sixPercent = 0.06;
    _sixPercentWidth ??= AppScreen.width * sixPercent;
    return _sixPercentWidth!;
  }

  static double? _sevenPercentWidth;
  double get sevenPercentWidth {
    const double sevenPercent = 0.07;
    _sevenPercentWidth ??= AppScreen.width * sevenPercent;
    return _sevenPercentWidth!;
  }

  static double? _eightPercentWidth;
  double get eightPercentWidth {
    const double eightPercent = 0.08;
    _eightPercentWidth ??= AppScreen.width * eightPercent;
    return _eightPercentWidth!;
  }

  static double? _tenPercentWidth;
  double get tenPercentWidth {
    const double tenPercentWidth = 0.10;
    _tenPercentWidth ??= AppScreen.width * tenPercentWidth;
    return _tenPercentWidth!;
  }

  static double? _twentyPercentWidth;
  double get twentyPercentWidth {
    const double twentyPercentWidth = 0.20;
    _twentyPercentWidth ??= AppScreen.width * twentyPercentWidth;
    return _twentyPercentWidth!;
  }

  static double? _twentyThreePercentWidth;
  double get twentyThreePercentWidth {
    const double twentyThreePercentWidth = 0.23;
    _twentyThreePercentWidth ??= AppScreen.width * twentyThreePercentWidth;
    return _twentyThreePercentWidth!;
  }

  static double? _twentyFivePercentWidth;
  double get twentyFivePercentWidth {
    const double twentyFivePercentWidth = 0.25;
    _twentyFivePercentWidth ??= AppScreen.width * twentyFivePercentWidth;
    return _twentyFivePercentWidth!;
  }

  static double? _twentySixPercentWidth;
  double get twentySixPercentWidth {
    const double twentySixPercentWidth = 0.26;
    _twentySixPercentWidth ??= AppScreen.width * twentySixPercentWidth;
    return _twentySixPercentWidth!;
  }

  static double? _tweentyEightPercentWidth;
  double get tweentyEightPercentWidth {
    const double tweentyEightPercentWidth = 0.28;
    _tweentyEightPercentWidth ??= AppScreen.width * tweentyEightPercentWidth;
    return _tweentyEightPercentWidth!;
  }

  static double? _thirtyPercentWidth;
  double get thirtyPercentWidth {
    const double thirtyPercentWidth = 0.32;
    _thirtyPercentWidth ??= AppScreen.width * thirtyPercentWidth;
    return _thirtyPercentWidth!;
  }

  static double? _fortyPercentWidth;
  double get fortyPercentWidth {
    const double fortyPercent = 0.40;
    _fortyPercentWidth ??= AppScreen.width * fortyPercent;
    return _fortyPercentWidth!;
  }

  static double? _fiftyPercentWidth;
  double get fiftyPercentWidth {
    const double fiftyPercent = 0.50;
    _fiftyPercentWidth ??= AppScreen.width * fiftyPercent;
    return _fiftyPercentWidth!;
  }

  static double? _fiftyFivePercentWidth;
  double get fiftyFivePercentWidth {
    _fiftyFivePercentWidth ??= 55.percentWidth;
    return _fiftyFivePercentWidth!;
  }

  static double? _sixtyPercentWidth;
  double get sixtyPercentWidth {
    const double sixtyPercent = 0.60;
    _sixtyPercentWidth ??= AppScreen.width * sixtyPercent;
    return _sixtyPercentWidth!;
  }

  static double? _sixtySixPercentWidth;
  double get sixtySixPercentWidth {
    _sixtySixPercentWidth ??= 66.percentWidth;
    return _sixtySixPercentWidth!;
  }

  static double? _seventyPercentWidth;
  double get seventyPercentWidth {
    const double seventyPercent = 0.70;
    _seventyPercentWidth ??= AppScreen.width * seventyPercent;
    return _seventyPercentWidth!;
  }

  static double? _eightyPercentWidth;
  double get eightyPercentWidth {
    const double eightyPercent = 0.80;
    _eightyPercentWidth ??= AppScreen.width * eightyPercent;
    return _eightyPercentWidth!;
  }

  static double? _ninetyPercentWidth;
  double get ninetyPercentWidth {
    const double ninetyPercent = 0.90;
    _ninetyPercentWidth ??= AppScreen.width * ninetyPercent;
    return _ninetyPercentWidth!;
  }

  // Height percentages
  static double? _tenPercentHeight;
  double get tenPercentHeight {
    const double tenPercentHeight = 0.10;
    _tenPercentHeight ??= AppScreen.height * tenPercentHeight;
    return _tenPercentHeight!;
  }

  static double? _twelvePercentHeight;
  double get twelvePercentHeight {
    const double twelvePercent = 0.12;
    _twelvePercentHeight ??= AppScreen.height * twelvePercent;
    return _twelvePercentHeight!;
  }

  static double? _fourteenPercentHeight;
  double get fourteenPercentHeight {
    const double fourteenPercentHeight = 0.14;
    _fourteenPercentHeight ??= AppScreen.height * fourteenPercentHeight;
    return _fourteenPercentHeight!;
  }

  static double? _twentyPercentHeight;
  double get twentyPercentHeight {
    const double twentyPercent = 0.20;
    _twentyPercentHeight ??= AppScreen.height * twentyPercent;
    return _twentyPercentHeight!;
  }

  static double? _fiftyPercentHeight;
  double get fiftyPercentHeight {
    const double fiftyPercent = 0.50;
    _fiftyPercentHeight ??= AppScreen.height * fiftyPercent;
    return _fiftyPercentHeight!;
  }
}

// Responsive pixel values
double? _heightPercent;
double? _widthPercent;
double? appScreenWidthQuarterPercentage;

double _calcPx(num n) {
  appScreenWidthQuarterPercentage ??=
      _calculateAppScreenWidthQuarterPercentage();
  return n * (appScreenWidthQuarterPercentage ?? 0);
}

double _calculateAppScreenWidthQuarterPercentage() {
  return (AppScreen.width / 3.9) / 100;
}

/// Extension for percentage-based dimensions
extension DeviceExt on num {
  double get percentHeight {
    _heightPercent ??= AppScreen.height / 100;
    return this * (_heightPercent ?? 0);
  }

  double get percentWidth {
    _widthPercent ??= AppScreen.width / 100;
    return this * (_widthPercent ?? 0);
  }
}

/// Extension for calculating bottom sheet heights
extension BottomSheetHeightExt on BuildContext {
  /// Calculates the maximum height for a bottom sheet
  /// This accounts for the screen height, status bar padding, and app bar height
  double get maxBottomSheetHeight {
    return 100.percentHeight -
        MediaQuery.of(this).padding.top -
        kToolbarHeight -
        32;
  }
}

// Common pixel values
double? _onePx;
double get onePx {
  _onePx ??= _calcPx(1);
  return _onePx!;
}

double? _twoPx;
double get twoPx {
  _twoPx ??= _calcPx(2);
  return _twoPx!;
}

double? _threePx;
double get threePx {
  _threePx ??= _calcPx(3);
  return _threePx!;
}

double? _fourPx;
double get fourPx {
  _fourPx ??= _calcPx(4);
  return _fourPx!;
}

double? _fivePx;
double get fivePx {
  _fivePx ??= _calcPx(5);
  return _fivePx!;
}

double? _sixPx;
double get sixPx {
  _sixPx ??= _calcPx(6);
  return _sixPx!;
}

double? _sevenPx;
double get sevenPx {
  _sevenPx ??= _calcPx(7);
  return _sevenPx!;
}

double? _eightPx;
double get eightPx {
  _eightPx ??= _calcPx(8);
  return _eightPx!;
}

double? _ninePx;
double get ninePx {
  _ninePx ??= _calcPx(9);
  return _ninePx!;
}

double? _tenPx;
double get tenPx {
  _tenPx ??= _calcPx(10);
  return _tenPx!;
}

double? _elevenPx;
double get elevenPx {
  _elevenPx ??= _calcPx(11);
  return _elevenPx!;
}

double? _twelvePx;
double get twelvePx {
  _twelvePx ??= _calcPx(12);
  return _twelvePx!;
}

double? _thirteenPx;
double get thirteenPx {
  _thirteenPx ??= _calcPx(13);
  return _thirteenPx!;
}

double? _fourteenPx;
double get fourteenPx {
  _fourteenPx ??= _calcPx(14);
  return _fourteenPx!;
}

double? _fifteenPx;
double get fifteenPx {
  _fifteenPx ??= _calcPx(15);
  return _fifteenPx!;
}

double? _sixteenPx;
double get sixteenPx {
  _sixteenPx ??= _calcPx(16);
  return _sixteenPx!;
}

double? _seventeenPx;
double get seventeenPx {
  _seventeenPx ??= _calcPx(17);
  return _seventeenPx!;
}

double? _eighteenPx;
double get eighteenPx {
  _eighteenPx ??= _calcPx(18);
  return _eighteenPx!;
}

double? _nineteenPx;
double get nineteenPx {
  _nineteenPx ??= _calcPx(19);
  return _nineteenPx!;
}

double? _twentyPx;
double get twentyPx {
  _twentyPx ??= _calcPx(20);
  return _twentyPx!;
}

double? _twentyOnePx;
double get twentyOnePx {
  _twentyOnePx ??= _calcPx(21);
  return _twentyOnePx!;
}

double? _twentyTwoPx;
double get twentyTwoPx {
  _twentyTwoPx ??= _calcPx(22);
  return _twentyTwoPx!;
}

double? _twentyThreePx;
double get twentyThreePx {
  _twentyThreePx ??= _calcPx(23);
  return _twentyThreePx!;
}

double? _twentyFourPx;
double get twentyFourPx {
  _twentyFourPx ??= _calcPx(24);
  return _twentyFourPx!;
}

double? _twentyFivePx;
double get twentyFivePx {
  _twentyFivePx ??= _calcPx(25);
  return _twentyFivePx!;
}

double? _twentySixPx;
double get twentySixPx {
  _twentySixPx ??= _calcPx(26);
  return _twentySixPx!;
}

double? _twentySevenPx;
double get twentySevenPx {
  _twentySevenPx ??= _calcPx(27);
  return _twentySevenPx!;
}

double? _thirtyPx;
double get thirtyPx {
  _thirtyPx ??= _calcPx(30);
  return _thirtyPx!;
}

double? _thirtyTwoPx;
double get thirtyTwoPx {
  _thirtyTwoPx ??= _calcPx(32);
  return _thirtyTwoPx!;
}

double? _thirtyFourPx;
double get thirtyFourPx {
  _thirtyFourPx ??= _calcPx(34);
  return _thirtyFourPx!;
}

double? _thirtyFivePx;
double get thirtyFivePx {
  _thirtyFivePx ??= _calcPx(35);
  return _thirtyFivePx!;
}

double? _thirtySevenPx;
double get thirtySevenPx {
  _thirtySevenPx ??= _calcPx(37);
  return _thirtySevenPx!;
}

double? _thirtyNinePx;
double get thirtyNinePx {
  _thirtyNinePx ??= _calcPx(39);
  return _thirtyNinePx!;
}

double? _fortyPx;
double get fortyPx {
  _fortyPx ??= _calcPx(40);
  return _fortyPx!;
}

double? _fortyOnePx;
double get fortyOnePx {
  _fortyOnePx ??= _calcPx(41);
  return _fortyOnePx!;
}

double? _fortyTwoPx;
double get fortyTwoPx {
  _fortyTwoPx ??= _calcPx(42);
  return _fortyTwoPx!;
}

double? _fortyFourPx;
double get fortyFourPx {
  _fortyFourPx ??= _calcPx(44);
  return _fortyFourPx!;
}

double? _fortyFivePx;
double get fortyFivePx {
  _fortyFivePx ??= _calcPx(45);
  return _fortyFivePx!;
}

double? _fortySixPx;
double get fortySixPx {
  _fortySixPx ??= _calcPx(46);
  return _fortySixPx!;
}

double? _fortyEightPx;
double get fortyEightPx {
  _fortyEightPx ??= _calcPx(48);
  return _fortyEightPx!;
}

double? _fiftyPx;
double get fiftyPx {
  _fiftyPx ??= _calcPx(50);
  return _fiftyPx!;
}

double? _fiftyFivePx;
double get fiftyFivePx {
  _fiftyFivePx ??= _calcPx(55);
  return _fiftyFivePx!;
}

double? _sixtyPx;
double get sixtyPx {
  _sixtyPx ??= _calcPx(60);
  return _sixtyPx!;
}

double? _sixtyFourPx;
double get sixtyFourPx {
  _sixtyFourPx ??= _calcPx(64);
  return _sixtyFourPx!;
}

double? _sixtyFivePx;
double get sixtyFivePx {
  _sixtyFivePx ??= _calcPx(65);
  return _sixtyFivePx!;
}

double? _seventyPx;
double get seventyPx {
  _seventyPx ??= _calcPx(70);
  return _seventyPx!;
}

double? _seventyFivePx;
double get seventyFivePx {
  _seventyFivePx ??= _calcPx(75);
  return _seventyFivePx!;
}

double? _eightyPx;
double get eightyPx {
  _eightyPx ??= _calcPx(80);
  return _eightyPx!;
}

double? _eightyFivePx;
double get eightyFivePx {
  _eightyFivePx ??= _calcPx(85);
  return _eightyFivePx!;
}

double? _ninetyPx;
double get ninetyPx {
  _ninetyPx ??= _calcPx(90);
  return _ninetyPx!;
}

double? _ninetyFourPx;
double get ninetyFourPx {
  _ninetyFourPx ??= _calcPx(94);
  return _ninetyFourPx!;
}

double? _ninetyFivePx;
double get ninetyFivePx {
  _ninetyFivePx ??= _calcPx(95);
  return _ninetyFivePx!;
}

double? _hundredPx;
double get hundredPx {
  _hundredPx ??= _calcPx(100);
  return _hundredPx!;
}

double? _hundredThreePx;
double get hundredThreePx {
  _hundredThreePx ??= _calcPx(103);
  return _hundredThreePx!;
}

double? _hundredFivePx;
double get hundredFivePx {
  _hundredFivePx ??= _calcPx(105);
  return _hundredFivePx!;
}

double? _hundredTenPx;
double get hundredTenPx {
  _hundredTenPx ??= _calcPx(110);
  return _hundredTenPx!;
}

double? _hundredTwelvePx;
double get hundredTwelvePx {
  _hundredTwelvePx ??= _calcPx(112);
  return _hundredTwelvePx!;
}

double? _hundredFifteenPx;
double get hundredFifteenPx {
  _hundredFifteenPx ??= _calcPx(115);
  return _hundredFifteenPx!;
}

double? _hundredTwentyPx;
double get hundredTwentyPx {
  _hundredTwentyPx ??= _calcPx(120);
  return _hundredTwentyPx!;
}

double? _hundredFortyPx;
double get hundredFortyPx {
  _hundredFortyPx ??= _calcPx(140);
  return _hundredFortyPx!;
}

double? _hundredFiftyFourPx;
double get hundredFiftyFourPx {
  _hundredFiftyFourPx ??= _calcPx(154);
  return _hundredFiftyFourPx!;
}

double? _hundredSixtyPx;
double get hundredSixtyPx {
  _hundredSixtyPx ??= _calcPx(160);
  return _hundredSixtyPx!;
}

double? _fourHundredPx;
double get fourHundredPx {
  _fourHundredPx ??= _calcPx(400);
  return _fourHundredPx!;
}

// AppBar heights
double? _subtitleAppbarHeight;
double get subtitleAppbarHeight {
  _subtitleAppbarHeight ??= _calcPx(112);
  return _subtitleAppbarHeight!;
}

double? _animationAppbarHeight;
double get animationAppbarHeight {
  _animationAppbarHeight ??= _calcPx(130);
  return _animationAppbarHeight!;
}

// Material Design 3 Font Sizes
double get displayLargeFontSize => 57;
double get displayMediumFontSize => 45;
double get displaySmallFontSize => 33;

double get headlineLargeFontSize => 23;
double get headlineMediumFontSize => 18;
double get headlineSmallFontSize => 17;

double get titleLargeFontSize => 17;
double get titleMediumFontSize => 15;
double get titleSmallFontSize => 13;

double get bodyLargeFontSize => 17;
double get bodyMediumFontSize => 15;
double get bodySmallFontSize => 13;

double get labelLargeFontSize => 17;
double get labelMediumFontSize => 15;
double get labelSmallFontSize => 13;
double get labelExtraSmallFontSize => 11;

double get buttonTextFontSize => 13;

// Arabic/Quran specific font sizes
double get arabicAyahFontSize => 22;

// Standard spacing values (compatibility with old constants)
const double spacing4 = 4.0;
const double spacing8 = 8.0;
const double spacing12 = 12.0;
const double spacing16 = 16.0;
const double spacing20 = 20.0;
const double spacing24 = 24.0;
const double spacing32 = 32.0;
const double spacing48 = 48.0;

// Border radius constants
const double radiusSmall = 8.0;
const double radiusMedium = 12.0;
const double radiusLarge = 16.0;
const double radiusXLarge = 20.0;
