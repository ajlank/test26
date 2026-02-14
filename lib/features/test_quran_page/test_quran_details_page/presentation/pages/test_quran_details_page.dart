import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/page_number_widget.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/quran_details_bottom_nav_bar.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/cards/surah_header_card/surah_header_card.dart';
import 'package:one_ummah/shared/components/settings_drawer/dynamic_settings_drawer.dart';
import 'package:one_ummah/shared/components/settings_items/settings_items.dart';
import 'package:one_ummah/shared/components/sliding_panel/sliding_panel_export.dart';
import 'package:one_ummah/shared/external_libs/fancy_scaffold/fancy_scaffold_export.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/shared/widgets/content_card/content_card.dart';
import 'package:one_ummah/features/test_quran_page/test_quran_details_page/presentation/presenter/test_quran_details_presenter.dart';

class TestQuranDetailsPage extends StatefulWidget {
  final int surahNumber;
  final String surahName;
  final String arabicName;
  final int totalAyahs;

  const TestQuranDetailsPage({
    super.key,
    required this.surahNumber,
    required this.surahName,
    required this.arabicName,
    required this.totalAyahs,
  });

  @override
  State<TestQuranDetailsPage> createState() => _TestQuranDetailsPageState();
}

class _TestQuranDetailsPageState extends State<TestQuranDetailsPage> {
  bool _isSettingsOpen = false;
  late final TestQuranDetailsPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = TestQuranDetailsPresenter();
  }

  void _toggleSettings() {
    setState(() {
      _isSettingsOpen = !_isSettingsOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    final contextColor = context.colors;

    return FancyScaffold(
      appBar: CustomAppBar(
        title: widget.surahName,
        includeStatusBarPadding: false,
        actions: [
          IconButton(
            icon: SvgImage(
              SvgPath.icSettingsDeactive,
              color: context.colors.appBarTitleColor,
            ),
            onPressed: _toggleSettings,
          ),
        ],
      ),
      bottomNavigationBar: QuranDetailsBottomNavBar(
        onLanguageTap: () {},
        onBookTap: () {},
        onPlayTap: () {},
        onAutoScrollTap: () {},
        onPasteTap: () {},
      ),
      bottomNavigationBarHeight: sixtyPx,
      body: BodyWithSlidingPanel(
        isOpen: _isSettingsOpen,
        onClose: _toggleSettings,
        body: ListView.builder(
          padding: const EdgeInsets.only(
            top: tenPx,
            left: tenPx,
            right: tenPx,
            bottom: eightyPx,
          ),
          itemCount: _presenter.ayahs.length,
          itemBuilder: (context, index) {
            final ayah = _presenter.ayahs[index];
            final bool isLast = index == _presenter.ayahs.length - 1;

            return Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : tenPx),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (index == 0) ...[
                    SurahHeaderCard(
                      suraNumber: '${widget.surahNumber}',
                      suraName: widget.surahName,
                      nameTranslation: 'The Opening',
                      noOfAyah: widget.totalAyahs,
                      location: 'Makkah',
                      ayahsLabel: 'Ayahs',
                    ),
                    gapH10,
                  ],
                  if (index == 0 &&
                      widget.surahNumber != 1 &&
                      widget.surahNumber != 9) ...[
                    PageNumberWidget(
                      pageNumber: ayah.pageNumber,
                      surahNumber: ayah.surahNumber,
                    ),
                    gapH10,
                  ],
                  RepaintBoundary(
                    child: ContentCard.quran(
                      ayahNumber: ayah.ayahNumber,
                      arabicText: ayah.arabicText,
                      translations: [
                        QuranTranslationItem(
                          name: 'Sahih International',
                          text: ayah.translation,
                          isPrimary: true,
                        ),
                      ],
                      isBookmarked: ayah.isBookmarked,
                      isPinned: ayah.isPinned,
                      isSajdah: ayah.isSajdah,
                      showArabicText: true,
                      showTranslation: true,
                      showActions: false,
                      showOptionsAction: true,
                      backgroundColor: contextColor.cardBgColor,
                      onCardTap: () {},
                      onHeaderTrailingPressed: () {},
                      theme: ContentCardTheme(
                        arabicTextStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: context.arabicAyahFontSize,
                          height: 1.7,
                          letterSpacing: 0,
                        ),
                        translationStyle: TextStyle(
                          fontSize: context.bodyMediumFontSize,
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        panel: DynamicSettingsDrawer(
          sections: [
            SettingsSection(
              title: context.l10n.viewSettings,
              icon: SvgPath.icViews,
              items: const [
                ShowArabicItem(),
                ShowTranslationItem(),
                TajweedItem(),
                WordByWordItem(),
              ],
            ),
            SettingsSection(
              title: context.l10n.fontSettings,
              icon: SvgPath.icFont,
              items: const [
                ArabicFontSizeItem(),
                TranslationFontSizeItem(),
                ArabicFontItem(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
