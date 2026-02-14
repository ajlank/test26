/// Firestore Quran item model with compressed field names
/// Field mapping: s=surahId, a=ayahId, f=folderId, t=type, c=color, nt=note, ca=created_at, ua=updated_at
/// Type values: b=bookmark, p=pin, n=note
class FsQuranItem {
  final int s; // surahId (1-114)
  final int a; // ayahId
  final String? f; // folderId (optional)
  final String t; // type: b=bookmark, p=pin, n=note
  final String c; // color (hex without #)
  final String? nt; // note text (only for notes)
  final int ca; // created_at
  final int ua; // updated_at

  const FsQuranItem({
    required this.s,
    required this.a,
    required this.t,
    required this.c,
    required this.ca,
    required this.ua,
    this.f,
    this.nt,
  });

  /// Document ID format: {surah}_{ayah}_{type}
  String get docId => '${s}_${a}_$t';

  factory FsQuranItem.fromMap(Map<String, dynamic> map) {
    return FsQuranItem(
      s: map['s'] as int? ?? 1,
      a: map['a'] as int? ?? 1,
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
      's': s,
      'a': a,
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
  int get surahId => s;
  int get ayahId => a;
  String get type => t;
  String? get folderId => f;
  String? get noteText => nt;
  DateTime get createdAt => DateTime.fromMillisecondsSinceEpoch(ca);
  DateTime get updatedAt => DateTime.fromMillisecondsSinceEpoch(ua);

  bool get isBookmark => t == 'b';
  bool get isPin => t == 'p';
  bool get isNote => t == 'n';

  FsQuranItem copyWith({
    int? s,
    int? a,
    String? f,
    String? t,
    String? c,
    String? nt,
    int? ca,
    int? ua,
  }) {
    return FsQuranItem(
      s: s ?? this.s,
      a: a ?? this.a,
      f: f ?? this.f,
      t: t ?? this.t,
      c: c ?? this.c,
      nt: nt ?? this.nt,
      ca: ca ?? this.ca,
      ua: ua ?? this.ua,
    );
  }
}
