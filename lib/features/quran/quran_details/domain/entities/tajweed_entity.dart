import 'package:flutter/material.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/tajweed_annotation_parser.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/tajweed_rule_config.dart';

class TajweedEntity {
  const TajweedEntity._();

  static String stripTajweedTags(String annotationJson) {
    if (annotationJson.isEmpty) return annotationJson;

    final annotation = TajweedAnnotationParser.parse(annotationJson);
    return annotation?.plainText ?? annotationJson;
  }

  static TextSpan processTajweedText({
    required String annotationJson,
    required bool showTajweed,
  }) {
    final annotation = TajweedAnnotationParser.parse(annotationJson);

    if (annotation == null || !showTajweed || !annotation.hasTajweed) {
      final plainText = annotation?.plainText ?? annotationJson;
      return TextSpan(text: plainText);
    }

    try {
      final List<InlineSpan> spans = [];
      final String word = annotation.word;
      final List<TajweedSegment> segments = annotation.segments;

      final sortedSegments = List<TajweedSegment>.from(segments)
        ..sort((a, b) => a.startIndex.compareTo(b.startIndex));

      int lastIndex = 0;

      for (final segment in sortedSegments) {
        if (segment.startIndex > lastIndex) {
          final plainText = word.substring(lastIndex, segment.startIndex);
          spans.add(TextSpan(text: plainText));
        }

        final rule = segment.rule;
        if (rule != null) {
          final color = TajweedRuleConfig.getColorForRule(rule);
          final segmentText = word.substring(
            segment.startIndex,
            segment.endIndex,
          );

          spans.add(
            TextSpan(
              text: segmentText,
              style: TextStyle(color: color),
            ),
          );
        } else {
          final segmentText = word.substring(
            segment.startIndex,
            segment.endIndex,
          );
          spans.add(TextSpan(text: segmentText));
        }

        lastIndex = segment.endIndex;
      }

      if (lastIndex < word.length) {
        spans.add(TextSpan(text: word.substring(lastIndex)));
      }

      return TextSpan(children: spans);
    } catch (e) {
      final plainText = annotation.plainText;
      return TextSpan(text: plainText);
    }
  }
}
