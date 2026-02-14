/// Model class representing a selection option for settings pages.
class SelectionOption<T> {
  const SelectionOption({
    required this.id,
    required this.title,
    this.subtitle,
    this.description,
  });

  /// Unique identifier for this option
  final T id;

  /// Main title text
  final String title;

  /// Optional subtitle (shown below title)
  final String? subtitle;

  /// Optional description (shown in a separate section)
  final String? description;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SelectionOption<T> && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
