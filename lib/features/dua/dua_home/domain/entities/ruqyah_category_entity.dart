import 'package:equatable/equatable.dart';

class RuqyahCategoryEntity extends Equatable {
  final int id;
  final String type;
  final String name;
  final String? icon;
  final int duaCount;
  final int subcategoryCount;

  const RuqyahCategoryEntity({
    required this.id,
    required this.type,
    required this.name,
    this.icon,
    this.duaCount = 0,
    this.subcategoryCount = 0,
  });

  @override
  List<Object?> get props => [id, type, name, icon, duaCount, subcategoryCount];
}

class RuqyahSubcategoryEntity extends Equatable {
  final int id;
  final String type;
  final String name;
  final int? categoryId;
  final int topicCount;

  const RuqyahSubcategoryEntity({
    required this.id,
    required this.type,
    required this.name,
    this.categoryId,
    this.topicCount = 0,
  });

  @override
  List<Object?> get props => [id, type, name, categoryId, topicCount];
}

class RuqyahInstantEntity extends Equatable {
  final int id;
  final int? topicId;
  final String? topicName;
  final String name;
  final String? content;
  final String? arabicText;
  final String? transliteration;
  final String? translation;
  final String? reference;
  final String? audio;
  final int? categoryId;
  final int? subcategoryId;

  const RuqyahInstantEntity({
    required this.id,
    required this.name,
    this.topicId,
    this.topicName,
    this.content,
    this.arabicText,
    this.transliteration,
    this.translation,
    this.reference,
    this.audio,
    this.categoryId,
    this.subcategoryId,
  });

  @override
  List<Object?> get props => [
    id,
    topicId,
    topicName,
    name,
    content,
    arabicText,
    transliteration,
    translation,
    reference,
    audio,
    categoryId,
    subcategoryId,
  ];
}

/// Entity for ruqyah detail (educational topics)
class RuqyahDetailEntity extends Equatable {
  final int id;
  final int? topicId;
  final String? topicName;
  final String? text;
  final int? categoryId;
  final int? subcategoryId;

  const RuqyahDetailEntity({
    required this.id,
    this.topicId,
    this.topicName,
    this.text,
    this.categoryId,
    this.subcategoryId,
  });

  @override
  List<Object?> get props => [
    id,
    topicId,
    topicName,
    text,
    categoryId,
    subcategoryId,
  ];
}
