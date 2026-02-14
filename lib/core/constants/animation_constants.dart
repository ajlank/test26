/// Animation duration constants for consistent timing across the app
class AnimationDurations {
  AnimationDurations._();

  /// Quick animations (200ms) - for micro-interactions
  static const Duration quick = Duration(milliseconds: 200);

  /// Normal animations (300ms) - standard transitions
  static const Duration normal = Duration(milliseconds: 300);

  /// Medium animations (400ms)
  static const Duration medium = Duration(milliseconds: 400);

  /// Slow animations (450ms) - for emphasis
  static const Duration slow = Duration(milliseconds: 450);

  /// Extended animations (1200ms) - for complex sequences
  static const Duration extended = Duration(milliseconds: 1200);
}
