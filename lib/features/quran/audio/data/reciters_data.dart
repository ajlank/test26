import 'package:one_ummah/features/quran/audio/domain/entities/reciter_entity.dart';

/// Static data for the 20 most popular Quran reciters
/// IDs match the Quran-Majeed database for compatibility with quranmazid.com audio servers
class RecitersData {
  RecitersData._();

  /// Default reciter (Mishari Rashid Alafasy)
  static const ReciterEntity defaultReciter = ReciterEntity(
    id: 4,
    name: 'Mishari Rashid Alafasy',
    imagePath: 'assets/images/reciters/Mishary Rashid Alafasy.png',
  );

  /// List of 20 most popular reciters
  static const List<ReciterEntity> popularReciters = [
    ReciterEntity(
      id: 4,
      name: 'Mishari Rashid Alafasy',
      imagePath: 'assets/images/reciters/Mishary Rashid Alafasy.png',
    ),
    ReciterEntity(
      id: 1,
      name: 'Abdul Basit (Mujawwad)',
      imagePath: 'assets/images/reciters/Abdul Baset [Mujawwad].png',
    ),
    ReciterEntity(
      id: 2,
      name: 'Abdur-Rahman as-Sudais',
      imagePath: 'assets/images/reciters/Abdur-Rahman as-Sudais.png',
    ),
    ReciterEntity(
      id: 3,
      name: 'Abu Bakr al-Shatri',
      imagePath: 'assets/images/reciters/Abu Bakr al-Shatri.png',
    ),
    ReciterEntity(
      id: 5,
      name: 'Hani ar-Rifai',
      imagePath: 'assets/images/reciters/Hani ar-Rifai.png',
    ),
    ReciterEntity(
      id: 6,
      name: 'Khaleel Al-Husary',
      imagePath: 'assets/images/reciters/Khaleel Al-Husary.png',
    ),
    ReciterEntity(
      id: 7,
      name: 'Maher al-Muaiqly',
      imagePath: 'assets/images/reciters/Maher al-Muaiqly.png',
    ),
    ReciterEntity(
      id: 8,
      name: 'Saad al-Ghamdi',
      imagePath: 'assets/images/reciters/Saad al-Ghamdi.png',
    ),
    ReciterEntity(
      id: 9,
      name: 'Saood Ash Shuraym',
      imagePath: 'assets/images/reciters/Saood Ash Shuraym.png',
    ),
    ReciterEntity(
      id: 10,
      name: 'Siddiq al-Minshawi (Mujawwad)',
      imagePath: 'assets/images/reciters/Siddiq al-Minshawi [Mujawwad].png',
    ),
    ReciterEntity(
      id: 11,
      name: 'Muhammad Ayyub',
      imagePath: 'assets/images/reciters/dummy_reciter.png',
    ),
    ReciterEntity(
      id: 12,
      name: 'Abdullah Basfar',
      imagePath: 'assets/images/reciters/dummy_reciter.png',
    ),
    ReciterEntity(
      id: 13,
      name: 'Yasser Al-Dosari',
      imagePath: 'assets/images/reciters/dummy_reciter.png',
    ),
    ReciterEntity(
      id: 14,
      name: 'Nasser Al-Qatami',
      imagePath: 'assets/images/reciters/dummy_reciter.png',
    ),
    ReciterEntity(
      id: 15,
      name: 'Ahmad Al-Ajmi',
      imagePath: 'assets/images/reciters/dummy_reciter.png',
    ),
    ReciterEntity(
      id: 16,
      name: 'Fares Abbad',
      imagePath: 'assets/images/reciters/dummy_reciter.png',
    ),
    ReciterEntity(
      id: 17,
      name: 'Muhammad Al-Luhaidan',
      imagePath: 'assets/images/reciters/dummy_reciter.png',
    ),
    ReciterEntity(
      id: 18,
      name: 'Bandar Baleela',
      imagePath: 'assets/images/reciters/dummy_reciter.png',
    ),
    ReciterEntity(
      id: 19,
      name: 'Ali Al-Hudhaifi',
      imagePath: 'assets/images/reciters/dummy_reciter.png',
    ),
    ReciterEntity(
      id: 20,
      name: 'Ibrahim Al-Akhdar',
      imagePath: 'assets/images/reciters/dummy_reciter.png',
    ),
  ];

  /// Get reciter by ID
  static ReciterEntity? getReciterById(int id) {
    try {
      return popularReciters.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Search reciters by name
  static List<ReciterEntity> searchReciters(String query) {
    if (query.isEmpty) return popularReciters;
    final lowerQuery = query.toLowerCase();
    return popularReciters
        .where((r) => r.name.toLowerCase().contains(lowerQuery))
        .toList();
  }
}
