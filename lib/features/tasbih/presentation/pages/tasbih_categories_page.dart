import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/tasbih/domain/entities/tasbih_category.dart';
import 'package:one_ummah/features/tasbih/presentation/pages/tasbih_counter_page.dart';
import 'package:one_ummah/features/tasbih/presentation/widgets/tasbih_category_card.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

class TasbihCategoriesPage extends StatelessWidget {
  const TasbihCategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final categories = _getTasbihCategories();

    return Scaffold(
      backgroundColor: context.colors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColor.homeAppBarBgColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColor.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          l10n.tasbihCategories,
          style: TextStyle(
            color: AppColor.white,
            fontWeight: FontWeight.bold,
            fontSize: context.titleLargeFontSize,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(sixteenPx),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return TasbihCategoryCard(
            category: category,
            title: _getLocalizedTitle(l10n, category.titleKey),
            meaning: _getLocalizedMeaning(l10n, category.meaningKey),
            onTap: () => _navigateToCounter(context, category, l10n),
          );
        },
      ),
    );
  }

  void _navigateToCounter(
    BuildContext context,
    TasbihCategory category,
    AppLocalizations l10n,
  ) {
    context.navigatorPush(
      TasbihCounterPage(
        category: category,
        title: _getLocalizedTitle(l10n, category.titleKey),
        meaning: _getLocalizedMeaning(l10n, category.meaningKey),
      ),
    );
  }

  String _getLocalizedTitle(AppLocalizations l10n, String key) {
    switch (key) {
      case 'subhanAllah':
        return l10n.subhanAllah;
      case 'alhamdulillah':
        return l10n.alhamdulillah;
      case 'allahuAkbar':
        return l10n.allahuAkbar;
      case 'laIlahaIllallah':
        return l10n.laIlahaIllallah;
      case 'astaghfirullah':
        return l10n.astaghfirullah;
      case 'subhanAllahWaBihamdihi':
        return l10n.subhanAllahWaBihamdihi;
      default:
        return key;
    }
  }

  String _getLocalizedMeaning(AppLocalizations l10n, String key) {
    switch (key) {
      case 'subhanAllahMeaning':
        return l10n.subhanAllahMeaning;
      case 'alhamdulillahMeaning':
        return l10n.alhamdulillahMeaning;
      case 'allahuAkbarMeaning':
        return l10n.allahuAkbarMeaning;
      case 'laIlahaIllallahMeaning':
        return l10n.laIlahaIllallahMeaning;
      case 'astaghfirullahMeaning':
        return l10n.astaghfirullahMeaning;
      case 'subhanAllahWaBihamdihiMeaning':
        return l10n.subhanAllahWaBihamdihiMeaning;
      default:
        return key;
    }
  }

  List<TasbihCategory> _getTasbihCategories() {
    return const [
      TasbihCategory(
        id: 'subhanallah',
        arabicText: 'سُبْحَانَ اللَّهِ',
        titleKey: 'subhanAllah',
        meaningKey: 'subhanAllahMeaning',
        color: Color(0xFF17B9A6),
        defaultTarget: 33,
      ),
      TasbihCategory(
        id: 'alhamdulillah',
        arabicText: 'الْحَمْدُ لِلَّهِ',
        titleKey: 'alhamdulillah',
        meaningKey: 'alhamdulillahMeaning',
        color: Color(0xFF4989E9),
        defaultTarget: 33,
      ),
      TasbihCategory(
        id: 'allahuakbar',
        arabicText: 'اللَّهُ أَكْبَرُ',
        titleKey: 'allahuAkbar',
        meaningKey: 'allahuAkbarMeaning',
        color: Color(0xFF8450EC),
        defaultTarget: 34,
      ),
      TasbihCategory(
        id: 'lailahaillallah',
        arabicText: 'لَا إِلَهَ إِلَّا اللَّهُ',
        titleKey: 'laIlahaIllallah',
        meaningKey: 'laIlahaIllallahMeaning',
        color: Color(0xFF288061),
        defaultTarget: 100,
      ),
      TasbihCategory(
        id: 'astaghfirullah',
        arabicText: 'أَسْتَغْفِرُ اللَّهَ',
        titleKey: 'astaghfirullah',
        meaningKey: 'astaghfirullahMeaning',
        color: Color(0xFFE0144C),
        defaultTarget: 100,
      ),
      TasbihCategory(
        id: 'subhanallahwabihamdihi',
        arabicText: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
        titleKey: 'subhanAllahWaBihamdihi',
        meaningKey: 'subhanAllahWaBihamdihiMeaning',
        color: Color(0xFFFF6B35),
        defaultTarget: 100,
      ),
    ];
  }
}
