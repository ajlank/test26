import 'package:flutter/material.dart';

/// Color constants for the Qiblah Compass widget.
///
/// This class consolidates all hardcoded colors used in the compass UI
/// to ensure consistency and easy theming.
class QiblahCompassColors {
  QiblahCompassColors._();

  // Brown palette - used for compass base and frame
  static const Color darkBrown = Color(0xFF4A3728);
  static const Color veryDarkBrown = Color(0xFF2C1810);
  static const Color nearlyBlack = Color(0xFF1A0F0A);
  static const Color mediumBrown = Color(0xFF8B7355);
  static const Color darkerBrown = Color(0xFF6B5344);
  static const Color deepBrown = Color(0xFF3D2817);
  static const Color lightBrown = Color(0xFFAA9070);

  // Neutral palette - used for compass face
  static const Color cream = Color(0xFFF5E6D3);
  static const Color beige = Color(0xFFD4C4B0);

  // Accent colors - used for indicators and highlights
  static const Color red = Color(0xFFC62828);
  static const Color gold = Color(0xFFD4AF37);
  static const Color darkGold = Color(0xFF8B6914);

  // Dark colors - used for Kaaba icon and shadows
  static const Color darkGray = Color(0xFF1A1A1A);
}
