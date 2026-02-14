import 'dart:convert';
import 'package:one_ummah/features/quran/quran_details/domain/entities/tajweed_rule_config.dart';

class TajweedSegment {
  const TajweedSegment({
    required this.ruleId,
    required this.startIndex,
    required this.endIndex,
  });

  final int ruleId;
  final int startIndex;
  final int endIndex;

  TajweedRule? get rule => TajweedRule.fromId(ruleId);

  factory TajweedSegment.fromJson(Map<String, dynamic> json) {
    return TajweedSegment(
      ruleId: json['r'] as int,
      startIndex: json['s'] as int,
      endIndex: json['e'] as int,
    );
  }
}

class TajweedAnnotation {
  const TajweedAnnotation({required this.word, required this.segments});

  final String word;
  final List<TajweedSegment> segments;

  static TajweedAnnotation? fromJsonString(String? jsonString) {
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final dynamic decoded = jsonDecode(jsonString);

      if (decoded is! Map<String, dynamic>) return null;

      final String word = decoded['w'] as String? ?? '';
      final List<dynamic>? parts = decoded['p'] as List<dynamic>?;

      if (parts == null || parts.isEmpty) {
        return TajweedAnnotation(word: word, segments: const []);
      }

      final List<TajweedSegment> segments = parts
          .whereType<Map<String, dynamic>>()
          .map((Map<String, dynamic> p) => TajweedSegment.fromJson(p))
          .toList();

      return TajweedAnnotation(word: word, segments: segments);
    } catch (e) {
      return null;
    }
  }

  bool get hasTajweed => segments.isNotEmpty;

  String get plainText => word;
}

class TajweedAnnotationParser {
  const TajweedAnnotationParser._();

  static TajweedAnnotation? parse(String? annotationJson) {
    return TajweedAnnotation.fromJsonString(annotationJson);
  }

  static String extractPlainText(String? annotationJson) {
    final annotation = parse(annotationJson);
    return annotation?.plainText ?? '';
  }

  static bool hasTajweedData(String? annotationJson) {
    final annotation = parse(annotationJson);
    return annotation?.hasTajweed ?? false;
  }
}
