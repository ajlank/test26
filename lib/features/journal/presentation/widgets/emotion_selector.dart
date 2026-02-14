import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Represents an emotion that can be selected in the journal
class Emotion {
  final String id;
  final String emoji;
  final String label;
  final Color backgroundColor;

  const Emotion({
    required this.id,
    required this.emoji,
    required this.label,
    required this.backgroundColor,
  });

  /// Predefined emotions for the journal
  static const List<Emotion> defaultEmotions = [
    Emotion(
      id: 'gratitude',
      emoji: '\u{1F64F}',
      label: 'Gratitude',
      backgroundColor: Color(0xFF8B6914),
    ),
    Emotion(
      id: 'patience',
      emoji: '\u{1F60C}',
      label: 'Patience',
      backgroundColor: Color(0xFFD2B48C),
    ),
    Emotion(
      id: 'repentant',
      emoji: '\u{1F614}',
      label: 'Repentant',
      backgroundColor: Color(0xFF5C4033),
    ),
    Emotion(
      id: 'hopeful',
      emoji: '\u{2728}',
      label: 'Hopeful',
      backgroundColor: Color(0xFFDAA520),
    ),
    Emotion(
      id: 'worried',
      emoji: '\u{1F61F}',
      label: 'Worried',
      backgroundColor: Color(0xFFFF8C00),
    ),
  ];
}

/// A horizontal list of emotion chips that can be selected/deselected
class EmotionSelector extends StatelessWidget {
  /// The list of emotions to display
  final List<Emotion> emotions;

  /// Currently selected emotion IDs
  final Set<String> selectedEmotionIds;

  /// Callback when the selection changes
  final ValueChanged<Set<String>> onSelectionChanged;

  const EmotionSelector({
    super.key,
    this.emotions = Emotion.defaultEmotions,
    required this.selectedEmotionIds,
    required this.onSelectionChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: paddingH12,
      child: Row(
        children: emotions.map((emotion) {
          final bool isSelected = selectedEmotionIds.contains(emotion.id);
          return Padding(
            padding: const EdgeInsets.only(right: eightPx),
            child: _EmotionChip(
              emotion: emotion,
              isSelected: isSelected,
              onTap: () => _toggleEmotion(emotion.id),
            ),
          );
        }).toList(),
      ),
    );
  }

  void _toggleEmotion(String emotionId) {
    final Set<String> newSelection = Set.from(selectedEmotionIds);
    if (newSelection.contains(emotionId)) {
      newSelection.remove(emotionId);
    } else {
      newSelection.add(emotionId);
    }
    onSelectionChanged(newSelection);
  }
}

class _EmotionChip extends StatelessWidget {
  final Emotion emotion;
  final bool isSelected;
  final VoidCallback onTap;

  const _EmotionChip({
    required this.emotion,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: fourteenPx,
          vertical: eightPx,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? emotion.backgroundColor
              : emotion.backgroundColor.withValues(alpha: 0.2),
          borderRadius: radius20,
          border: isSelected
              ? Border.all(
                  color: emotion.backgroundColor,
                  width: twoPx,
                )
              : Border.all(
                  color: emotion.backgroundColor.withValues(alpha: 0.4),
                  width: onePx,
                ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              emotion.emoji,
              style: TextStyle(
                fontSize: context.bodyLargeFontSize,
              ),
            ),
            gapW6,
            Text(
              emotion.label,
              style: TextStyle(
                fontSize: context.bodySmallFontSize,
                fontWeight: FontWeight.w500,
                color: isSelected
                    ? AppColor.white
                    : themeColor.textPrimaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
