import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/support_us/presentation/support_us_constants.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

/// Contact Us page - matching dua-flutter-v4 DrawerItemPage UI with action buttons.
class ContactUsPage extends StatelessWidget {
  const ContactUsPage({super.key});
  static const String _heroTitle1 = 'We Welcome Your Feedback';
  static const String _heroTitle2 = 'and Suggestions';

  static const String _content = '''
{
  "sections": [
    {
      "type": "text",
      "text": "We are building a platform to empower the Muslim Ummah and foster connections within our global community. We value your feedback and would love to hear from you. Please feel free to reach out using the methods below, and we will get back to you as soon as possible, insha'Allah."
    }
  ]
}
''';

  static const List<_SocialMediaAction> _actions = [
    _SocialMediaAction(
      label: 'Facebook',
      icon: SvgPath.contactFacebook,
      url: 'https://www.facebook.com/ihadis',
    ),
    _SocialMediaAction(
      label: 'User Group',
      icon: SvgPath.contactUserGroup,
      url: 'https://www.facebook.com/groups/ihadis',
    ),
    _SocialMediaAction(
      label: 'Twitter',
      icon: SvgPath.contactTwitter,
      url: 'https://twitter.com/ihadis',
    ),
    _SocialMediaAction(
      label: 'YouTube',
      icon: SvgPath.contactYoutube,
      url: 'https://www.youtube.com/@ihadis',
    ),
    _SocialMediaAction(
      label: 'LinkedIn',
      icon: SvgPath.contactLinkedIn,
      url: 'https://www.linkedin.com/company/ihadis',
    ),
    _SocialMediaAction(
      label: 'Website',
      icon: SvgPath.contactWebsite,
      url: 'https://irdfoundation.com/',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Scaffold(
      appBar: CustomAppBar(title: l10n.contactUs),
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
                SizedBox(height: twentyFourPx),
                const _ActionButtonsSection(actions: _actions),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialMediaAction {
  final String label;
  final String icon;
  final String url;

  const _SocialMediaAction({
    required this.label,
    required this.icon,
    required this.url,
  });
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

/// Action buttons grid for social media links - matching dua-flutter-v4
class _ActionButtonsSection extends StatelessWidget {
  final List<_SocialMediaAction> actions;

  const _ActionButtonsSection({required this.actions});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: twelvePx,
        mainAxisSpacing: twelvePx,
      ),
      itemCount: actions.length,
      itemBuilder: (context, index) {
        return _SocialMediaButton(action: actions[index]);
      },
    );
  }
}

class _SocialMediaButton extends StatelessWidget {
  final _SocialMediaAction action;

  const _SocialMediaButton({required this.action});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(twentyPx),
      onTap: () => _handleActionTap(action.url),
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.shadeColor,
          borderRadius: BorderRadius.circular(twentyPx),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgImage(
              action.icon,
              width: thirtyPx,
              height: thirtyPx,
              color: context.colors.primaryColor,
            ),
            SizedBox(height: fifteenPx),
            Text(
              action.label,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleActionTap(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
