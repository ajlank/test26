/// Represents Sunnah items that can be tracked in a journal entry
class SunnahItem {
  final String id;
  final String title;

  const SunnahItem({
    required this.id,
    required this.title,
  });

  /// Predefined list of Sunnah items for tracking
  static const List<SunnahItem> defaultItems = [
    SunnahItem(
      id: 'wudu',
      title: 'Being in the state of Wudu',
    ),
    SunnahItem(
      id: 'ayat_ul_kursi',
      title: 'Recite Ayat-ul Kursi',
    ),
    SunnahItem(
      id: 'miswak',
      title: 'Use Miswak',
    ),
    SunnahItem(
      id: 'dhikr_after_prayer',
      title: 'Reciting Dhikir after prayer',
    ),
    SunnahItem(
      id: 'right_hand',
      title: 'Eating and drinking with right hand',
    ),
  ];

  /// Returns all Sunnah item IDs
  static List<String> get allIds =>
      defaultItems.map((item) => item.id).toList();

  /// Find a Sunnah item by its ID
  static SunnahItem? findById(String id) {
    try {
      return defaultItems.firstWhere((item) => item.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SunnahItem &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
