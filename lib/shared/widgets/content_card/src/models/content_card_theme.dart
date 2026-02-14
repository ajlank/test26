import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';

@immutable
class ContentCardTheme {
  final Color? backgroundColor;

  final BoxDecoration? cardDecoration;

  final BorderRadius borderRadius;

  final EdgeInsets cardPadding;

  final EdgeInsets contentPadding;

  final double sectionSpacing;

  final double contentSectionSpacing;

  final double referenceSpacing;

  final double actionsSpacing;

  final double arabicTextSpacing;

  final double footerSpacing;

  final Color? footerDividerColor;

  final EdgeInsets headerPadding;

  final double avatarRadius;

  final Color? avatarBackgroundColor;

  final Color? avatarTextColor;

  final TextStyle? avatarTextStyle;

  final TextStyle headerTitleStyle;

  final TextStyle? headerSubtitleStyle;

  final TextStyle? headerTrailingTextStyle;

  final Color? headerTrailingTextColor;

  final Color? headerTrailingTextBackgroundColor;

  final EdgeInsets headerTrailingTextPadding;

  final BorderRadius headerTrailingTextBorderRadius;

  final Color? headerTrailingIconColor;

  final double headerTrailingIconSize;

  final TextStyle contentStyle;

  final TextStyle arabicTextStyle;

  final TextStyle transliterationStyle;

  final TextStyle narratorStyle;

  final TextStyle translationStyle;

  final TextStyle noteStyle;

  final TextStyle footerStyle;

  final TextStyle referenceLabelStyle;

  final TextStyle referenceTextStyle;

  final double referenceTextSpacing;

  final Color? actionIconColor;

  final double actionIconSize;

  final EdgeInsets actionsPadding;

  final double actionsButtonSpacing;

  final Color? checkContainerColor;

  final Color? checkIconColor;

  final double checkIconSize;

  /// Ayah badge background color (for Quran content)
  final Color? ayahBadgeBackgroundColor;

  /// Ayah badge text style (for Quran content)
  final TextStyle? ayahBadgeTextStyle;

  /// Ayah badge border radius (default: 27.0 for fully rounded)
  final double ayahBadgeRadius;

  /// Ayah badge padding
  final EdgeInsets ayahBadgePadding;

  /// Ayah badge minimum width
  final double ayahBadgeMinWidth;

  /// Ayah badge minimum height
  final double ayahBadgeMinHeight;

  /// Masayel question card background color
  final Color? masayelQuestionBackgroundColor;

  /// Masayel question title/heading color
  final Color? masayelQuestionTitleColor;

  /// Masayel answer title/heading color
  final Color? masayelAnswerTitleColor;

  /// Masayel HTML content text style
  final TextStyle? masayelHtmlTextStyle;

  /// Masayel HTML content line height
  final double masayelHtmlLineHeight;

  const ContentCardTheme({
    this.backgroundColor,
    this.cardDecoration,
    this.borderRadius = const BorderRadius.all(Radius.circular(16.0)),
    this.cardPadding = const EdgeInsets.symmetric(vertical: 20.0),
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 12.0),
    this.sectionSpacing = 20.0,
    this.contentSectionSpacing = 16.0,
    this.referenceSpacing = 20.0,
    this.actionsSpacing = 20.0,
    this.arabicTextSpacing = 20.0,
    this.footerSpacing = 16.0,
    this.footerDividerColor,

    this.headerPadding = const EdgeInsets.symmetric(horizontal: 12.0),
    this.avatarRadius = 22.0,
    this.avatarBackgroundColor,
    this.avatarTextColor,
    this.avatarTextStyle,
    this.headerTitleStyle = const TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 15.0,
    ),
    this.headerSubtitleStyle,
    this.headerTrailingTextStyle,
    this.headerTrailingTextColor,
    this.headerTrailingTextBackgroundColor,
    this.headerTrailingTextPadding = const EdgeInsets.symmetric(
      horizontal: 12.0,
      vertical: 4.0,
    ),
    this.headerTrailingTextBorderRadius = const BorderRadius.all(
      Radius.circular(6.0),
    ),
    this.headerTrailingIconColor,
    this.headerTrailingIconSize = 22.0,

