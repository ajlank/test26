import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'quick_action_card.dart';

class QuickAccessCardData {
  final String? iconPath;
  final String title;
  final VoidCallback onTap;

  const QuickAccessCardData({
    this.iconPath,
    required this.title,
    required this.onTap,
  });
}

class QuickActionGrid extends StatelessWidget {
  final List<QuickAccessCardData> cards;
  static const String defaultIconPath = SvgPath.iconBookmark;

  const QuickActionGrid({super.key, required this.cards});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(cards.length * 2 - 1, (index) {
        if (index.isEven) {
          final cardIndex = index ~/ 2;
          return Expanded(
            child: QuickActionCard(
              iconPath: cards[cardIndex].iconPath ?? defaultIconPath,
              title: cards[cardIndex].title,
              onTap: cards[cardIndex].onTap,
            ),
          );
        } else {
          return gapW10;
        }
      }),
    );
  }
}
