import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/static/constants.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utility/navigation_helpers.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/custom_library/submit_button.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class SupportAppBanner extends StatelessWidget {
  const SupportAppBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.colors.shadeColor,
        borderRadius: radius12,
      ),
      child: Padding(
        padding: padding20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _HeaderSection(themeColor: context.colors),
            gapH16,
            _BodySection(themeColor: context.colors),
            gapH12,
            const _ReferenceSection(),
            gapH20,
            SubmitButton(
              title: context.l10n.settingsSupportCta,
              buttonColor: context.colors.primaryColor,
              textColor: Colors.white,
              svgPicture: SvgImage(SvgPath.icZakat, color: Colors.white),
              onTap: () => openUrl(url: donationUrl),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection({required this.themeColor});

  final dynamic themeColor;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Row(
      children: [
        _IconContainer(themeColor: themeColor),
        gapW15,
        Expanded(
          child: Text(
            context.l10n.settingsSupportTitle,
            style: theme.textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: context.headlineSmallFontSize,
            ),
          ),
        ),
      ],
    );
  }
}

class _IconContainer extends StatelessWidget {
  const _IconContainer({required this.themeColor});

  final dynamic themeColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: fortyPx,
      width: fortyPx,
      decoration: BoxDecoration(
        color: context.colors.primaryColor,
        borderRadius: radius12,
      ),
      child: Center(
        child: SvgPicture.asset(
          SvgPath.icDonationBox,
          width: twentyFourPx,
          height: twentyFourPx,
        ),
      ),
    );
  }
}

class _BodySection extends StatelessWidget {
  const _BodySection({required this.themeColor});

  final dynamic themeColor;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return SelectableText(
      context.l10n.settingsSupportBody,
      style: theme.textTheme.bodySmall!.copyWith(
        fontSize: context.bodySmallFontSize,
        color: context.colors.subTitleColor,
      ),
    );
  }
}

class _ReferenceSection extends StatelessWidget {
  const _ReferenceSection();

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Align(
      alignment: Alignment.centerRight,
      child: SelectableText(
        context.l10n.settingsSupportReference,
        style: theme.textTheme.bodySmall!.copyWith(
          fontWeight: FontWeight.w500,
          fontSize: context.bodySmallFontSize,
        ),
      ),
    );
  }
}