    this.contentStyle = const TextStyle(
      fontWeight: FontWeight.normal,
      fontSize: 14.0,
    ),
    this.arabicTextStyle = const TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 20.0,
      height: 1.7,
      letterSpacing: 0,
    ),
    this.transliterationStyle = const TextStyle(
      fontWeight: FontWeight.normal,
      fontStyle: FontStyle.italic,
      fontSize: 14.0,
    ),
    this.narratorStyle = const TextStyle(
      fontWeight: FontWeight.normal,
      fontSize: 14.0,
      color: AppColor.primaryColorLight100,
    ),
    this.translationStyle = const TextStyle(
      fontWeight: FontWeight.normal,
      fontSize: 14.0,
    ),
    this.noteStyle = const TextStyle(
      fontWeight: FontWeight.normal,
      fontSize: 14.0,
    ),
    this.footerStyle = const TextStyle(
      fontWeight: FontWeight.normal,
      fontSize: 14.0,
    ),

    this.referenceLabelStyle = const TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 13.0,
    ),
    this.referenceTextStyle = const TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 14.0,
    ),
    this.referenceTextSpacing = 4.0,

    this.actionIconColor,
    this.actionIconSize = 22.0,
    this.actionsPadding = const EdgeInsets.symmetric(horizontal: 12.0),
    this.actionsButtonSpacing = 24.0,

    this.checkContainerColor,
    this.checkIconColor,
    this.checkIconSize = 20.0,
    this.ayahBadgeBackgroundColor,
    this.ayahBadgeTextStyle,
    this.ayahBadgeRadius = 27.0,
    this.ayahBadgePadding = const EdgeInsets.symmetric(
      horizontal: 13.0,
      vertical: 6.0,
    ),
    this.ayahBadgeMinWidth = 40.0,
    this.ayahBadgeMinHeight = 27.0,
    this.masayelQuestionBackgroundColor,
    this.masayelQuestionTitleColor,
    this.masayelAnswerTitleColor,
    this.masayelHtmlTextStyle,
    this.masayelHtmlLineHeight = 1.6,
  });

  ContentCardTheme copyWith({
    Color? backgroundColor,
    BoxDecoration? cardDecoration,
    BorderRadius? borderRadius,
    EdgeInsets? cardPadding,
    EdgeInsets? contentPadding,
    double? sectionSpacing,
    double? contentSectionSpacing,
    double? referenceSpacing,
    double? actionsSpacing,
    double? arabicTextSpacing,
    double? footerSpacing,
    Color? footerDividerColor,

    EdgeInsets? headerPadding,
    double? avatarRadius,
    Color? avatarBackgroundColor,
    Color? avatarTextColor,
    TextStyle? avatarTextStyle,
    TextStyle? headerTitleStyle,
    TextStyle? headerSubtitleStyle,
    TextStyle? headerTrailingTextStyle,
    Color? headerTrailingTextColor,
    Color? headerTrailingTextBackgroundColor,
    EdgeInsets? headerTrailingTextPadding,
    BorderRadius? headerTrailingTextBorderRadius,
    Color? headerTrailingIconColor,
    double? headerTrailingIconSize,

    TextStyle? contentStyle,
    TextStyle? arabicTextStyle,
    TextStyle? transliterationStyle,
    TextStyle? narratorStyle,
    TextStyle? translationStyle,
    TextStyle? noteStyle,
    TextStyle? footerStyle,

    TextStyle? referenceLabelStyle,
    TextStyle? referenceTextStyle,
    double? referenceTextSpacing,

    Color? actionIconColor,
    double? actionIconSize,
    EdgeInsets? actionsPadding,
    double? actionsButtonSpacing,

    Color? checkContainerColor,
    Color? checkIconColor,
    double? checkIconSize,
    Color? ayahBadgeBackgroundColor,
    TextStyle? ayahBadgeTextStyle,
    double? ayahBadgeRadius,
    EdgeInsets? ayahBadgePadding,
    double? ayahBadgeMinWidth,
    double? ayahBadgeMinHeight,
    Color? masayelQuestionBackgroundColor,
    Color? masayelQuestionTitleColor,
    Color? masayelAnswerTitleColor,
    TextStyle? masayelHtmlTextStyle,
    double? masayelHtmlLineHeight,
  }) {
    return ContentCardTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      cardDecoration: cardDecoration ?? this.cardDecoration,
      borderRadius: borderRadius ?? this.borderRadius,
      cardPadding: cardPadding ?? this.cardPadding,
      contentPadding: contentPadding ?? this.contentPadding,
      sectionSpacing: sectionSpacing ?? this.sectionSpacing,
      contentSectionSpacing:
          contentSectionSpacing ?? this.contentSectionSpacing,
      referenceSpacing: referenceSpacing ?? this.referenceSpacing,
      actionsSpacing: actionsSpacing ?? this.actionsSpacing,
      arabicTextSpacing: arabicTextSpacing ?? this.arabicTextSpacing,
      footerSpacing: footerSpacing ?? this.footerSpacing,
      footerDividerColor: footerDividerColor ?? this.footerDividerColor,

      headerPadding: headerPadding ?? this.headerPadding,
      avatarRadius: avatarRadius ?? this.avatarRadius,
      avatarBackgroundColor:
          avatarBackgroundColor ?? this.avatarBackgroundColor,
      avatarTextColor: avatarTextColor ?? this.avatarTextColor,
      avatarTextStyle: avatarTextStyle ?? this.avatarTextStyle,
      headerTitleStyle: headerTitleStyle ?? this.headerTitleStyle,
      headerSubtitleStyle: headerSubtitleStyle ?? this.headerSubtitleStyle,
      headerTrailingTextStyle:
          headerTrailingTextStyle ?? this.headerTrailingTextStyle,
      headerTrailingTextColor:
          headerTrailingTextColor ?? this.headerTrailingTextColor,
      headerTrailingTextBackgroundColor:
          headerTrailingTextBackgroundColor ??
          this.headerTrailingTextBackgroundColor,
      headerTrailingTextPadding:
          headerTrailingTextPadding ?? this.headerTrailingTextPadding,
      headerTrailingTextBorderRadius:
          headerTrailingTextBorderRadius ?? this.headerTrailingTextBorderRadius,
      headerTrailingIconColor:
          headerTrailingIconColor ?? this.headerTrailingIconColor,
      headerTrailingIconSize:
          headerTrailingIconSize ?? this.headerTrailingIconSize,

      contentStyle: contentStyle ?? this.contentStyle,
      arabicTextStyle: arabicTextStyle ?? this.arabicTextStyle,
      transliterationStyle: transliterationStyle ?? this.transliterationStyle,
      narratorStyle: narratorStyle ?? this.narratorStyle,
      translationStyle: translationStyle ?? this.translationStyle,
      noteStyle: noteStyle ?? this.noteStyle,
      footerStyle: footerStyle ?? this.footerStyle,

      referenceLabelStyle: referenceLabelStyle ?? this.referenceLabelStyle,
      referenceTextStyle: referenceTextStyle ?? this.referenceTextStyle,
      referenceTextSpacing: referenceTextSpacing ?? this.referenceTextSpacing,

      actionIconColor: actionIconColor ?? this.actionIconColor,
      actionIconSize: actionIconSize ?? this.actionIconSize,
      actionsPadding: actionsPadding ?? this.actionsPadding,
      actionsButtonSpacing: actionsButtonSpacing ?? this.actionsButtonSpacing,

      checkContainerColor: checkContainerColor ?? this.checkContainerColor,
      checkIconColor: checkIconColor ?? this.checkIconColor,
      checkIconSize: checkIconSize ?? this.checkIconSize,
      ayahBadgeBackgroundColor:
          ayahBadgeBackgroundColor ?? this.ayahBadgeBackgroundColor,
      ayahBadgeTextStyle: ayahBadgeTextStyle ?? this.ayahBadgeTextStyle,
      ayahBadgeRadius: ayahBadgeRadius ?? this.ayahBadgeRadius,
      ayahBadgePadding: ayahBadgePadding ?? this.ayahBadgePadding,
      ayahBadgeMinWidth: ayahBadgeMinWidth ?? this.ayahBadgeMinWidth,
      ayahBadgeMinHeight: ayahBadgeMinHeight ?? this.ayahBadgeMinHeight,
      masayelQuestionBackgroundColor:
          masayelQuestionBackgroundColor ?? this.masayelQuestionBackgroundColor,
      masayelQuestionTitleColor:
          masayelQuestionTitleColor ?? this.masayelQuestionTitleColor,
      masayelAnswerTitleColor:
          masayelAnswerTitleColor ?? this.masayelAnswerTitleColor,
      masayelHtmlTextStyle: masayelHtmlTextStyle ?? this.masayelHtmlTextStyle,
      masayelHtmlLineHeight:
          masayelHtmlLineHeight ?? this.masayelHtmlLineHeight,
    );
  }
}
