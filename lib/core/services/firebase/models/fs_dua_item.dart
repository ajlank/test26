/// Firestore Dua item model with compressed field names
/// Field mapping: d=duaId, f=folderId, t=type, c=color, nt=note, ca=created_at, ua=updated_at
class FsDuaItem {
  final int d; // duaId
  final String? f; // folderId
  final String t; // type: b=bookmark, p=pin, n=note
  final String c; // color
  final String? nt; // note text
  final int ca; // created_at
  final int ua; // updated_at

  const FsDuaItem({
    required this.d,
    required this.t,
    required this.c,
    required this.ca,
    required this.ua,
    this.f,
    this.nt,
  });

  /// Document ID format: {duaId}_{type}
  String get docId => '${d}_$t';

  factory FsDuaItem.fromMap(Map<String, dynamic> map) {
    return FsDuaItem(
      d: map['d'] as int? ?? 0,
      t: map['t'] as String? ?? 'b',
      c: map['c'] as String? ?? 'FF2196F3',
      ca: map['ca'] as int? ?? DateTime.now().millisecondsSinceEpoch,
      ua: map['ua'] as int? ?? DateTime.now().millisecondsSinceEpoch,
      f: map['f'] as String?,
      nt: map['nt'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{'d': d, 't': t, 'c': c, 'ca': ca, 'ua': ua};
    if (f != null) map['f'] = f;
    if (nt != null) map['nt'] = nt;
    return map;
  }

  // Convenience getters
  int get duaId => d;
  String get type => t;
  String? get folderId => f;
  String? get noteText => nt;
  DateTime get createdAt => DateTime.fromMillisecondsSinceEpoch(ca);
  DateTime get updatedAt => DateTime.fromMillisecondsSinceEpoch(ua);

  bool get isBookmark => t == 'b';
  bool get isPin => t == 'p';
  bool get isNote => t == 'n';

  FsDuaItem copyWith({
    int? d,
    String? f,
    String? t,
    String? c,
    String? nt,
    int? ca,
    int? ua,
  }) {
    return FsDuaItem(
      d: d ?? this.d,
      f: f ?? this.f,
      t: t ?? this.t,
      c: c ?? this.c,
      nt: nt ?? this.nt,
      ca: ca ?? this.ca,
      ua: ua ?? this.ua,
    );
  }
}
