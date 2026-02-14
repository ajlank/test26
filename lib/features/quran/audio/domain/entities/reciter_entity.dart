import 'package:equatable/equatable.dart';

/// Entity representing a Quran reciter
class ReciterEntity extends Equatable {
  final int id;
  final String name;
  final String? imagePath;

  const ReciterEntity({required this.id, required this.name, this.imagePath});

  /// Creates a copy with optional field overrides
  ReciterEntity copyWith({int? id, String? name, String? imagePath}) {
    return ReciterEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  /// Create from JSON map
  factory ReciterEntity.fromJson(Map<String, dynamic> json) {
    return ReciterEntity(
      id: json['id'] as int,
      name: json['name'] as String,
      imagePath: json['imagePath'] as String?,
    );
  }

  /// Convert to JSON map
  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'imagePath': imagePath};
  }

  @override
  List<Object?> get props => [id, name, imagePath];

  @override
  String toString() => 'ReciterEntity(id: $id, name: $name)';
}
