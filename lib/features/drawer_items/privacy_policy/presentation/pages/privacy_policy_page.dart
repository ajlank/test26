import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/support_us/presentation/support_us_constants.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

/// Privacy Policy page - exactly matching dua-flutter-v4 DrawerItemPage UI.
class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});
  static const String _heroTitle1 = 'Your Trust and Privacy';
  static const String _heroTitle2 = 'Are a Sacred Duty to Us';

  // Privacy Policy content - exactly same as dua-flutter-v4 database
  static const String _content = '''
{
  "sections": [
    {
      "type": "text",
      "text": "Islamic Resource Development (IRD) (\\"we,\\" \\"us,\\" or \\"our\\") deeply respects the privacy of our users (\\"you\\"). This Privacy Policy explains how we collect, use, and safeguard your information when you use our One Ummah app (the \\"App\\"). Please read this policy carefully. If you do not agree with its terms, we kindly ask that you do not access the app."
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "text",
      "text": "We reserve the right to make changes to this Privacy Policy at any time. We will notify you of any changes directly within the app. Your continued use of the App after updates are posted will constitute your acceptance of those changes."
    },
    {
      "type": "spacer",
      "height": 24
    },
    {
      "type": "title",
      "text": "Collection of Your Information"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "text",
      "text": "We may collect information about you in a few ways. The information we collect via the App depends on the content and features you use, and includes the following:"
    },
    {
      "type": "spacer",
      "height": 24
    },
    {
      "type": "title",
      "text": "Personal Data"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "text",
      "text": "Personally identifiable information, such as your name and email address, that you voluntarily provide when you send feedback, report an issue, or back up your settings to Google Drive. Your email is used strictly to contact you regarding that specific report or feedback, if necessary. We do not share your email address with any third parties."
    },
    {
      "type": "spacer",
      "height": 24
    },
    {
      "type": "title",
      "text": "Mobile Device Access"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "text",
      "text": "We may request permission to access certain features from your mobile device, including storage (read/write), network access, and vibration, to ensure app functionality. You can change our access permissions at any time in your device's settings."
    },
    {
      "type": "spacer",
      "height": 24
    },
    {
      "type": "title",
      "text": "Push Notifications"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "text",
      "text": "We may request to send you push notifications regarding your account or the App. If you wish to opt out, you may turn them off in your device's settings."
    },
    {
      "type": "spacer",
      "height": 24
    },
    {
      "type": "title",
      "text": "Use of Your Information"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "text",
      "text": "Having accurate information permits us to provide you with a smooth, efficient, and personalized experience. Specifically, we may use information collected about you via the App to:"
    },
    {
      "type": "spacer",
      "height": 16
    },
    {
      "type": "bullet",
      "header": "",
      "details": "Save your bookmarks to your device's storage."
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "bullet",
      "header": "",
      "details": "Remember your last-read position."
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "bullet",
      "header": "",
      "details": "Save a copy of your settings to your device."
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "bullet",
      "header": "",
      "details": "Back up your settings to your personal Google Drive account."
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "bullet",
      "header": "",
      "details": "Identify you when you send feedback or report an issue."
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "bullet",
      "header": "",
      "details": "Check your network status to download necessary data."
    },
    {
      "type": "spacer",
      "height": 24
    },
    {
      "type": "title",
      "text": "Disclosure of Your Information"
    },
    {
      "type": "spacer",
      "height": 12
    },
    {
      "type": "text",
      "text": "Your data is never shared with, stored by, or sold to any third parties. The only exception is the use of Google Drive to store a backup of your settings in your own Google account, which remains under your full control."
    }
  ]
}
''';

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Scaffold(
      appBar: CustomAppBar(title: l10n.privacyPolicy),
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

/// Typography matching dua-flutter-v4's AudioTypography
class _PrivacyPolicyTypography {
  _PrivacyPolicyTypography._();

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

/// Hero section with decorative elements - exactly like dua-flutter-v4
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
                style: _PrivacyPolicyTypography.cardTitle.copyWith(
                  color: AppColor.supportUsTextDark,
                ),
              ),
              SizedBox(height: fourPx),
              Text(
                title2,
                style: _PrivacyPolicyTypography.cardTitle.copyWith(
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

/// Renders the JSON content sections - exactly like dua-flutter-v4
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
          style: _PrivacyPolicyTypography.bodyLarge.copyWith(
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
          child: _SectionTitle(title: section['text'] ?? ''),
        );
      case 'text':
        return Padding(
          padding: EdgeInsets.only(bottom: sixteenPx),
          child: _SectionDescription(text: section['text'] ?? ''),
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

/// Section title widget - matching dua-flutter-v4
class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: _PrivacyPolicyTypography.itemTitle.copyWith(
        fontWeight: FontWeight.bold,
        color: AppColor.supportUsTextDark,
        height: 1.6,
      ),
    );
  }
}

/// Section description/text widget - matching dua-flutter-v4
class _SectionDescription extends StatelessWidget {
  final String text;

  const _SectionDescription({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: _PrivacyPolicyTypography.bodyLarge.copyWith(
        color: AppColor.supportUsTextColor,
        height: 1.6,
      ),
    );
  }
}

/// Bullet point widget - matching dua-flutter-v4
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
                  style: _PrivacyPolicyTypography.bodyLarge.copyWith(
                    color: AppColor.supportUsTextColor,
                    height: 1.6,
                  ),
                )
              : RichText(
                  text: TextSpan(
                    style: _PrivacyPolicyTypography.bodyLarge.copyWith(
                      color: AppColor.supportUsTextColor,
                      height: 1.6,
                    ),
                    children: [
                      TextSpan(
                        text: header,
                        style: _PrivacyPolicyTypography.bodyLarge.copyWith(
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
