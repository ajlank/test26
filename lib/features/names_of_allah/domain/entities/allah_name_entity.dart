import 'package:equatable/equatable.dart';

class AllahNameEntity extends Equatable {
  final int id;
  final String arabic;
  final String transliteration;
  final String meaning;
  final String explanation;

  const AllahNameEntity({
    required this.id,
    required this.arabic,
    required this.transliteration,
    required this.meaning,
    required this.explanation,
  });

  @override
  List<Object?> get props => [
    id,
    arabic,
    transliteration,
    meaning,
    explanation,
  ];
}
