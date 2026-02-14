/// Firestore sync metadata model
/// Tracks last sync timestamps for each content type
class FsSyncMeta {
  final int lq; // last_quran_sync
  final int lh; // last_hadith_sync
  final int ld; // last_dua_sync
  final int lf; // last_folders_sync
  final int v; // schema_version

  const FsSyncMeta({
    required this.lq,
    required this.lh,
    required this.ld,
    required this.lf,
    required this.v,
  });

  factory FsSyncMeta.initial() {
    return const FsSyncMeta(lq: 0, lh: 0, ld: 0, lf: 0, v: 1);
  }

  factory FsSyncMeta.fromMap(Map<String, dynamic> map) {
    return FsSyncMeta(
      lq: map['lq'] as int? ?? 0,
      lh: map['lh'] as int? ?? 0,
      ld: map['ld'] as int? ?? 0,
      lf: map['lf'] as int? ?? 0,
      v: map['v'] as int? ?? 1,
    );
  }

  Map<String, dynamic> toMap() => {
    'lq': lq,
    'lh': lh,
    'ld': ld,
    'lf': lf,
    'v': v,
  };

  int get lastQuranSync => lq;
  int get lastHadithSync => lh;
  int get lastDuaSync => ld;
  int get lastFoldersSync => lf;
  int get schemaVersion => v;

  FsSyncMeta copyWith({int? lq, int? lh, int? ld, int? lf, int? v}) {
    return FsSyncMeta(
      lq: lq ?? this.lq,
      lh: lh ?? this.lh,
      ld: ld ?? this.ld,
      lf: lf ?? this.lf,
      v: v ?? this.v,
    );
  }
}
