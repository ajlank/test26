import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/tajweed_rules/data/tajweed_data.dart';
import 'package:one_ummah/features/settings/tajweed_rules/presentation/widgets/tajweed_rule_card.dart';
import 'package:one_ummah/features/settings/tajweed_rules/presentation/widgets/tajweed_stop_symbols_grid.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

/// Page displaying Tajweed color rules and stop symbols
class TajweedRulesPage extends StatelessWidget {
  const TajweedRulesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppThemeColor themeColor = context.colors;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: themeColor.backgroundColor,
      appBar: CustomAppBar(
        title: l10n.tajweedRules,
        centerTitle: false,
        isRoot: false,
      ),
      body: ListView(
        padding: paddingH12,
        children: [
          // Stop Symbols Grid (Waqf Signs)
          const TajweedStopSymbolsGrid(),

          gapH24,

          // Detailed Rules Section Header
          Text(
            l10n.detailedTajweedRules,
            style: theme.textTheme.titleSmall?.copyWith(
              color: themeColor.primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          gapH16,

          // Detailed Rules List
          ...TajweedData.rules.map(
            (TajweedRule rule) => TajweedRuleCard(rule: rule),
          ),

          gapH32,
        ],
      ),
    );
  }
}
