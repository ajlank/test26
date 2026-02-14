import 'package:equatable/equatable.dart';

class ScheduleDuaEntity extends Equatable {
  final int? id;
  final int duaId;
  final int planId;
  final DateTime? createdAt;

  const ScheduleDuaEntity({
    this.id,
    required this.duaId,
    required this.planId,
    this.createdAt,
  });

  @override
  List<Object?> get props => [id, duaId, planId, createdAt];

  ScheduleDuaEntity copyWith({
    int? id,
    int? duaId,
    int? planId,
    DateTime? createdAt,
  }) {
    return ScheduleDuaEntity(
      id: id ?? this.id,
      duaId: duaId ?? this.duaId,
      planId: planId ?? this.planId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
