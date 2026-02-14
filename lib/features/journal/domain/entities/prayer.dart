/// Represents the five daily prayers for journal tracking
enum Prayer {
  fajr('Fajr'),
  dhuhr('Dhuhr'),
  asr('Asr'),
  maghrib('Maghrib'),
  isha('Isha');

  const Prayer(this.name);
  final String name;

  /// Returns all five daily prayers in order
  static List<Prayer> get allPrayers => Prayer.values;
}
