import 'package:flutter/material.dart';

/// Firestore folder model with compressed field names
/// Field mapping: n=name, c=color, ca=created_at, ua=updated_at
class FsFolder {
  final String id;
  final String n; // name
  final String c; // color (hex without #)
  final int ca; // created_at (milliseconds)
  final int ua; // updated_at (milliseconds)

  const FsFolder({
    required this.id,
    required this.n,
    required this.c,
    required this.ca,
    required this.ua,
  });

  factory FsFolder.fromMap(String id, Map<String, dynamic> map) {
    return FsFolder(
      id: id,
      n: map['n'] as String? ?? '',
      c: map['c'] as String? ?? 'FF2196F3',
      ca: map['ca'] as int? ?? DateTime.now().millisecondsSinceEpoch,
      ua: map['ua'] as int? ?? DateTime.now().millisecondsSinceEpoch,
    );
  }

  Map<String, dynamic> toMap() => {'n': n, 'c': c, 'ca': ca, 'ua': ua};

  String get name => n;
  Color get color => Color(int.parse('FF$c', radix: 16));
  DateTime get createdAt => DateTime.fromMillisecondsSinceEpoch(ca);
  DateTime get updatedAt => DateTime.fromMillisecondsSinceEpoch(ua);

  FsFolder copyWith({String? id, String? n, String? c, int? ca, int? ua}) {
    return FsFolder(
      id: id ?? this.id,
      n: n ?? this.n,
      c: c ?? this.c,
      ca: ca ?? this.ca,
      ua: ua ?? this.ua,
    );
  }
}
