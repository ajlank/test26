/// Constants for Hadith scroll behavior and UI configuration
abstract class HadithScrollConstants {
  /// Maximum number of retry attempts when waiting for scroll controller to attach
  static const int maxRetries = 10;

  /// Delay between scroll retry attempts
  static const Duration scrollRetryDelay = Duration(milliseconds: 50);

  /// Duration for scroll animation
  static const Duration scrollAnimationDuration = Duration(milliseconds: 300);

  /// Default alignment offset from top of viewport for hadith details screen
  /// (0.05 = 5% from top) - provides comfortable padding from top edge
  static const double detailsScrollAlignment = 0.05;

  /// Default alignment offset from top of viewport for hadith list screen
  /// (0.12 = 12% from top) - allows space for section headers
  static const double listScrollAlignment = 0.12;
}
