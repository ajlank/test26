/// Firestore Hadith item model with compressed field names
/// Field mapping: b=bookName, ch=chapterId, h=hadithId, f=folderId, t=type, c=color, nt=note, ca=created_at, ua=updated_at
class FsHadithItem {
  final String b; // bookName
  final int ch; // chapterId
  final int h; // hadithId
  final String? f; // folderId
  final String t; // type: b=bookmark, p=pin, n=note
  final String c; // color
  final String? nt; // note text
  final int ca; // created_at
  final int ua; // updated_at

  const FsHadithItem({
    required this.b,
    required this.ch,
    required this.h,
    required this.t,
    required this.c,
    required this.ca,
    required this.ua,
    this.f,
    this.nt,
  });

  /// Document ID format: {book}_{chapter}_{hadith}_{type}
  String get docId => '${b}_${ch}_${h}_$t';

  factory FsHadithItem.fromMap(Map<String, dynamic> map) {
    return FsHadithItem(
      b: map['b'] as String? ?? '',
      ch: map['ch'] as int? ?? 0,
      h: map['h'] as int? ?? 0,
      t: map['t'] as String? ?? 'b',
      c: map['c'] as String? ?? 'FF2196F3',
      ca: map['ca'] as int? ?? DateTime.now().millisecondsSinceEpoch,
      ua: map['ua'] as int? ?? DateTime.now().millisecondsSinceEpoch,
      f: map['f'] as String?,
      nt: map['nt'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'b': b,
      'ch': ch,
      'h': h,
      't': t,
      'c': c,
      'ca': ca,
      'ua': ua,
    };
    if (f != null) map['f'] = f;
    if (nt != null) map['nt'] = nt;
    return map;
  }

  // Convenience getters
  String get bookName => b;
  int get chapterId => ch;
  int get hadithId => h;
  String get type => t;
  String? get folderId => f;
  String? get noteText => nt;
  DateTime get createdAt => DateTime.fromMillisecondsSinceEpoch(ca);
  DateTime get updatedAt => DateTime.fromMillisecondsSinceEpoch(ua);

  bool get isBookmark => t == 'b';
  bool get isPin => t == 'p';
  bool get isNote => t == 'n';

  FsHadithItem copyWith({
    String? b,
    int? ch,
    int? h,
    String? f,
    String? t,
    String? c,
    String? nt,
    int? ca,
    int? ua,
  }) {
    return FsHadithItem(
      b: b ?? this.b,
      ch: ch ?? this.ch,
      h: h ?? this.h,
      f: f ?? this.f,
      t: t ?? this.t,
      c: c ?? this.c,
      nt: nt ?? this.nt,
      ca: ca ?? this.ca,
      ua: ua ?? this.ua,
    );
  }
}
