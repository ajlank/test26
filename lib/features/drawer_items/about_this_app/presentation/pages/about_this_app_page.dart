import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/support_us/presentation/support_us_constants.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

/// About This App page - matching dua-flutter-v4 DrawerItemPage UI.
class AboutThisAppPage extends StatelessWidget {
  const AboutThisAppPage({super.key});
  static const String _heroTitle1 = 'Your Companion for Daily';
  static const String _heroTitle2 = 'Islamic Lifestyle';

  static const String _content = '''
{
  "sections": [
    {
      "type": "text",
      "text": "One Ummah is a comprehensive Islamic app designed to be your daily spiritual companion. Built with love and dedication by IRD Foundation, this app provides authentic Islamic content, essential tools, and resources to deepen your connection with Allah."
    },
    {
      "type": "spacer",
      "height": 24
    },
    {
      "type": "title",
      "text": "What's Inside"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "text",
      "text": "This app offers a rich collection of Islamic spiritual resources:"
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "bullet",
      "header": "Quran:",
      "details": "Complete Quran with translations, tafsir, and audio recitations."
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "bullet",
      "header": "Hadith Collection:",
      "details": "Authentic hadith from major collections including Bukhari, Muslim, and more."
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "bullet",
      "header": "Dua & Ruqyah:",
      "details": "Comprehensive collection of authentic duas and ruqyah for daily life and spiritual healing."
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "bullet",
      "header": "Prayer Times:",
      "details": "Accurate prayer time calculations for your location with multiple calculation methods."
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "bullet",
      "header": "Smart Bookmarks:",
      "details": "Save and organize your favorite content for quick and easy access whenever you need them."
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "bullet",
      "header": "Multilingual Support:",
      "details": "Available in multiple languages for global accessibility."
    },
    {
      "type": "spacer",
      "height": 24
    },
    {
      "type": "title",
      "text": "Technical Excellence"
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "bullet",
      "header": "Offline-First:",
      "details": "Works completely offline, ensuring you have access to all content without needing an internet connection."
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "bullet",
      "header": "Cloud Sync:",
      "details": "Optional integration to back up your bookmarks, progress, and preferences across your devices."
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "bullet",
      "header": "Smart Notifications:",
      "details": "Gentle reminders for prayer times and daily dhikr."
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "bullet",
      "header": "Advanced Search:",
      "details": "Full-text search across all content with intelligent filtering options."
    },
    {
      "type": "spacer",
      "height": 24
    },
    {
      "type": "title",
      "text": "Our Mission"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "text",
      "text": "We are committed to creating authentic, high-quality Islamic applications that:"
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "bullet",
      "header": "Stay True to Islam:",
      "details": "All content is carefully verified and sourced from the Quran and authentic Sunnah."
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "bullet",
      "header": "Remain Ad-Free:",
      "details": "We prioritize your spiritual focus by maintaining a completely ad-free experience."
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "bullet",
      "header": "Serve the Global Ummah:",
      "details": "Making Islamic knowledge accessible to Muslims worldwide, regardless of location or language."
    },
    {
      "type": "spacer",
      "height": 24
    },
    {
      "type": "title",
      "text": "Acknowledgements"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "text",
      "text": "This app was made possible by the dedication of Islamic scholars, developers, and the generous support of the Muslim community. We extend our deepest gratitude to all who have helped make this spiritual resource available."
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "text",
      "text": "May Allah accept our humble efforts and make this app a source of continuous benefit (Sadaqah Jariyah) for everyone involved in its creation and use. Ameen."
    }
  ]
}
''';

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Scaffold(
      appBar: CustomAppBar(title: l10n.aboutThisApp),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(twelvePx, 0, twelvePx, hundredPx),
            sliver: SliverList(
              delegate: SliverChildListDelegate.fixed([
                SizedBox(height: sixteenPx),
                const _HeroSection(title1: _heroTitle1, title2: _heroTitle2),
                SizedBox(height: twentyFourPx),
                const _ContentSection(content: _content),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _Typography {
  _Typography._();

  static const TextStyle cardTitle = TextStyle(
    fontSize: 20.0,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    height: 1.3,
  );

  static const TextStyle itemTitle = TextStyle(
    fontSize: 18.0,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
    height: 1.4,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16.0,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );
}

class _HeroSection extends StatelessWidget {
  final String title1;
  final String title2;

  const _HeroSection({required this.title1, required this.title2});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(twentyFourPx),
      decoration: BoxDecoration(
        color: AppColor.supportUsLightGreenBackground,
        borderRadius: BorderRadius.circular(twentyFourPx),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          ..._buildDecorationElements(),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title1,
                textAlign: TextAlign.center,
                style: _Typography.cardTitle.copyWith(
                  color: AppColor.supportUsTextDark,
                ),
              ),
              SizedBox(height: fourPx),
              Text(
                title2,
                textAlign: TextAlign.center,
                style: _Typography.cardTitle.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColor.supportUsPrimaryGreen,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildDecorationElements() {
    return [
      Positioned(
        top: 0,
        left: twelvePx,
        child: SvgPicture.asset(SupportUsConstants.heartIcon),
      ),
      Positioned(
        top: twentyPx,
        left: fortyPx,
        child: SvgPicture.asset(SupportUsConstants.starIcon),
      ),
      Positioned(
        top: fiftyPx,
        right: thirtyPx,
        child: SvgPicture.asset(SupportUsConstants.starIcon),
      ),
      Positioned(
        top: twoPx,
        right: tenPx,
        child: SvgPicture.asset(SupportUsConstants.heartIcon, height: twentyPx),
      ),
      Positioned(
        bottom: twoPx,
        left: thirtyPx,
        child: SvgPicture.asset(SupportUsConstants.heartIcon, height: twentyPx),
      ),
      Positioned(
        bottom: -eighteenPx,
        right: -eighteenPx,
        child: SvgPicture.asset(SupportUsConstants.leafRightIcon),
      ),
      Positioned(
        bottom: -eighteenPx,
        left: -eighteenPx,
        child: SvgPicture.asset(SupportUsConstants.leafLeftIcon),
      ),
    ];
  }
}

class _ContentSection extends StatelessWidget {
  final String content;

  const _ContentSection({required this.content});

  @override
  Widget build(BuildContext context) {
    try {
      final Map<String, dynamic> contentData = jsonDecode(content);
      final List<dynamic> sections = contentData['sections'] ?? [];

      return Padding(
        padding: EdgeInsets.symmetric(horizontal: thirteenPx),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: sections
              .map((section) => _buildSection(context, section))
              .toList(),
        ),
      );
    } catch (e) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: thirteenPx),
        child: Text(
          content,
          style: _Typography.bodyLarge.copyWith(
            color: AppColor.supportUsTextColor,
            height: 1.6,
          ),
        ),
      );
    }
  }

  Widget _buildSection(BuildContext context, Map<String, dynamic> section) {
    final String type = section['type'] ?? 'text';

    switch (type) {
      case 'title':
        return Padding(
          padding: EdgeInsets.only(bottom: twelvePx),
          child: Text(
            section['text'] ?? '',
            style: _Typography.itemTitle.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColor.supportUsTextDark,
              height: 1.6,
            ),
          ),
        );
      case 'text':
        return Padding(
          padding: EdgeInsets.only(bottom: sixteenPx),
          child: Text(
            section['text'] ?? '',
            style: _Typography.bodyLarge.copyWith(
              color: AppColor.supportUsTextColor,
              height: 1.6,
            ),
          ),
        );
      case 'bullet':
        return Padding(
          padding: EdgeInsets.only(bottom: twelvePx),
          child: _BulletPoint(
            header: section['header'] ?? '',
            details: section['details'] ?? '',
          ),
        );
      case 'spacer':
        return SizedBox(height: (section['height'] ?? 24).toDouble());
      default:
        return const SizedBox.shrink();
    }
  }
}

class _BulletPoint extends StatelessWidget {
  final String header;
  final String details;

  const _BulletPoint({required this.header, required this.details});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(top: eightPx, right: eightPx),
          width: fourPx,
          height: fourPx,
          decoration: const BoxDecoration(
            color: AppColor.supportUsTextColor,
            shape: BoxShape.circle,
          ),
        ),
        Expanded(
          child: header.isEmpty
              ? Text(
                  details,
                  style: _Typography.bodyLarge.copyWith(
                    color: AppColor.supportUsTextColor,
                    height: 1.6,
                  ),
                )
              : RichText(
                  text: TextSpan(
                    style: _Typography.bodyLarge.copyWith(
                      color: AppColor.supportUsTextColor,
                      height: 1.6,
                    ),
                    children: [
                      TextSpan(
                        text: header,
                        style: _Typography.bodyLarge.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColor.supportUsTextDark,
                        ),
                      ),
                      TextSpan(text: ' $details'),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}
