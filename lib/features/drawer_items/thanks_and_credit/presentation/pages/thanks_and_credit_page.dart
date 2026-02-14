import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/support_us/presentation/support_us_constants.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

/// Thanks & Credit page - matching dua-flutter-v4 DrawerItemPage UI.
class ThanksAndCreditPage extends StatelessWidget {
  const ThanksAndCreditPage({super.key});
  static const String _heroTitle1 = 'In Gratitude to Allah';
  static const String _heroTitle2 = 'and All Who Contributed';

  static const String _content = '''
{
  "sections": [
    {
      "type": "text",
      "text": "Alhamdulillah. All praise is for Allah, who granted us the ability (tawfiq) to accomplish this work. May countless blessings and peace be upon our beloved Prophet Muhammad (\\u0635), his family, his noble Companions, and all the righteous servants of Allah."
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "text",
      "text": "Many individuals have assisted us in this project, and we are deeply grateful to each of them. May Allah the Almighty reward them all abundantly. Ameen."
    },
    {
      "type": "spacer",
      "height": 24
    },
    {
      "type": "title",
      "text": "Contributors & Sources"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "bullet",
      "header": "",
      "details": "The Holy Quran"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "bullet",
      "header": "",
      "details": "Various Hadith books including the Kutub as-Sittah"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "bullet",
      "header": "",
      "details": "Hisnul Muslim (Sa'id ibn Ali al-Qahtani)"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "bullet",
      "header": "",
      "details": "Rahe Belayat (Dr. Khondokar Abdullah Jahangir)"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "bullet",
      "header": "",
      "details": "Various books by Sheikh Wahid bin Abdus Salam Bali, Dr. Khalid Al-Juraisi, and Omar Suleiman Al-Ashqar."
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "bullet",
      "header": "",
      "details": "The IRD App & Website Developer Teams"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "bullet",
      "header": "",
      "details": "Financial contributors to IRD projects"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "bullet",
      "header": "",
      "details": "Every member of the IRD Team"
    },
    {
      "type": "spacer",
      "height": 24
    },
    {
      "type": "text",
      "text": "We also extend our heartfelt gratitude to everyone who has been involved with the One Ummah app, whether directly or indirectly."
    }
  ]
}
''';

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Scaffold(
      appBar: CustomAppBar(title: l10n.thanksAndCredit),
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
