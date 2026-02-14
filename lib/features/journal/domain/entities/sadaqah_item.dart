/// Represents Sadaqah items that can be tracked in a journal entry
class SadaqahItem {
  final String id;
  final String title;

  const SadaqahItem({
    required this.id,
    required this.title,
  });

  /// Predefined list of Sadaqah items for tracking
  static const List<SadaqahItem> defaultItems = [
    SadaqahItem(
      id: 'give_water',
      title: 'Giving Water to the Thirsty',
    ),
    SadaqahItem(
      id: 'smile',
      title: 'Smile at your Muslim Brother & Sister',
    ),
    SadaqahItem(
      id: 'good_word',
      title: 'Offer a Good Word',
    ),
    SadaqahItem(
      id: 'remove_harmful',
      title: 'Remove Harmful Objects from the Path',
    ),
    SadaqahItem(
      id: 'assist_someone',
      title: 'Assist Someone in Need',
    ),
    SadaqahItem(
      id: 'plant_trees',
      title: 'Sow seeds and planting trees',
    ),
    SadaqahItem(
      id: 'forbid_evil',
      title: 'Do Good Deeds and Forbid Evil',
    ),
    SadaqahItem(
      id: 'good_deeds',
      title: 'Perform Good Deeds',
    ),
    SadaqahItem(
      id: 'dhikr',
      title: 'Recite SubhanAllah, Alhamdulillah',
    ),
  ];

  /// Returns all Sadaqah item IDs
  static List<String> get allIds =>
      defaultItems.map((item) => item.id).toList();

  /// Find a Sadaqah item by its ID
  static SadaqahItem? findById(String id) {
    try {
      return defaultItems.firstWhere((item) => item.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SadaqahItem &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
