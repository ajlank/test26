import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/constants/string_constants.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/arabic_fonts.dart';
import 'package:one_ummah/core/theme/content_card_theme_provider.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/daily_hadith/presentation/widgets/daily_hadith_grade_details_dialog.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hadith_bookmark_bottom_sheet.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hadith_more_bottomsheet.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hadith_pin_bottom_sheet.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/shared/utils/hadith_color_utils.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';
import 'package:one_ummah/shared/widgets/content_card/content_card.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hadith_card_header.dart';

class HadithContentCard extends StatelessWidget {
  const HadithContentCard({super.key, required this.hadith});

  final HadithDetailEntity hadith;

  Color _getGradeColor(BuildContext context) {
    return hadith.grade?.colorHex.toColor() ?? context.colors.primaryColor;
  }

  Future<void> _handleCopyFullHadith(BuildContext context) async {
    final buffer = StringBuffer();

    if (hadith.arabicText?.isNotEmpty == true) {
      buffer.writeln(hadith.arabicText!.trim());
      buffer.writeln();
    }

    if (hadith.content?.isNotEmpty == true) {
      buffer.writeln(hadith.content!.trim());
      buffer.writeln();
    }

    if (hadith.narrator?.isNotEmpty == true) {
      buffer.writeln('Narrator: ${hadith.narrator!.trim()}');
      buffer.writeln();
    }

    if (hadith.note?.isNotEmpty == true) {
      buffer.writeln(hadith.note!.trim());
      buffer.writeln();
    }

    buffer.writeln('Reference: ${hadith.reference}');
    buffer.writeln();
    buffer.write(StringConstants.sourceAttribution);

    final text = buffer.toString().trim();
    if (text.isNotEmpty) {
      await Clipboard.setData(ClipboardData(text: text));
      if (context.mounted) {
        showCopySuccessMessage(message: context.l10n.copiedToClipboard);
      }
    }
  }

  Future<void> _handleCopyTranslation(BuildContext context) async {
    final translation = hadith.content?.trim();
    if (translation?.isNotEmpty != true) {
      if (context.mounted) {
        showMessage(message: StringConstants.noTranslationAvailable);
      }
      return;
    }

    final buffer = StringBuffer();
    buffer.writeln(translation);
    buffer.writeln();
    buffer.writeln('Reference: ${hadith.reference}');
    buffer.writeln();
    buffer.write(StringConstants.sourceAttribution);

    await Clipboard.setData(ClipboardData(text: buffer.toString().trim()));
    if (context.mounted) {
      showCopySuccessMessage(message: context.l10n.copiedToClipboard);
    }
  }

  Future<void> _handleCopyArabic(BuildContext context) async {
    final arabicText = hadith.arabicText?.trim();
    if (arabicText?.isNotEmpty != true) {
      if (context.mounted) {
        showMessage(message: StringConstants.noArabicTextAvailable);
      }
      return;
    }

    final buffer = StringBuffer();
    buffer.writeln(arabicText);
    buffer.writeln();
    buffer.writeln('Reference: ${hadith.reference}');
    buffer.writeln();
    buffer.write(StringConstants.sourceAttribution);

    await Clipboard.setData(ClipboardData(text: buffer.toString().trim()));
    if (context.mounted) {
      showCopySuccessMessage(message: context.l10n.copiedToClipboard);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final gradeName = hadith.grade?.nameEn;
    final headerTitle = 'Hadith ${hadith.hadithId}';

    final customHeader = HadithCardHeader(
      title: headerTitle,
      subtitle: hadith.bookName,
      avatarText: hadith.iconText,
      hexagonColor: hadith.colorCode.toColorOrDefault(themeColor.primaryColor),
      trailingText: gradeName,
      trailingTextBackgroundColor: _getGradeColor(context),
      onTrailingTextPressed: hadith.grade != null
          ? () {
              DailyHadithGradeDetailsDialog.show(
                context: context,
                grade: hadith.grade!,
                languageCode: context.languageCode,
              );
            }
          : null,
      showTrailingButton: true,
      onTrailingButtonPressed: () {
        FlexiBottomSheet.show(
          context: context,
          title: context.l10n.options,
          titleStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).primaryColor,
          ),
          useDynamicHeight: true,
          backgroundColor: AppColor.white,
          child: HadithMoreBottomsheet(
            onCopyFullHadith: () => _handleCopyFullHadith(context),
            onCopyTranslation: () => _handleCopyTranslation(context),
            onCopyArabic: () => _handleCopyArabic(context),
            onAddPin: () {
              // Use internalBookName for database lookups
              final bookNameForStorage =
                  hadith.internalBookName ?? hadith.bookName ?? '';
              HadithPinBottomSheet.show(
                context: context,
                hadithId: hadith.hadithId,
                bookName: bookNameForStorage,
                chapterId: hadith.chapterId,
              );
            },
            onShareScreenshot: () {},
            onShare: () {},
            onBookmark: () {
              // Use internalBookName for database lookups
              final bookNameForStorage =
                  hadith.internalBookName ?? hadith.bookName ?? '';
              HadithBookmarkBottomSheet.show(
                context: context,
                hadithId: hadith.hadithId,
                bookName: bookNameForStorage,
                chapterId: hadith.chapterId,
              );
            },
            onReport: () {},
          ),
        );
      },
      padding: paddingContentCardHeader,
    );

    // Get selected Arabic font from settings
    final SettingsPresenter settingsPresenter = locate<SettingsPresenter>();
    final String arabicFontFamily =
        settingsPresenter.currentUiState.selectedArabicFont.fontFamily;

    return Container(
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: BorderRadius.circular(twelvePx),
      ),
      child: ContentCard.hadith(
        customHeader: customHeader,
        headerTitle: '',
        avatarType: AvatarType.none,
        arabicText: hadith.arabicText,
        narrator: hadith.narrator,
        translationText: hadith.content,
        hadithNote: hadith.note,
        showHeader: true,
        showNote: hadith.note != null && hadith.note!.isNotEmpty,
        showFooter: false,
        showActions: false,
        theme:
            ContentCardThemeProvider.getContentCardDetailsTheme(
              context,
              arabicFontFamily: arabicFontFamily,
            ).copyWith(
              cardPadding: EdgeInsets.zero,
              headerPadding: EdgeInsets.zero,
            ),
      ),
    );
  }
}
