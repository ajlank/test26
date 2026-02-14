/// Enum representing different types of avatars that can be displayed
/// in the content card header.
enum AvatarType {
  /// Displays a numbered or text-based avatar (e.g., "1", "2", "A")
  numbered,

  /// Displays the first letter of a name in a circular avatar
  letter,

  /// Displays an SVG icon inside a circular avatar
  svgIcon,

  /// Displays a Material Icon inside a circular avatar
  materialIcon,

  /// No avatar is displayed
  none,
}
