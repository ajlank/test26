import 'package:flutter/material.dart';

/// Represents emotions that can be tracked in a journal entry
enum Emotion {
  gratitude(
    label: 'Gratitude',
    emoji: '🙏',
    color: Color(0xFFD4A373),
  ),
  patience(
    label: 'Patience',
    emoji: '😌',
    color: Color(0xFFCD853F),
  ),
  repentant(
    label: 'Repentant',
    emoji: '😔',
    color: Color(0xFF8B4513),
  ),
  hopeful(
    label: 'Hopeful',
    emoji: '⭐',
    color: Color(0xFFFFD700),
  ),
  worried(
    label: 'Worried',
    emoji: '😟',
    color: Color(0xFFFFA500),
  );

  const Emotion({
    required this.label,
    required this.emoji,
    required this.color,
  });

  final String label;
  final String emoji;
  final Color color;

  /// Returns all available emotions
  static List<Emotion> get allEmotions => Emotion.values;
}
