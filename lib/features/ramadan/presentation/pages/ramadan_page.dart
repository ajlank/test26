import 'package:flutter/material.dart';

import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/ramadan/presentation/widgets/ramadan_countdown_widget.dart';
import 'package:one_ummah/features/ramadan/presentation/widgets/ramadan_calendar_widget.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

class RamadanPage extends StatelessWidget {
  const RamadanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final AppLocalizations l10n = context.l10n;

    return Scaffold(
      backgroundColor: themeColor.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColor.homeAppBarBgColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColor.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          l10n.ramadan,
          style: context.textTheme.titleLarge?.copyWith(
            color: AppColor.white,
            fontWeight: FontWeight.bold,
            fontSize: context.titleLargeFontSize,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: paddingH12,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              gapH16,
              // Ramadan Countdown
              const RamadanCountdownWidget(),
              gapH20,
              // Ramadan Calendar
              const RamadanCalendarWidget(),
              gapH20,
            ],
          ),
        ),
      ),
    );
  }
}
