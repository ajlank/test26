import 'package:equatable/equatable.dart';

class DuaInfoEntity extends Equatable {
  const DuaInfoEntity({
    required this.id,
    required this.name,
    required this.description,
    this.arabicText,
    this.transliteration,
    this.reference,
    this.category,
  });

  final int id;
  final String name;
  final String description;
  final String? arabicText;
  final String? transliteration;
  final String? reference;
  final String? category;

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    arabicText,
    transliteration,
    reference,
    category,
  ];

  DuaInfoEntity copyWith({
    int? id,
    String? name,
    String? description,
    String? arabicText,
    String? transliteration,
    String? reference,
    String? category,
  }) {
    return DuaInfoEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      arabicText: arabicText ?? this.arabicText,
      transliteration: transliteration ?? this.transliteration,
      reference: reference ?? this.reference,
      category: category ?? this.category,
    );
  }
}

/// Demo data for Dua Info feature
class DuaInfoDemoData {
  static const List<DuaInfoEntity> sampleDuaInfoList = [
    DuaInfoEntity(
      id: 1,
      name: 'দোয়ার গুরুত্ব',
      description: '''
<h3>দোয়ার গুরুত্ব ও ফযীলত</h3>
<p>দোয়া হলো ইবাদতের মূল। আল্লাহ তা'আলা বলেন:</p>
<p class="arabic">وَقَالَ رَبُّكُمُ ٱدۡعُونِيٓ أَسۡتَجِبۡ لَكُمۡ</p>
<p><strong>অর্থ:</strong> "তোমাদের রব বলেন, তোমরা আমাকে ডাকো, আমি তোমাদের ডাকে সাড়া দেব।" (সূরা গাফির: ৬০)</p>
<p>রাসূলুল্লাহ সাল্লাল্লাহু আলাইহি ওয়াসাল্লাম বলেছেন:</p>
<p class="arabic">الدُّعَاءُ هُوَ الْعِبَادَةُ</p>
<p><strong>অর্থ:</strong> "দোয়াই হলো ইবাদত।" (তিরমিযী: ৩৩৭২)</p>
<h4>দোয়ার গুরুত্বপূর্ণ দিকসমূহ:</h4>
<ul>
<li>দোয়া আল্লাহর সাথে সরাসরি সংযোগ স্থাপন করে</li>
<li>দোয়া বান্দার বিনয় ও অসহায়ত্ব প্রকাশ করে</li>
<li>দোয়া তাকদীর পরিবর্তন করতে পারে</li>
<li>দোয়া মুমিনের অস্ত্র</li>
</ul>
''',
      category: 'মৌলিক',
      reference: 'সূরা গাফির: ৬০, তিরমিযী: ৩৩৭২',
    ),
    DuaInfoEntity(
      id: 2,
      name: 'দোয়া কবুলের শর্তসমূহ',
      description: '''
<h3>দোয়া কবুলের শর্তসমূহ</h3>
<p>দোয়া কবুল হওয়ার জন্য কিছু গুরুত্বপূর্ণ শর্ত রয়েছে:</p>
<h4>১. ইখলাস বা একনিষ্ঠতা</h4>
<p>শুধুমাত্র আল্লাহর সন্তুষ্টির জন্য দোয়া করা।</p>
<h4>২. হালাল রিযিক</h4>
<p>হালাল খাওয়া-পরা ও উপার্জন নিশ্চিত করা। হাদীসে এসেছে:</p>
<p class="arabic">أَطِبْ مَطْعَمَكَ تَكُنْ مُسْتَجَابَ الدَّعْوَةِ</p>
<p><strong>অর্থ:</strong> "তোমার খাদ্য পবিত্র করো, তাহলে তোমার দোয়া কবুল হবে।"</p>
<h4>৩. একাগ্রতা</h4>
<p>মনোযোগ সহকারে দোয়া করা এবং দোয়া কবুলের ব্যাপারে দৃঢ় বিশ্বাস রাখা।</p>
<h4>৪. ধৈর্য</h4>
<p>তাড়াহুড়া না করে ধৈর্য সহকারে দোয়া করতে থাকা।</p>
''',
      category: 'আদব',
      reference: 'তাবারানী',
    ),
    DuaInfoEntity(
      id: 3,
      name: 'দোয়ার আদব',
      description: '''
<h3>দোয়ার আদব ও নিয়মাবলী</h3>
<p>দোয়া করার সময় কিছু আদব মেনে চলা উচিত:</p>
<h4>দোয়ার শুরুতে:</h4>
<ul>
<li>আল্লাহর প্রশংসা দিয়ে শুরু করা</li>
<li>রাসূলুল্লাহ ﷺ এর উপর দরূদ পাঠ করা</li>
<li>কিবলামুখী হওয়া</li>
<li>দুই হাত তুলে দোয়া করা</li>
</ul>
<h4>দোয়ার মধ্যে:</h4>
<ul>
<li>আল্লাহর সুন্দর নামসমূহ দিয়ে দোয়া করা</li>
<li>নিজের গুনাহের স্বীকারোক্তি করা</li>
<li>বিনয় ও কাকুতি-মিনতি সহকারে দোয়া করা</li>
</ul>
<h4>দোয়ার শেষে:</h4>
<ul>
<li>আবার দরূদ পাঠ করা</li>
<li>আমীন বলা</li>
<li>মুখে হাত বুলানো</li>
</ul>
''',
      category: 'আদব',
      reference: 'আবু দাউদ, তিরমিযী',
    ),
    DuaInfoEntity(
      id: 4,
      name: 'দোয়া কবুলের সময়',
      description: '''
<h3>দোয়া কবুলের বিশেষ সময়সমূহ</h3>
<p>কিছু সময় আছে যখন দোয়া কবুল হওয়ার সম্ভাবনা বেশি:</p>
<h4>১. রাতের শেষ তৃতীয়াংশ</h4>
<p class="arabic">يَنْزِلُ رَبُّنَا تَبَارَكَ وَتَعَالَى كُلَّ لَيْلَةٍ إِلَى السَّمَاءِ الدُّنْيَا</p>
<p>আল্লাহ প্রতি রাতে দুনিয়ার আসমানে নেমে আসেন এবং বলেন: "কে আমাকে ডাকছে, আমি তার ডাকে সাড়া দেব।"</p>
<h4>২. আযান ও ইকামাতের মধ্যবর্তী সময়</h4>
<h4>৩. সেজদার অবস্থায়</h4>
<p>রাসূলুল্লাহ ﷺ বলেছেন: "বান্দা তার রবের সবচেয়ে নিকটে থাকে যখন সে সেজদারত থাকে।"</p>
<h4>৪. জুমার দিনের বিশেষ মুহূর্ত</h4>
<h4>৫. রমযানের রাত্রিসমূহ</h4>
<h4>৬. লাইলাতুল কদর</h4>
''',
      category: 'সময়',
      reference: 'বুখারী: ১১৪৫, মুসলিম: ৭৫৮',
    ),
    DuaInfoEntity(
      id: 5,
      name: 'দোয়ায় যা বলা উচিত নয়',
      description: '''
<h3>দোয়ায় যেসব বিষয় পরিহার করতে হবে</h3>
<p>দোয়া করার সময় কিছু বিষয় এড়িয়ে চলা উচিত:</p>
<h4>১. সীমালংঘন</h4>
<p>দোয়ায় সীমালংঘন করা ঠিক নয়। যেমন: অসম্ভব কিছু চাওয়া বা গুনাহের জন্য দোয়া করা।</p>
<h4>২. তাড়াহুড়া</h4>
<p>রাসূলুল্লাহ ﷺ বলেছেন: "তোমাদের দোয়া কবুল করা হবে যতক্ষণ না সে তাড়াহুড়া করে এবং বলে: আমি দোয়া করলাম কিন্তু কবুল হলো না।"</p>
<h4>৩. অন্যের অকল্যাণ কামনা</h4>
<p>কোনো মুসলিমের জন্য অন্যায়ভাবে বদ দোয়া করা।</p>
<h4>৪. অমনোযোগিতা</h4>
<p>উদাসীন মনে দোয়া করা।</p>
<h4>৫. ছন্দ মেলানোর চেষ্টা</h4>
<p>দোয়ায় অতিরিক্ত কারুকাজ করা।</p>
''',
      category: 'সতর্কতা',
      reference: 'বুখারী: ৬৩৪০, মুসলিম: ২৭৩৫',
    ),
    DuaInfoEntity(
      id: 6,
      name: 'জিকিরের ফযীলত',
      description: '''
<h3>জিকিরের ফযীলত ও গুরুত্ব</h3>
<p>আল্লাহর জিকির বা স্মরণ অত্যন্ত ফযীলতপূর্ণ আমল:</p>
<p class="arabic">أَلَا بِذِكۡرِ ٱللَّهِ تَطۡمَئِنُّ ٱلۡقُلُوبُ</p>
<p><strong>অর্থ:</strong> "জেনে রাখো, আল্লাহর জিকিরেই অন্তর প্রশান্ত হয়।" (সূরা রা'দ: ২৮)</p>
<h4>জিকিরের উপকারিতা:</h4>
<ul>
<li>অন্তরে প্রশান্তি আনে</li>
<li>শয়তানকে দূরে রাখে</li>
<li>গুনাহ মাফ হয়</li>
<li>মর্যাদা বৃদ্ধি পায়</li>
<li>রিযিক বৃদ্ধি পায়</li>
<li>কিয়ামতের দিন আল্লাহর ছায়ায় স্থান পাওয়া যায়</li>
</ul>
<h4>সহজ কিছু জিকির:</h4>
<ul>
<li>সুবহানাল্লাহ - ৩৩ বার</li>
<li>আলহামদুলিল্লাহ - ৩৩ বার</li>
<li>আল্লাহু আকবার - ৩৪ বার</li>
</ul>
''',
      category: 'জিকির',
      reference: 'সূরা রা\'দ: ২৮, মুসলিম: ২৬৯৮',
    ),
    DuaInfoEntity(
      id: 7,
      name: 'ইস্তিগফারের গুরুত্ব',
      description: '''
<h3>ইস্তিগফার বা ক্ষমা প্রার্থনার গুরুত্ব</h3>
<p>ইস্তিগফার হলো আল্লাহর কাছে ক্ষমা চাওয়া। এর গুরুত্ব অপরিসীম:</p>
<p class="arabic">وَمَن يَعۡمَلۡ سُوٓءًا أَوۡ يَظۡلِمۡ نَفۡسَهُۥ ثُمَّ يَسۡتَغۡفِرِ ٱللَّهَ يَجِدِ ٱللَّهَ غَفُورٗا رَّحِيمٗا</p>
<p><strong>অর্থ:</strong> "যে ব্যক্তি মন্দ কাজ করে বা নিজের উপর জুলুম করে, অতঃপর আল্লাহর কাছে ক্ষমা প্রার্থনা করে, সে আল্লাহকে ক্ষমাশীল ও দয়ালু হিসেবে পাবে।" (সূরা নিসা: ১১০)</p>
<h4>ইস্তিগফারের উপকারিতা:</h4>
<ul>
<li>গুনাহ মাফ হয়</li>
<li>বিপদ দূর হয়</li>
<li>রিযিক বৃদ্ধি পায়</li>
<li>সন্তান-সন্ততি দান করা হয়</li>
<li>জান্নাতে প্রবেশের পথ সুগম হয়</li>
</ul>
<h4>সাইয়িদুল ইস্তিগফার:</h4>
<p class="arabic">اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَهَ إِلَّا أَنْتَ خَلَقْتَنِي وَأَنَا عَبْدُكَ...</p>
''',
      category: 'ইস্তিগফার',
      reference: 'সূরা নিসা: ১১০, বুখারী: ৬৩০৬',
    ),
  ];

  /// Get all dua info items
  static List<DuaInfoEntity> getAllDuaInfo() {
    return sampleDuaInfoList;
  }

  /// Get dua info by ID
  static DuaInfoEntity? getDuaInfoById(int id) {
    try {
      return sampleDuaInfoList.firstWhere((info) => info.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Search dua info by name
  static List<DuaInfoEntity> searchDuaInfo(String query) {
    if (query.isEmpty) return sampleDuaInfoList;
    final lowerQuery = query.toLowerCase();
    return sampleDuaInfoList
        .where(
          (info) =>
              info.name.toLowerCase().contains(lowerQuery) ||
              (info.category?.toLowerCase().contains(lowerQuery) ?? false),
        )
        .toList();
  }

  /// Get dua info by category
  static List<DuaInfoEntity> getDuaInfoByCategory(String category) {
    return sampleDuaInfoList
        .where((info) => info.category == category)
        .toList();
  }

  /// Get all unique categories
  static List<String> getCategories() {
    return sampleDuaInfoList
        .map((info) => info.category)
        .where((cat) => cat != null)
        .cast<String>()
        .toSet()
        .toList();
  }
}
