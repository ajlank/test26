import 'dart:math';

import 'package:equatable/equatable.dart';

class DuaEntity extends Equatable {
  final int id;
  final String name;
  final String? topNote;
  final String? content;
  final String? arabicText;
  final String? transliteration;
  final String? translation;
  final String? reference;
  final String? note;
  final int categoryId;
  final int subcategoryId;

  const DuaEntity({
    required this.id,
    required this.name,
    this.content,
    this.topNote,
    this.arabicText,
    this.transliteration,
    this.translation,
    this.reference,
    this.note,
    required this.categoryId,
    required this.subcategoryId,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    topNote,
    content,
    arabicText,
    transliteration,
    translation,
    reference,
    note,
    categoryId,
    subcategoryId,
  ];
}

class DuaDemoData {
  static const List<DuaEntity> sampleDuas = [
    DuaEntity(
      id: 1,
      name: 'Dua when waking up',
      content: null,
      topNote: 'Recite immediately after waking up',
      arabicText:
          'ٱلْحَمْدُ لِلَّهِ ٱلَّذِى أَحْيَانَا بَعْدَ مَآ أَمَاتَنَا وَإِلَيْهِ ٱلنُّشُورُ',
      transliteration:
          'Alhamdu lillahil-lathee ahyana ba\'da ma amatana wa ilayhin-nushur',
      translation:
          'All praise is for Allah who gave us life after having taken it from us and unto Him is the resurrection.',
      reference: 'Sahih al-Bukhari 6312',
      categoryId: 1,
      subcategoryId: 1,
    ),
    DuaEntity(
      id: 2,
      content: null,
      topNote: 'Recite in the morning and evening',
      name: 'Morning remembrance',
      arabicText:
          'أَصْبَحْنَا وَأَصْبَحَ ٱلْمُلْكُ لِلَّهِ وَٱلْحَمْدُ لِلَّهِ، لَآ إِلَٰهَ إِلَّا ٱللَّهُ وَحْدَهُۥ لَا شَرِيكَ لَهُۥ، لَهُ ٱلْمُلْكُ وَلَهُ ٱلْحَمْدُ وَهُوَ عَلَىٰ كُلِّ شَىْءٍۢ قَدِيرٌ',
      transliteration:
          'Asbahna wa asbahal-mulku lillah, walhamdu lillah, la ilaha illallahu wahdahu la sharika lah, lahul-mulku walahul-hamd, wa huwa \'ala kulli shay\'in qadir',
      translation:
          'We have reached the morning and at this very time all sovereignty belongs to Allah. All praise is for Allah. None has the right to be worshipped except Allah, alone, without partner, to Him belongs all sovereignty and praise and He is over all things omnipotent.',
      reference: 'Sahih Muslim 2723',
      categoryId: 1,
      subcategoryId: 1,
    ),
    DuaEntity(
      id: 3,
      name: 'Morning protection',
      content: null,
      topNote: 'Recite 3 times - Protection from all harm',
      arabicText:
          'بِسْمِ ٱللَّهِ ٱلَّذِى لَا يَضُرُّ مَعَ ٱسْمِهِۦ شَىْءٌۭ فِى ٱلْأَرْضِ وَلَا فِى ٱلسَّمَآءِ وَهُوَ ٱلسَّمِيعُ ٱلْعَلِيمُ',
      transliteration:
          'Bismillahil-lathee la yadurru ma\'as-mihi shay\'un fil-ardi wa la fis-sama\', wa huwas-Samee\'ul-\'Aleem',
      translation:
          'In the name of Allah with whose name nothing is harmed on earth nor in the heavens and He is The All-Hearing, The All-Knowing.',
      reference: 'Sunan Abi Dawud 5088',
      note: 'Recite three times in the morning and evening',
      categoryId: 1,
      subcategoryId: 1,
    ),

    DuaEntity(
      id: 4,
      name: 'Evening remembrance',
      content: null,
      topNote: 'Recite after Asr prayer',
      arabicText:
          'أَمْسَيْنَا وَأَمْسَىٰ ٱلْمُلْكُ لِلَّهِ وَٱلْحَمْدُ لِلَّهِ، لَآ إِلَٰهَ إِلَّا ٱللَّهُ وَحْدَهُۥ لَا شَرِيكَ لَهُۥ، لَهُ ٱلْمُلْكُ وَلَهُ ٱلْحَمْدُ وَهُوَ عَلَىٰ كُلِّ شَىْءٍۢ قَدِيرٌ',
      transliteration:
          'Amsayna wa amsal-mulku lillah, walhamdu lillah, la ilaha illallahu wahdahu la sharika lah, lahul-mulku walahul-hamd, wa huwa \'ala kulli shay\'in qadir',
      translation:
          'We have reached the evening and at this very time all sovereignty belongs to Allah. All praise is for Allah. None has the right to be worshipped except Allah, alone, without partner, to Him belongs all sovereignty and praise and He is over all things omnipotent.',
      reference: 'Sahih Muslim 2723',
      categoryId: 1,
      subcategoryId: 2,
    ),
    DuaEntity(
      id: 5,
      name: 'Evening protection',
      content: null,
      topNote: 'Recite 3 times in the evening',
      arabicText:
          'أَعُوذُ بِكَلِمَاتِ ٱللَّهِ ٱلتَّآمَّاتِ مِن شَرِّ مَا خَلَقَ',
      transliteration: 'A\'udhu bikalimatil-lahit-tammati min sharri ma khalaq',
      translation:
          'I seek refuge in the perfect words of Allah from the evil of what He has created.',
      reference: 'Sahih Muslim 2709',
      note: 'Recite three times in the evening',
      categoryId: 1,
      subcategoryId: 2,
    ),

    DuaEntity(
      id: 6,
      name: 'Before sleeping',
      content: null,
      topNote: 'Recite while lying down on bed',
      arabicText: 'بِٱسْمِكَ ٱللَّهُمَّ أَمُوتُ وَأَحْيَا',
      transliteration: 'Bismika Allahumma amutu wa ahya',
      translation: 'In Your name O Allah, I die and I live.',
      reference: 'Sahih al-Bukhari 6324',
      categoryId: 1,
      subcategoryId: 3,
    ),
    DuaEntity(
      id: 7,
      name: 'Ayat al-Kursi before sleep',
      content: null,
      topNote: 'Greatest verse of the Quran - Full protection',
      arabicText:
          'ٱللَّهُ لَآ إِلَٰهَ إِلَّا هُوَ ٱلْحَىُّ ٱلْقَيُّومُ ۚ لَا تَأْخُذُهُۥ سِنَةٌۭ وَلَا نَوْمٌۭ ۚ لَّهُۥ مَا فِى ٱلسَّمَٰوَٰتِ وَمَا فِى ٱلْأَرْضِ',
      transliteration:
          'Allahu la ilaha illa Huwal-Hayyul-Qayyum, la ta\'khudhuhu sinatuw-wala nawm, lahu ma fis-samawati wa ma fil-ard...',
      translation:
          'Allah - there is no deity except Him, the Ever-Living, the Sustainer of existence. Neither drowsiness overtakes Him nor sleep. To Him belongs whatever is in the heavens and whatever is on the earth...',
      reference: 'Surah Al-Baqarah 2:255, Sahih al-Bukhari 2311',
      note:
          'Reciting this before sleep provides protection throughout the night',
      categoryId: 1,
      subcategoryId: 3,
    ),

    DuaEntity(
      id: 8,
      name: 'Surah Al-Falaq',
      content: null,
      topNote: 'Recite 3 times morning & evening - Powerful protection',
      arabicText:
          'قُلْ أَعُوذُ بِرَبِّ ٱلْفَلَقِ ۝ مِن شَرِّ مَا خَلَقَ ۝ وَمِن شَرِّ غَاسِقٍ إِذَا وَقَبَ ۝ وَمِن شَرِّ ٱلنَّفَّٰثَٰتِ فِى ٱلْعُقَدِ ۝ وَمِن شَرِّ حَاسِدٍ إِذَا حَسَدَ',
      transliteration:
          'Qul a\'udhu bi-Rabbil-falaq, min sharri ma khalaq, wa min sharri ghasiqin idha waqab, wa min sharrin-naffathati fil-\'uqad, wa min sharri hasidin idha hasad',
      translation:
          'Say: I seek refuge in the Lord of daybreak, from the evil of that which He created, and from the evil of darkness when it settles, and from the evil of the blowers in knots, and from the evil of an envier when he envies.',
      reference: 'Surah Al-Falaq 113:1-5',
      note: 'One of the two protective surahs (Al-Mu\'awwidhatain)',
      categoryId: 2,
      subcategoryId: 101,
    ),
    DuaEntity(
      id: 9,
      name: 'Surah An-Nas',
      content: null,
      topNote: 'Recite 3 times morning & evening - Protection from Shaytan',
      arabicText:
          'قُلْ أَعُوذُ بِرَبِّ ٱلنَّاسِ ۝ مَلِكِ ٱلنَّاسِ ۝ إِلَٰهِ ٱلنَّاسِ ۝ مِن شَرِّ ٱلْوَسْوَاسِ ٱلْخَنَّاسِ ۝ ٱلَّذِى يُوَسْوِسُ فِى صُدُورِ ٱلنَّاسِ ۝ مِنَ ٱلْجِنَّةِ وَٱلنَّاسِ',
      transliteration:
          'Qul a\'udhu bi-Rabbin-nas, Malikin-nas, Ilahin-nas, min sharril-waswasil-khannas, alladhi yuwaswisu fi sudurin-nas, minal-jinnati wan-nas',
      translation:
          'Say: I seek refuge in the Lord of mankind, the Sovereign of mankind, the God of mankind, from the evil of the retreating whisperer, who whispers into the hearts of mankind, from among the jinn and mankind.',
      reference: 'Surah An-Nas 114:1-6',
      note: 'Protection from whispers of Satan and evil thoughts',
      categoryId: 2,
      subcategoryId: 101,
    ),

    DuaEntity(
      id: 10,
      name: 'Protection from evil eye',
      content: null,
      topNote: 'Recite for children - Sunnah of Prophet (SAW)',
      arabicText:
          'أَعُوذُ بِكَلِمَاتِ ٱللَّهِ ٱلتَّآمَّةِ مِن كُلِّ شَيْطَانٍۢ وَهَآمَّةٍۢ وَمِن كُلِّ عَيْنٍۢ لَّآمَّةٍۢ',
      transliteration:
          'A\'udhu bikalimatil-lahit-tammati min kulli shaytanin wa hammah, wa min kulli \'aynin lammah',
      translation:
          'I seek refuge in the perfect words of Allah from every devil and every poisonous creature, and from every evil eye.',
      reference: 'Sahih al-Bukhari 3371',
      note:
          'The Prophet used to seek refuge with these words for Al-Hasan and Al-Husain',
      categoryId: 2,
      subcategoryId: 102,
    ),
  ];

  /// Get duas by subcategory ID
  static List<DuaEntity> getDuasBySubcategory(int subcategoryId) {
    return sampleDuas
        .where((dua) => dua.subcategoryId == subcategoryId)
        .toList();
  }

  /// Get duas by category ID
  static List<DuaEntity> getDuasByCategory(int categoryId) {
    return sampleDuas.where((dua) => dua.categoryId == categoryId).toList();
  }

  /// Get a single dua by ID
  static DuaEntity? getDuaById(int id) {
    try {
      return sampleDuas.firstWhere((dua) => dua.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get a random dua from the sample data
  /// Used for Daily Dua feature
  static DuaEntity getRandomDua() {
    final random = Random();
    final randomIndex = random.nextInt(sampleDuas.length);
    return sampleDuas[randomIndex];
  }
}
