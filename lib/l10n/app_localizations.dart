import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bn'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Muslim Pro'**
  String get appName;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @homePage.
  ///
  /// In en, this message translates to:
  /// **'One Ummah'**
  String get homePage;

  /// No description provided for @oneUmmah.
  ///
  /// In en, this message translates to:
  /// **'One Ummah'**
  String get oneUmmah;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get appLanguage;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @otherOptions.
  ///
  /// In en, this message translates to:
  /// **'Other Options'**
  String get otherOptions;

  /// No description provided for @cut.
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get cut;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @paste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get paste;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAll;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @closeDialog.
  ///
  /// In en, this message translates to:
  /// **'Close dialog'**
  String get closeDialog;

  /// No description provided for @noDataAvailable.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get noDataAvailable;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFound;

  /// No description provided for @noResultsFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFoundTitle;

  /// No description provided for @noItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get noItemsFound;

  /// No description provided for @errorLoadingData.
  ///
  /// In en, this message translates to:
  /// **'Error loading data'**
  String get errorLoadingData;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @failedToCopy.
  ///
  /// In en, this message translates to:
  /// **'Failed to copy'**
  String get failedToCopy;

  /// No description provided for @failedToOpenUrl.
  ///
  /// In en, this message translates to:
  /// **'Failed to open the URL'**
  String get failedToOpenUrl;

  /// No description provided for @pressBackAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get pressBackAgainToExit;

  /// No description provided for @changeResourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Change resources?'**
  String get changeResourcesTitle;

  /// No description provided for @changeResourcesMessage.
  ///
  /// In en, this message translates to:
  /// **'Do you want to change Quran, Hadith, and Dua content language too?'**
  String get changeResourcesMessage;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @reference.
  ///
  /// In en, this message translates to:
  /// **'Reference:'**
  String get reference;

  /// No description provided for @referenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get referenceLabel;

  /// No description provided for @tapToView.
  ///
  /// In en, this message translates to:
  /// **'Tap to view'**
  String get tapToView;

  /// No description provided for @detailsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Details coming soon'**
  String get detailsComingSoon;

  /// No description provided for @lastRead.
  ///
  /// In en, this message translates to:
  /// **'Last Read'**
  String get lastRead;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @family.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get family;

  /// No description provided for @work.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get work;

  /// No description provided for @personal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get personal;

  /// No description provided for @yourTask.
  ///
  /// In en, this message translates to:
  /// **'Your task'**
  String get yourTask;

  /// No description provided for @noTasksAvailable.
  ///
  /// In en, this message translates to:
  /// **'No tasks available.'**
  String get noTasksAvailable;

  /// No description provided for @tiktikTask.
  ///
  /// In en, this message translates to:
  /// **'TickTick Task'**
  String get tiktikTask;

  /// No description provided for @listView.
  ///
  /// In en, this message translates to:
  /// **'List View'**
  String get listView;

  /// No description provided for @slideView.
  ///
  /// In en, this message translates to:
  /// **'Slide View'**
  String get slideView;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @downloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get downloaded;

  /// No description provided for @bengali.
  ///
  /// In en, this message translates to:
  /// **'Bengali'**
  String get bengali;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @bangla.
  ///
  /// In en, this message translates to:
  /// **'বাংলা'**
  String get bangla;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @continueText.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @memorize.
  ///
  /// In en, this message translates to:
  /// **'Memorize'**
  String get memorize;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @addMore.
  ///
  /// In en, this message translates to:
  /// **'Add More'**
  String get addMore;

  /// No description provided for @section.
  ///
  /// In en, this message translates to:
  /// **'Section'**
  String get section;

  /// No description provided for @topic.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get topic;

  /// No description provided for @chapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get chapter;

  /// No description provided for @chapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get chapters;

  /// No description provided for @books.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get books;

  /// No description provided for @page.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get page;

  /// No description provided for @verses.
  ///
  /// In en, this message translates to:
  /// **'Verses'**
  String get verses;

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @am.
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get am;

  /// No description provided for @pm.
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get pm;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get hours;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get minutes;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'Sec'**
  String get seconds;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @times.
  ///
  /// In en, this message translates to:
  /// **'times'**
  String get times;

  /// No description provided for @defaultLabel.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaultLabel;

  /// No description provided for @fileSizeMb.
  ///
  /// In en, this message translates to:
  /// **'{size} MB'**
  String fileSizeMb(String size);

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String itemsCount(int count);

  /// No description provided for @alQuran.
  ///
  /// In en, this message translates to:
  /// **'Al Quran'**
  String get alQuran;

  /// No description provided for @quran.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get quran;

  /// No description provided for @surah.
  ///
  /// In en, this message translates to:
  /// **'Surah'**
  String get surah;

  /// No description provided for @ayah.
  ///
  /// In en, this message translates to:
  /// **'Ayah'**
  String get ayah;

  /// No description provided for @ayahs.
  ///
  /// In en, this message translates to:
  /// **'Ayahs'**
  String get ayahs;

  /// No description provided for @juz.
  ///
  /// In en, this message translates to:
  /// **'Juz'**
  String get juz;

  /// No description provided for @hizb.
  ///
  /// In en, this message translates to:
  /// **'Hizb'**
  String get hizb;

  /// No description provided for @tafsir.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get tafsir;

  /// No description provided for @translation.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get translation;

  /// No description provided for @transliteration.
  ///
  /// In en, this message translates to:
  /// **'Transliteration'**
  String get transliteration;

  /// No description provided for @meccan.
  ///
  /// In en, this message translates to:
  /// **'Meccan'**
  String get meccan;

  /// No description provided for @medinan.
  ///
  /// In en, this message translates to:
  /// **'Medinan'**
  String get medinan;

  /// No description provided for @uthmani.
  ///
  /// In en, this message translates to:
  /// **'Uthmani'**
  String get uthmani;

  /// No description provided for @indoPak.
  ///
  /// In en, this message translates to:
  /// **'IndoPak'**
  String get indoPak;

  /// No description provided for @searchSurahAyah.
  ///
  /// In en, this message translates to:
  /// **'Search Surah & Ayah'**
  String get searchSurahAyah;

  /// No description provided for @searchSurah.
  ///
  /// In en, this message translates to:
  /// **'Search Surah'**
  String get searchSurah;

  /// No description provided for @searchQuran.
  ///
  /// In en, this message translates to:
  /// **'Search Quran'**
  String get searchQuran;

  /// No description provided for @quranSearch.
  ///
  /// In en, this message translates to:
  /// **'Quran Search'**
  String get quranSearch;

  /// No description provided for @searchName.
  ///
  /// In en, this message translates to:
  /// **'Search Name'**
  String get searchName;

  /// No description provided for @searchAyahNumber.
  ///
  /// In en, this message translates to:
  /// **'Search Ayah'**
  String get searchAyahNumber;

  /// No description provided for @jump.
  ///
  /// In en, this message translates to:
  /// **'Jump'**
  String get jump;

  /// No description provided for @jumpToAyah.
  ///
  /// In en, this message translates to:
  /// **'Jump to Ayah'**
  String get jumpToAyah;

  /// No description provided for @jumpToTafseer.
  ///
  /// In en, this message translates to:
  /// **'Jump to Tafseer'**
  String get jumpToTafseer;

  /// No description provided for @goToAyah.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get goToAyah;

  /// No description provided for @playThisAyah.
  ///
  /// In en, this message translates to:
  /// **'Play This Ayah'**
  String get playThisAyah;

  /// No description provided for @dailyAyah.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get dailyAyah;

  /// No description provided for @seeTafseer.
  ///
  /// In en, this message translates to:
  /// **'See Tafseer'**
  String get seeTafseer;

  /// No description provided for @noTafsirAvailable.
  ///
  /// In en, this message translates to:
  /// **'No Tafsir available for this Ayah'**
  String get noTafsirAvailable;

  /// No description provided for @addTafsirSources.
  ///
  /// In en, this message translates to:
  /// **'Add Tafsir Sources'**
  String get addTafsirSources;

  /// No description provided for @maxTafsirSelectionReached.
  ///
  /// In en, this message translates to:
  /// **'Maximum 2 tafseers can be selected'**
  String get maxTafsirSelectionReached;

  /// No description provided for @searchTafsir.
  ///
  /// In en, this message translates to:
  /// **'Search Tafsir'**
  String get searchTafsir;

  /// No description provided for @tafsirFontSize.
  ///
  /// In en, this message translates to:
  /// **'Tafsir Font Size'**
  String get tafsirFontSize;

  /// No description provided for @copyTafseer.
  ///
  /// In en, this message translates to:
  /// **'Copy Tafseer'**
  String get copyTafseer;

  /// No description provided for @downloadTafsir.
  ///
  /// In en, this message translates to:
  /// **'Download Tafsir'**
  String get downloadTafsir;

  /// No description provided for @downloadTafsirConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Do you want to download this tafsir? This will use mobile data if you are not connected to Wi-Fi.'**
  String get downloadTafsirConfirmation;

  /// No description provided for @noAyahsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No Ayahs available'**
  String get noAyahsAvailable;

  /// No description provided for @selectAyahsToCopy.
  ///
  /// In en, this message translates to:
  /// **'Select Ayahs to Copy'**
  String get selectAyahsToCopy;

  /// No description provided for @copyAyah.
  ///
  /// In en, this message translates to:
  /// **'Copy Ayah'**
  String get copyAyah;

  /// No description provided for @ayahCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Ayah copied to clipboard'**
  String get ayahCopiedToClipboard;

  /// No description provided for @arabicFontSize.
  ///
  /// In en, this message translates to:
  /// **'Arabic Font Size'**
  String get arabicFontSize;

  /// No description provided for @translationFontSize.
  ///
  /// In en, this message translates to:
  /// **'Translation Font Size'**
  String get translationFontSize;

  /// No description provided for @selectArabicFont.
  ///
  /// In en, this message translates to:
  /// **'Select Arabic Font'**
  String get selectArabicFont;

  /// No description provided for @selectTranslation.
  ///
  /// In en, this message translates to:
  /// **'Select Translation'**
  String get selectTranslation;

  /// No description provided for @chooseTranslation.
  ///
  /// In en, this message translates to:
  /// **'Choose Translation'**
  String get chooseTranslation;

  /// No description provided for @chooseUpTo3.
  ///
  /// In en, this message translates to:
  /// **'Choose Up To 3'**
  String get chooseUpTo3;

  /// No description provided for @downloadTranslation.
  ///
  /// In en, this message translates to:
  /// **'Download Translation'**
  String get downloadTranslation;

  /// No description provided for @downloadTranslationConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Do you want to download this translation? This will use mobile data if you are not connected to Wi-Fi.'**
  String get downloadTranslationConfirmation;

  /// No description provided for @noTranslationsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No translations available'**
  String get noTranslationsAvailable;

  /// No description provided for @learnQuranDaily.
  ///
  /// In en, this message translates to:
  /// **'Learn Quran Daily'**
  String get learnQuranDaily;

  /// No description provided for @learnQuranDailySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Build a daily habit by reading, listening regularly.'**
  String get learnQuranDailySubtitle;

  /// No description provided for @quranReference.
  ///
  /// In en, this message translates to:
  /// **'Quran 1:1'**
  String get quranReference;

  /// No description provided for @bismillahirRahmanirRaheem.
  ///
  /// In en, this message translates to:
  /// **'Bismillahir Rahmanir Raheem'**
  String get bismillahirRahmanirRaheem;

  /// No description provided for @bismillahTranslation.
  ///
  /// In en, this message translates to:
  /// **'In the name of Allah, the Most Gracious, the Most Merciful.'**
  String get bismillahTranslation;

  /// No description provided for @copyOptions.
  ///
  /// In en, this message translates to:
  /// **'Copy Options'**
  String get copyOptions;

  /// No description provided for @copyOnlyArabic.
  ///
  /// In en, this message translates to:
  /// **'Only Arabic'**
  String get copyOnlyArabic;

  /// No description provided for @copyOnlyTranslation.
  ///
  /// In en, this message translates to:
  /// **'Only Translation'**
  String get copyOnlyTranslation;

  /// No description provided for @copyArabicAndTranslation.
  ///
  /// In en, this message translates to:
  /// **'Arabic + Translation'**
  String get copyArabicAndTranslation;

  /// No description provided for @copyFull.
  ///
  /// In en, this message translates to:
  /// **'Full Copy'**
  String get copyFull;

  /// No description provided for @normalCopy.
  ///
  /// In en, this message translates to:
  /// **'Normal Copy'**
  String get normalCopy;

  /// No description provided for @copyArabic.
  ///
  /// In en, this message translates to:
  /// **'Copy Arabic'**
  String get copyArabic;

  /// No description provided for @copyTranslation.
  ///
  /// In en, this message translates to:
  /// **'Copy Translation'**
  String get copyTranslation;

  /// No description provided for @searchIn.
  ///
  /// In en, this message translates to:
  /// **'Search In'**
  String get searchIn;

  /// No description provided for @searchBy.
  ///
  /// In en, this message translates to:
  /// **'Search By'**
  String get searchBy;

  /// No description provided for @normal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal;

  /// No description provided for @exact.
  ///
  /// In en, this message translates to:
  /// **'Exact'**
  String get exact;

  /// No description provided for @partial.
  ///
  /// In en, this message translates to:
  /// **'Partial'**
  String get partial;

  /// No description provided for @exactMatch.
  ///
  /// In en, this message translates to:
  /// **'Exact Match'**
  String get exactMatch;

  /// No description provided for @searchNow.
  ///
  /// In en, this message translates to:
  /// **'Search Now'**
  String get searchNow;

  /// No description provided for @searchNotice.
  ///
  /// In en, this message translates to:
  /// **'General Search: Match words in any order'**
  String get searchNotice;

  /// No description provided for @alFatihah.
  ///
  /// In en, this message translates to:
  /// **'Al-Faatiha'**
  String get alFatihah;

  /// No description provided for @alBaqarah.
  ///
  /// In en, this message translates to:
  /// **'Al-Baqara'**
  String get alBaqarah;

  /// No description provided for @aleImran.
  ///
  /// In en, this message translates to:
  /// **'Aal-i-Imraan'**
  String get aleImran;

  /// No description provided for @anNisa.
  ///
  /// In en, this message translates to:
  /// **'An-Nisaa'**
  String get anNisa;

  /// No description provided for @alMaidah.
  ///
  /// In en, this message translates to:
  /// **'Al-Maaida'**
  String get alMaidah;

  /// No description provided for @alAnam.
  ///
  /// In en, this message translates to:
  /// **'Al-An\'aam'**
  String get alAnam;

  /// No description provided for @alAraf.
  ///
  /// In en, this message translates to:
  /// **'Al-A\'raaf'**
  String get alAraf;

  /// No description provided for @alAnfal.
  ///
  /// In en, this message translates to:
  /// **'Al-Anfaal'**
  String get alAnfal;

  /// No description provided for @atTawbah.
  ///
  /// In en, this message translates to:
  /// **'At-Tawba'**
  String get atTawbah;

  /// No description provided for @yunus.
  ///
  /// In en, this message translates to:
  /// **'Yunus'**
  String get yunus;

  /// No description provided for @hud.
  ///
  /// In en, this message translates to:
  /// **'Hud'**
  String get hud;

  /// No description provided for @yusuf.
  ///
  /// In en, this message translates to:
  /// **'Yusuf'**
  String get yusuf;

  /// No description provided for @arRad.
  ///
  /// In en, this message translates to:
  /// **'Ar-Ra\'d'**
  String get arRad;

  /// No description provided for @ibrahim.
  ///
  /// In en, this message translates to:
  /// **'Ibrahim'**
  String get ibrahim;

  /// No description provided for @alHijr.
  ///
  /// In en, this message translates to:
  /// **'Al-Hijr'**
  String get alHijr;

  /// No description provided for @anNahl.
  ///
  /// In en, this message translates to:
  /// **'An-Nahl'**
  String get anNahl;

  /// No description provided for @alIsra.
  ///
  /// In en, this message translates to:
  /// **'Al-Israa'**
  String get alIsra;

  /// No description provided for @alKahf.
  ///
  /// In en, this message translates to:
  /// **'Al-Kahf'**
  String get alKahf;

  /// No description provided for @maryam.
  ///
  /// In en, this message translates to:
  /// **'Maryam'**
  String get maryam;

  /// No description provided for @taha.
  ///
  /// In en, this message translates to:
  /// **'Taa-Haa'**
  String get taha;

  /// No description provided for @alAnbiya.
  ///
  /// In en, this message translates to:
  /// **'Al-Anbiyaa'**
  String get alAnbiya;

  /// No description provided for @alHajj.
  ///
  /// In en, this message translates to:
  /// **'Al-Hajj'**
  String get alHajj;

  /// No description provided for @alMuminun.
  ///
  /// In en, this message translates to:
  /// **'Al-Muminoon'**
  String get alMuminun;

  /// No description provided for @anNur.
  ///
  /// In en, this message translates to:
  /// **'An-Noor'**
  String get anNur;

  /// No description provided for @alFurqan.
  ///
  /// In en, this message translates to:
  /// **'Al-Furqaan'**
  String get alFurqan;

  /// No description provided for @ashShuara.
  ///
  /// In en, this message translates to:
  /// **'Ash-Shu\'araa'**
  String get ashShuara;

  /// No description provided for @anNaml.
  ///
  /// In en, this message translates to:
  /// **'An-Naml'**
  String get anNaml;

  /// No description provided for @alQasas.
  ///
  /// In en, this message translates to:
  /// **'Al-Qasas'**
  String get alQasas;

  /// No description provided for @alAnkabut.
  ///
  /// In en, this message translates to:
  /// **'Al-Ankaboot'**
  String get alAnkabut;

  /// No description provided for @arRum.
  ///
  /// In en, this message translates to:
  /// **'Ar-Room'**
  String get arRum;

  /// No description provided for @luqman.
  ///
  /// In en, this message translates to:
  /// **'Luqman'**
  String get luqman;

  /// No description provided for @asSajdah.
  ///
  /// In en, this message translates to:
  /// **'As-Sajda'**
  String get asSajdah;

  /// No description provided for @alAhzab.
  ///
  /// In en, this message translates to:
  /// **'Al-Ahzaab'**
  String get alAhzab;

  /// No description provided for @saba.
  ///
  /// In en, this message translates to:
  /// **'Saba'**
  String get saba;

  /// No description provided for @fatir.
  ///
  /// In en, this message translates to:
  /// **'Faatir'**
  String get fatir;

  /// No description provided for @yasin.
  ///
  /// In en, this message translates to:
  /// **'Yaseen'**
  String get yasin;

  /// No description provided for @asSaffat.
  ///
  /// In en, this message translates to:
  /// **'As-Saaffaat'**
  String get asSaffat;

  /// No description provided for @sad.
  ///
  /// In en, this message translates to:
  /// **'Saad'**
  String get sad;

  /// No description provided for @azZumar.
  ///
  /// In en, this message translates to:
  /// **'Az-Zumar'**
  String get azZumar;

  /// No description provided for @ghafir.
  ///
  /// In en, this message translates to:
  /// **'Al-Ghaafir'**
  String get ghafir;

  /// No description provided for @fussilat.
  ///
  /// In en, this message translates to:
  /// **'Fussilat'**
  String get fussilat;

  /// No description provided for @ashShura.
  ///
  /// In en, this message translates to:
  /// **'Ash-Shura'**
  String get ashShura;

  /// No description provided for @azZukhruf.
  ///
  /// In en, this message translates to:
  /// **'Az-Zukhruf'**
  String get azZukhruf;

  /// No description provided for @adDukhan.
  ///
  /// In en, this message translates to:
  /// **'Ad-Dukhaan'**
  String get adDukhan;

  /// No description provided for @alJathiyah.
  ///
  /// In en, this message translates to:
  /// **'Al-Jaathiya'**
  String get alJathiyah;

  /// No description provided for @alAhqaf.
  ///
  /// In en, this message translates to:
  /// **'Al-Ahqaf'**
  String get alAhqaf;

  /// No description provided for @muhammad.
  ///
  /// In en, this message translates to:
  /// **'Muhammad'**
  String get muhammad;

  /// No description provided for @alFath.
  ///
  /// In en, this message translates to:
  /// **'Al-Fath'**
  String get alFath;

  /// No description provided for @alHujurat.
  ///
  /// In en, this message translates to:
  /// **'Al-Hujuraat'**
  String get alHujurat;

  /// No description provided for @qaf.
  ///
  /// In en, this message translates to:
  /// **'Qaaf'**
  String get qaf;

  /// No description provided for @adhDhariyat.
  ///
  /// In en, this message translates to:
  /// **'Adh-Dhaariyat'**
  String get adhDhariyat;

  /// No description provided for @atTur.
  ///
  /// In en, this message translates to:
  /// **'At-Tur'**
  String get atTur;

  /// No description provided for @anNajm.
  ///
  /// In en, this message translates to:
  /// **'An-Najm'**
  String get anNajm;

  /// No description provided for @alQamar.
  ///
  /// In en, this message translates to:
  /// **'Al-Qamar'**
  String get alQamar;

  /// No description provided for @arRahman.
  ///
  /// In en, this message translates to:
  /// **'Ar-Rahmaan'**
  String get arRahman;

  /// No description provided for @alWaqiah.
  ///
  /// In en, this message translates to:
  /// **'Al-Waaqia'**
  String get alWaqiah;

  /// No description provided for @alHadid.
  ///
  /// In en, this message translates to:
  /// **'Al-Hadid'**
  String get alHadid;

  /// No description provided for @alMujadilah.
  ///
  /// In en, this message translates to:
  /// **'Al-Mujaadila'**
  String get alMujadilah;

  /// No description provided for @alHashr.
  ///
  /// In en, this message translates to:
  /// **'Al-Hashr'**
  String get alHashr;

  /// No description provided for @alMumtahanah.
  ///
  /// In en, this message translates to:
  /// **'Al-Mumtahana'**
  String get alMumtahanah;

  /// No description provided for @asSaff.
  ///
  /// In en, this message translates to:
  /// **'As-Saff'**
  String get asSaff;

  /// No description provided for @alJumuah.
  ///
  /// In en, this message translates to:
  /// **'Al-Jumu\'a'**
  String get alJumuah;

  /// No description provided for @alMunafiqun.
  ///
  /// In en, this message translates to:
  /// **'Al-Munaafiqoon'**
  String get alMunafiqun;

  /// No description provided for @atTaghabun.
  ///
  /// In en, this message translates to:
  /// **'At-Taghaabun'**
  String get atTaghabun;

  /// No description provided for @atTalaq.
  ///
  /// In en, this message translates to:
  /// **'At-Talaaq'**
  String get atTalaq;

  /// No description provided for @atTahrim.
  ///
  /// In en, this message translates to:
  /// **'At-Tahrim'**
  String get atTahrim;

  /// No description provided for @alMulk.
  ///
  /// In en, this message translates to:
  /// **'Al-Mulk'**
  String get alMulk;

  /// No description provided for @alQalam.
  ///
  /// In en, this message translates to:
  /// **'Al-Qalam'**
  String get alQalam;

  /// No description provided for @alHaqqah.
  ///
  /// In en, this message translates to:
  /// **'Al-Haaqqa'**
  String get alHaqqah;

  /// No description provided for @alMaarij.
  ///
  /// In en, this message translates to:
  /// **'Al-Ma\'aarij'**
  String get alMaarij;

  /// No description provided for @nuh.
  ///
  /// In en, this message translates to:
  /// **'Nooh'**
  String get nuh;

  /// No description provided for @alJinn.
  ///
  /// In en, this message translates to:
  /// **'Al-Jinn'**
  String get alJinn;

  /// No description provided for @alMuzzammil.
  ///
  /// In en, this message translates to:
  /// **'Al-Muzzammil'**
  String get alMuzzammil;

  /// No description provided for @alMuddaththir.
  ///
  /// In en, this message translates to:
  /// **'Al-Muddaththir'**
  String get alMuddaththir;

  /// No description provided for @alQiyamah.
  ///
  /// In en, this message translates to:
  /// **'Al-Qiyaama'**
  String get alQiyamah;

  /// No description provided for @alInsan.
  ///
  /// In en, this message translates to:
  /// **'Al-Insaan'**
  String get alInsan;

  /// No description provided for @alMursalat.
  ///
  /// In en, this message translates to:
  /// **'Al-Mursalaat'**
  String get alMursalat;

  /// No description provided for @anNaba.
  ///
  /// In en, this message translates to:
  /// **'An-Naba'**
  String get anNaba;

  /// No description provided for @anNaziat.
  ///
  /// In en, this message translates to:
  /// **'An-Naazi\'aat'**
  String get anNaziat;

  /// No description provided for @abasa.
  ///
  /// In en, this message translates to:
  /// **'Abasa'**
  String get abasa;

  /// No description provided for @atTakwir.
  ///
  /// In en, this message translates to:
  /// **'At-Takwir'**
  String get atTakwir;

  /// No description provided for @alInfitar.
  ///
  /// In en, this message translates to:
  /// **'Al-Infitaar'**
  String get alInfitar;

  /// No description provided for @alMutaffifin.
  ///
  /// In en, this message translates to:
  /// **'Al-Mutaffifin'**
  String get alMutaffifin;

  /// No description provided for @alInshiqaq.
  ///
  /// In en, this message translates to:
  /// **'Al-Inshiqaaq'**
  String get alInshiqaq;

  /// No description provided for @alBuruj.
  ///
  /// In en, this message translates to:
  /// **'Al-Burooj'**
  String get alBuruj;

  /// No description provided for @atTariq.
  ///
  /// In en, this message translates to:
  /// **'At-Taariq'**
  String get atTariq;

  /// No description provided for @alAla.
  ///
  /// In en, this message translates to:
  /// **'Al-A\'laa'**
  String get alAla;

  /// No description provided for @alGhashiyah.
  ///
  /// In en, this message translates to:
  /// **'Al-Ghaashiya'**
  String get alGhashiyah;

  /// No description provided for @alFajr.
  ///
  /// In en, this message translates to:
  /// **'Al-Fajr'**
  String get alFajr;

  /// No description provided for @alBalad.
  ///
  /// In en, this message translates to:
  /// **'Al-Balad'**
  String get alBalad;

  /// No description provided for @ashShams.
  ///
  /// In en, this message translates to:
  /// **'Ash-Shams'**
  String get ashShams;

  /// No description provided for @alLail.
  ///
  /// In en, this message translates to:
  /// **'Al-Lail'**
  String get alLail;

  /// No description provided for @adDuha.
  ///
  /// In en, this message translates to:
  /// **'Ad-Dhuhaa'**
  String get adDuha;

  /// No description provided for @ashSharh.
  ///
  /// In en, this message translates to:
  /// **'Ash-Sharh'**
  String get ashSharh;

  /// No description provided for @atTin.
  ///
  /// In en, this message translates to:
  /// **'At-Tin'**
  String get atTin;

  /// No description provided for @alAlaq.
  ///
  /// In en, this message translates to:
  /// **'Al-Alaq'**
  String get alAlaq;

  /// No description provided for @alQadr.
  ///
  /// In en, this message translates to:
  /// **'Al-Qadr'**
  String get alQadr;

  /// No description provided for @alBayyinah.
  ///
  /// In en, this message translates to:
  /// **'Al-Bayyina'**
  String get alBayyinah;

  /// No description provided for @azZalzalah.
  ///
  /// In en, this message translates to:
  /// **'Az-Zalzala'**
  String get azZalzalah;

  /// No description provided for @alAdiyat.
  ///
  /// In en, this message translates to:
  /// **'Al-Aadiyaat'**
  String get alAdiyat;

  /// No description provided for @alQariah.
  ///
  /// In en, this message translates to:
  /// **'Al-Qaari\'a'**
  String get alQariah;

  /// No description provided for @atTakathur.
  ///
  /// In en, this message translates to:
  /// **'At-Takaathur'**
  String get atTakathur;

  /// No description provided for @alAsr.
  ///
  /// In en, this message translates to:
  /// **'Al-Asr'**
  String get alAsr;

  /// No description provided for @alHumazah.
  ///
  /// In en, this message translates to:
  /// **'Al-Humaza'**
  String get alHumazah;

  /// No description provided for @alFil.
  ///
  /// In en, this message translates to:
  /// **'Al-Fil'**
  String get alFil;

  /// No description provided for @quraish.
  ///
  /// In en, this message translates to:
  /// **'Quraish'**
  String get quraish;

  /// No description provided for @alMaun.
  ///
  /// In en, this message translates to:
  /// **'Al-Maa\'un'**
  String get alMaun;

  /// No description provided for @alKawthar.
  ///
  /// In en, this message translates to:
  /// **'Al-Kawthar'**
  String get alKawthar;

  /// No description provided for @alKafirun.
  ///
  /// In en, this message translates to:
  /// **'Al-Kaafiroon'**
  String get alKafirun;

  /// No description provided for @anNasr.
  ///
  /// In en, this message translates to:
  /// **'An-Nasr'**
  String get anNasr;

  /// No description provided for @alMasad.
  ///
  /// In en, this message translates to:
  /// **'Al-Masad'**
  String get alMasad;

  /// No description provided for @alIkhlas.
  ///
  /// In en, this message translates to:
  /// **'Al-Ikhlaas'**
  String get alIkhlas;

  /// No description provided for @alFalaq.
  ///
  /// In en, this message translates to:
  /// **'Al-Falaq'**
  String get alFalaq;

  /// No description provided for @anNas.
  ///
  /// In en, this message translates to:
  /// **'An-Naas'**
  String get anNas;

  /// No description provided for @hadith.
  ///
  /// In en, this message translates to:
  /// **'Hadith'**
  String get hadith;

  /// No description provided for @searchHadith.
  ///
  /// In en, this message translates to:
  /// **'Search Hadith'**
  String get searchHadith;

  /// No description provided for @jumpHadith.
  ///
  /// In en, this message translates to:
  /// **'Jump'**
  String get jumpHadith;

  /// No description provided for @dailyHadith.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get dailyHadith;

  /// No description provided for @hadithSearch.
  ///
  /// In en, this message translates to:
  /// **'Hadith Search'**
  String get hadithSearch;

  /// No description provided for @hadithHomePage.
  ///
  /// In en, this message translates to:
  /// **'Hadith Home Page'**
  String get hadithHomePage;

  /// No description provided for @searchHadithNumberAndWord.
  ///
  /// In en, this message translates to:
  /// **'Search by Hadith Number / Word'**
  String get searchHadithNumberAndWord;

  /// No description provided for @selectBooks.
  ///
  /// In en, this message translates to:
  /// **'Select Books'**
  String get selectBooks;

  /// No description provided for @selectBookOrSearchAllBooks.
  ///
  /// In en, this message translates to:
  /// **'Select Book / Search All Books'**
  String get selectBookOrSearchAllBooks;

  /// No description provided for @selectSearchMethod.
  ///
  /// In en, this message translates to:
  /// **'Select Search Method'**
  String get selectSearchMethod;

  /// No description provided for @subjectwise.
  ///
  /// In en, this message translates to:
  /// **'Subjectwise'**
  String get subjectwise;

  /// No description provided for @searchByChapterName.
  ///
  /// In en, this message translates to:
  /// **'Search by chapter name'**
  String get searchByChapterName;

  /// No description provided for @hadithNumber.
  ///
  /// In en, this message translates to:
  /// **'Hadith : {number}'**
  String hadithNumber(int number);

  /// No description provided for @hadithNoLabel.
  ///
  /// In en, this message translates to:
  /// **'Hadith No: {number}'**
  String hadithNoLabel(String number);

  /// No description provided for @hadithRange.
  ///
  /// In en, this message translates to:
  /// **'Hadith: {start} - {end}'**
  String hadithRange(String start, String end);

  /// No description provided for @hadithCount.
  ///
  /// In en, this message translates to:
  /// **'Hadith'**
  String get hadithCount;

  /// No description provided for @totalHadithCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Hadiths'**
  String totalHadithCount(String count);

  /// No description provided for @hadithDetailFooter.
  ///
  /// In en, this message translates to:
  /// **'This hadith is collected from Sahih Bukhari. See reference for more details.'**
  String get hadithDetailFooter;

  /// No description provided for @hadithCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Hadith copied to clipboard'**
  String get hadithCopiedToClipboard;

  /// No description provided for @hadithBookmarked.
  ///
  /// In en, this message translates to:
  /// **'Hadith bookmarked'**
  String get hadithBookmarked;

  /// No description provided for @sahihBukhari.
  ///
  /// In en, this message translates to:
  /// **'Sahih Bukhari'**
  String get sahihBukhari;

  /// No description provided for @bookOfFaith.
  ///
  /// In en, this message translates to:
  /// **'Book of Faith'**
  String get bookOfFaith;

  /// No description provided for @sahih.
  ///
  /// In en, this message translates to:
  /// **'Sahih'**
  String get sahih;

  /// No description provided for @narratedByUmar.
  ///
  /// In en, this message translates to:
  /// **'Narrated by Umar ibn al-Khattab (RA)'**
  String get narratedByUmar;

  /// No description provided for @hadithTranslationExample.
  ///
  /// In en, this message translates to:
  /// **'The deeds are considered by the intentions, and a person will get the reward according to what he has intended. So whoever emigrated for worldly benefits or for a woman to marry, his emigration was for what he emigrated for.'**
  String get hadithTranslationExample;

  /// No description provided for @thisIsNote.
  ///
  /// In en, this message translates to:
  /// **'this is note'**
  String get thisIsNote;

  /// No description provided for @hadithFooterExample.
  ///
  /// In en, this message translates to:
  /// **'This hadith is from Sahih Bukhari, Book 1, Hadith 1'**
  String get hadithFooterExample;

  /// No description provided for @jumpToHadith.
  ///
  /// In en, this message translates to:
  /// **'Jump to Hadith'**
  String get jumpToHadith;

  /// No description provided for @selectHadithBook.
  ///
  /// In en, this message translates to:
  /// **'Select Hadith Book'**
  String get selectHadithBook;

  /// No description provided for @hadithBookPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Select a hadith book'**
  String get hadithBookPlaceholder;

  /// No description provided for @hadithNumberPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter hadith number'**
  String get hadithNumberPlaceholder;

  /// No description provided for @pleaseSelectBookFirst.
  ///
  /// In en, this message translates to:
  /// **'Please select a book first'**
  String get pleaseSelectBookFirst;

  /// No description provided for @pleaseEnterHadithNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter hadith number'**
  String get pleaseEnterHadithNumber;

  /// No description provided for @invalidHadithNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid hadith number'**
  String get invalidHadithNumber;

  /// No description provided for @hadithNumberMustBeFourDigits.
  ///
  /// In en, this message translates to:
  /// **'Hadith number must be 1-4 digits'**
  String get hadithNumberMustBeFourDigits;

  /// No description provided for @hadithNotFound.
  ///
  /// In en, this message translates to:
  /// **'Hadith not found'**
  String get hadithNotFound;

  /// No description provided for @copyFullHadith.
  ///
  /// In en, this message translates to:
  /// **'Copy Full Hadith'**
  String get copyFullHadith;

  /// No description provided for @learnHadithDaily.
  ///
  /// In en, this message translates to:
  /// **'Learn Hadith Daily'**
  String get learnHadithDaily;

  /// No description provided for @learnHadithDailySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Build a daily habit by reading, listening regularly.'**
  String get learnHadithDailySubtitle;

  /// No description provided for @downloadBook.
  ///
  /// In en, this message translates to:
  /// **'Download Book'**
  String get downloadBook;

  /// No description provided for @downloadBookConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Do you want to download this book? This will use mobile data if you are not connected to Wi-Fi.'**
  String get downloadBookConfirmation;

  /// No description provided for @downloadAll.
  ///
  /// In en, this message translates to:
  /// **'Download All'**
  String get downloadAll;

  /// No description provided for @downloadAllConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Do you want to download all items? This will use mobile data if you are not connected to Wi-Fi.'**
  String get downloadAllConfirmation;

  /// No description provided for @dua.
  ///
  /// In en, this message translates to:
  /// **'Dua'**
  String get dua;

  /// No description provided for @duas.
  ///
  /// In en, this message translates to:
  /// **'Duas'**
  String get duas;

  /// No description provided for @duaAndRuqyah.
  ///
  /// In en, this message translates to:
  /// **'Dua & Ruqyah'**
  String get duaAndRuqyah;

  /// No description provided for @duaAndRuqyahDescription.
  ///
  /// In en, this message translates to:
  /// **'A comprehensive collection of authentic duas and ruqyah from Quran and Sunnah'**
  String get duaAndRuqyahDescription;

  /// No description provided for @dailyDuas.
  ///
  /// In en, this message translates to:
  /// **'Daily Duas'**
  String get dailyDuas;

  /// No description provided for @morningAndEvening.
  ///
  /// In en, this message translates to:
  /// **'Morning-Evening'**
  String get morningAndEvening;

  /// No description provided for @ruqyah.
  ///
  /// In en, this message translates to:
  /// **'Ruqyah'**
  String get ruqyah;

  /// No description provided for @spiritualHealing.
  ///
  /// In en, this message translates to:
  /// **'Spiritual Healing'**
  String get spiritualHealing;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @browseByCategory.
  ///
  /// In en, this message translates to:
  /// **'Browse by category'**
  String get browseByCategory;

  /// No description provided for @subcat.
  ///
  /// In en, this message translates to:
  /// **'Subcategories'**
  String get subcat;

  /// No description provided for @subcategoriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Subcategories'**
  String subcategoriesCount(String count);

  /// No description provided for @jumpDua.
  ///
  /// In en, this message translates to:
  /// **'Jump'**
  String get jumpDua;

  /// No description provided for @dailyDua.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get dailyDua;

  /// No description provided for @duaInfo.
  ///
  /// In en, this message translates to:
  /// **'Dua Info'**
  String get duaInfo;

  /// No description provided for @duaSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get duaSchedule;

  /// No description provided for @searchDuaRuqyah.
  ///
  /// In en, this message translates to:
  /// **'Search Dua & Ruqyah'**
  String get searchDuaRuqyah;

  /// No description provided for @duaHomePage.
  ///
  /// In en, this message translates to:
  /// **'Dua Home Page'**
  String get duaHomePage;

  /// No description provided for @todaysDua.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Dua'**
  String get todaysDua;

  /// No description provided for @todaysDuaTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Dua'**
  String get todaysDuaTitle;

  /// No description provided for @todaysInspiration.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Inspiration'**
  String get todaysInspiration;

  /// No description provided for @addDuasFromDuaDetailsPage.
  ///
  /// In en, this message translates to:
  /// **'Add duas from the dua details page'**
  String get addDuasFromDuaDetailsPage;

  /// No description provided for @removeFromSchedule.
  ///
  /// In en, this message translates to:
  /// **'Remove from Schedule'**
  String get removeFromSchedule;

  /// No description provided for @removeFromScheduleConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove this dua from the schedule?'**
  String get removeFromScheduleConfirmation;

  /// No description provided for @goToDua.
  ///
  /// In en, this message translates to:
  /// **'Go to Dua'**
  String get goToDua;

  /// No description provided for @morningEveningDuas.
  ///
  /// In en, this message translates to:
  /// **'Morning-Evening'**
  String get morningEveningDuas;

  /// No description provided for @morningDua.
  ///
  /// In en, this message translates to:
  /// **'Morning Dua'**
  String get morningDua;

  /// No description provided for @quranicDuas.
  ///
  /// In en, this message translates to:
  /// **'Quranic Duas'**
  String get quranicDuas;

  /// No description provided for @prophetsDuas.
  ///
  /// In en, this message translates to:
  /// **'Prophet\'s Duas'**
  String get prophetsDuas;

  /// No description provided for @dailyLifeDuas.
  ///
  /// In en, this message translates to:
  /// **'Daily Life Duas'**
  String get dailyLifeDuas;

  /// No description provided for @travelingDuas.
  ///
  /// In en, this message translates to:
  /// **'Traveling Duas'**
  String get travelingDuas;

  /// No description provided for @generalRuqyah.
  ///
  /// In en, this message translates to:
  /// **'General Ruqyah'**
  String get generalRuqyah;

  /// No description provided for @evilEyeProtection.
  ///
  /// In en, this message translates to:
  /// **'Evil Eye Protection'**
  String get evilEyeProtection;

  /// No description provided for @sicknessHealing.
  ///
  /// In en, this message translates to:
  /// **'Sickness & Healing'**
  String get sicknessHealing;

  /// No description provided for @briefRuqyah.
  ///
  /// In en, this message translates to:
  /// **'Brief Ruqyah'**
  String get briefRuqyah;

  /// No description provided for @mediumRuqyah.
  ///
  /// In en, this message translates to:
  /// **'Medium Ruqyah'**
  String get mediumRuqyah;

  /// No description provided for @longRuqyah.
  ///
  /// In en, this message translates to:
  /// **'Long Ruqyah'**
  String get longRuqyah;

  /// No description provided for @searchBySubcategoriesName.
  ///
  /// In en, this message translates to:
  /// **'Search by Subcategories Name'**
  String get searchBySubcategoriesName;

  /// No description provided for @didNotMatchSubcategories.
  ///
  /// In en, this message translates to:
  /// **'did not match any subcategories'**
  String get didNotMatchSubcategories;

  /// No description provided for @duasCount.
  ///
  /// In en, this message translates to:
  /// **'{count} duas'**
  String duasCount(String count);

  /// No description provided for @topicsCount.
  ///
  /// In en, this message translates to:
  /// **'Topics'**
  String get topicsCount;

  /// No description provided for @noDuasFound.
  ///
  /// In en, this message translates to:
  /// **'No duas found'**
  String get noDuasFound;

  /// No description provided for @subCategories.
  ///
  /// In en, this message translates to:
  /// **'Sub Categories'**
  String get subCategories;

  /// No description provided for @ruqyahSubCategories.
  ///
  /// In en, this message translates to:
  /// **'Ruqyah Sub Categories'**
  String get ruqyahSubCategories;

  /// No description provided for @duaCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Dua copied to clipboard'**
  String get duaCopiedToClipboard;

  /// No description provided for @duaBookmarked.
  ///
  /// In en, this message translates to:
  /// **'Dua bookmarked'**
  String get duaBookmarked;

  /// No description provided for @shareFunctionalityComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Share functionality coming soon'**
  String get shareFunctionalityComingSoon;

  /// No description provided for @ruqyahCount.
  ///
  /// In en, this message translates to:
  /// **'Ruqyah'**
  String get ruqyahCount;

  /// No description provided for @noRuqyahsFound.
  ///
  /// In en, this message translates to:
  /// **'No Ruqyahs Found'**
  String get noRuqyahsFound;

  /// No description provided for @audioNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Audio not available for this dua'**
  String get audioNotAvailable;

  /// No description provided for @forStartingTheDayWithBlessings.
  ///
  /// In en, this message translates to:
  /// **'for starting the day with blessings'**
  String get forStartingTheDayWithBlessings;

  /// No description provided for @learnDuaRuqyahDaily.
  ///
  /// In en, this message translates to:
  /// **'Learn Dua & Ruqyah Daily'**
  String get learnDuaRuqyahDaily;

  /// No description provided for @learnDuaRuqyahDailySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Build a daily habit by reading, listening regularly.'**
  String get learnDuaRuqyahDailySubtitle;

  /// No description provided for @totalDua.
  ///
  /// In en, this message translates to:
  /// **'Total Dua'**
  String get totalDua;

  /// No description provided for @salah.
  ///
  /// In en, this message translates to:
  /// **'Salah'**
  String get salah;

  /// No description provided for @salahTrackerTitle.
  ///
  /// In en, this message translates to:
  /// **'Salah Tracker'**
  String get salahTrackerTitle;

  /// No description provided for @salahTrackerQuote.
  ///
  /// In en, this message translates to:
  /// **'Surely the prayers at fixed hours have been enjoined upon the believers.'**
  String get salahTrackerQuote;

  /// No description provided for @todaysPrayers.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Prayers'**
  String get todaysPrayers;

  /// No description provided for @weeklyOverview.
  ///
  /// In en, this message translates to:
  /// **'Weekly Overview'**
  String get weeklyOverview;

  /// No description provided for @weeklyProgress.
  ///
  /// In en, this message translates to:
  /// **'Weekly Progress'**
  String get weeklyProgress;

  /// No description provided for @byPrayer.
  ///
  /// In en, this message translates to:
  /// **'By Prayer'**
  String get byPrayer;

  /// No description provided for @prayersCompleted.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} prayers completed'**
  String prayersCompleted(int completed, int total);

  /// No description provided for @prayed.
  ///
  /// In en, this message translates to:
  /// **'prayed'**
  String get prayed;

  /// No description provided for @yourProgress.
  ///
  /// In en, this message translates to:
  /// **'Your progress'**
  String get yourProgress;

  /// No description provided for @markAllAsPrayed.
  ///
  /// In en, this message translates to:
  /// **'Mark all as prayed'**
  String get markAllAsPrayed;

  /// No description provided for @unmarkAllAsPrayed.
  ///
  /// In en, this message translates to:
  /// **'Unmark all prayers'**
  String get unmarkAllAsPrayed;

  /// No description provided for @fajr.
  ///
  /// In en, this message translates to:
  /// **'Fajr'**
  String get fajr;

  /// No description provided for @sunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get sunrise;

  /// No description provided for @dhuhr.
  ///
  /// In en, this message translates to:
  /// **'Dhuhr'**
  String get dhuhr;

  /// No description provided for @asr.
  ///
  /// In en, this message translates to:
  /// **'Asr'**
  String get asr;

  /// No description provided for @sunset.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get sunset;

  /// No description provided for @maghrib.
  ///
  /// In en, this message translates to:
  /// **'Maghrib'**
  String get maghrib;

  /// No description provided for @isha.
  ///
  /// In en, this message translates to:
  /// **'Isha'**
  String get isha;

  /// No description provided for @imsak.
  ///
  /// In en, this message translates to:
  /// **'Imsak'**
  String get imsak;

  /// No description provided for @suhoor.
  ///
  /// In en, this message translates to:
  /// **'Suhoor'**
  String get suhoor;

  /// No description provided for @iftar.
  ///
  /// In en, this message translates to:
  /// **'Iftar'**
  String get iftar;

  /// No description provided for @duha.
  ///
  /// In en, this message translates to:
  /// **'Duha'**
  String get duha;

  /// No description provided for @todaySuhoorTime.
  ///
  /// In en, this message translates to:
  /// **'Today Suhoor At'**
  String get todaySuhoorTime;

  /// No description provided for @todayIftarTime.
  ///
  /// In en, this message translates to:
  /// **'Today Iftar At'**
  String get todayIftarTime;

  /// No description provided for @duhaTime.
  ///
  /// In en, this message translates to:
  /// **'Duha Time'**
  String get duhaTime;

  /// No description provided for @prohibitedTime.
  ///
  /// In en, this message translates to:
  /// **'Prohibited'**
  String get prohibitedTime;

  /// No description provided for @duhaTimeRange.
  ///
  /// In en, this message translates to:
  /// **'Duha: {startTime} - {endTime}'**
  String duhaTimeRange(String startTime, String endTime);

  /// No description provided for @nextPrayerIn.
  ///
  /// In en, this message translates to:
  /// **'{prayer} in {countdown}'**
  String nextPrayerIn(String prayer, String countdown);

  /// No description provided for @imsakWithTime.
  ///
  /// In en, this message translates to:
  /// **'Imsak {time}'**
  String imsakWithTime(String time);

  /// No description provided for @sunriseWithTime.
  ///
  /// In en, this message translates to:
  /// **'Sunrise {time}'**
  String sunriseWithTime(String time);

  /// No description provided for @qibla.
  ///
  /// In en, this message translates to:
  /// **'Qibla'**
  String get qibla;

  /// No description provided for @mosque.
  ///
  /// In en, this message translates to:
  /// **'Mosque'**
  String get mosque;

  /// No description provided for @hajj.
  ///
  /// In en, this message translates to:
  /// **'Hajj'**
  String get hajj;

  /// No description provided for @siyam.
  ///
  /// In en, this message translates to:
  /// **'Siyam'**
  String get siyam;

  /// No description provided for @zakat.
  ///
  /// In en, this message translates to:
  /// **'Zakat'**
  String get zakat;

  /// No description provided for @halal.
  ///
  /// In en, this message translates to:
  /// **'Halal'**
  String get halal;

  /// No description provided for @sihr.
  ///
  /// In en, this message translates to:
  /// **'Sihr'**
  String get sihr;

  /// No description provided for @namesOfAllah.
  ///
  /// In en, this message translates to:
  /// **'99 Names'**
  String get namesOfAllah;

  /// No description provided for @prayerTimesLabel.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times'**
  String get prayerTimesLabel;

  /// No description provided for @prayerTimesNotification.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times Notification'**
  String get prayerTimesNotification;

  /// No description provided for @prayerTimesNotificationDesc.
  ///
  /// In en, this message translates to:
  /// **'Show prayer times in notification bar'**
  String get prayerTimesNotificationDesc;

  /// No description provided for @generalSettings.
  ///
  /// In en, this message translates to:
  /// **'General Settings'**
  String get generalSettings;

  /// No description provided for @keepScreenOn.
  ///
  /// In en, this message translates to:
  /// **'Keep Screen On'**
  String get keepScreenOn;

  /// No description provided for @notificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification Settings'**
  String get notificationSettings;

  /// No description provided for @settingsFeatureComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Settings feature coming soon'**
  String get settingsFeatureComingSoon;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String version(String version);

  /// No description provided for @viewSettings.
  ///
  /// In en, this message translates to:
  /// **'View Settings'**
  String get viewSettings;

  /// No description provided for @showArabic.
  ///
  /// In en, this message translates to:
  /// **'Show Arabic'**
  String get showArabic;

  /// No description provided for @showTranslation.
  ///
  /// In en, this message translates to:
  /// **'Show Translation'**
  String get showTranslation;

  /// No description provided for @showReference.
  ///
  /// In en, this message translates to:
  /// **'Show Reference'**
  String get showReference;

  /// No description provided for @showChapter.
  ///
  /// In en, this message translates to:
  /// **'Show Chapter'**
  String get showChapter;

  /// No description provided for @tashkeel.
  ///
  /// In en, this message translates to:
  /// **'Tashkeel'**
  String get tashkeel;

  /// No description provided for @tajweedColor.
  ///
  /// In en, this message translates to:
  /// **'Tajweed Color'**
  String get tajweedColor;

  /// No description provided for @viewTajweedRules.
  ///
  /// In en, this message translates to:
  /// **'View Tajweed Rules'**
  String get viewTajweedRules;

  /// No description provided for @wordByWord.
  ///
  /// In en, this message translates to:
  /// **'Word by Word'**
  String get wordByWord;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @arabicOrTranslationRequired.
  ///
  /// In en, this message translates to:
  /// **'At least Arabic or Translation must be enabled'**
  String get arabicOrTranslationRequired;

  /// No description provided for @fontSettings.
  ///
  /// In en, this message translates to:
  /// **'Font Settings'**
  String get fontSettings;

  /// No description provided for @arabicFont.
  ///
  /// In en, this message translates to:
  /// **'Arabic Font'**
  String get arabicFont;

  /// No description provided for @themeSettings.
  ///
  /// In en, this message translates to:
  /// **'Theme Settings'**
  String get themeSettings;

  /// No description provided for @audioSettings.
  ///
  /// In en, this message translates to:
  /// **'Audio Settings'**
  String get audioSettings;

  /// No description provided for @onlineAudioStream.
  ///
  /// In en, this message translates to:
  /// **'Online Audio Stream'**
  String get onlineAudioStream;

  /// No description provided for @startSurah.
  ///
  /// In en, this message translates to:
  /// **'Start Surah'**
  String get startSurah;

  /// No description provided for @endSurah.
  ///
  /// In en, this message translates to:
  /// **'End Surah'**
  String get endSurah;

  /// No description provided for @selectReciter.
  ///
  /// In en, this message translates to:
  /// **'Select Reciter'**
  String get selectReciter;

  /// No description provided for @ayahRepeat.
  ///
  /// In en, this message translates to:
  /// **'Ayah Repeat'**
  String get ayahRepeat;

  /// No description provided for @playbackSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback Speed'**
  String get playbackSpeed;

  /// No description provided for @playAudio.
  ///
  /// In en, this message translates to:
  /// **'Play Audio'**
  String get playAudio;

  /// No description provided for @selectStart.
  ///
  /// In en, this message translates to:
  /// **'Select Start'**
  String get selectStart;

  /// No description provided for @selectEnd.
  ///
  /// In en, this message translates to:
  /// **'Select End'**
  String get selectEnd;

  /// No description provided for @memorizationSettings.
  ///
  /// In en, this message translates to:
  /// **'Memorization Settings'**
  String get memorizationSettings;

  /// No description provided for @settingsSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep One Ummah app Safe from Ads'**
  String get settingsSupportTitle;

  /// No description provided for @settingsSupportBody.
  ///
  /// In en, this message translates to:
  /// **'He who called (people) to Righteousness, there would be rewards (assured) for him like the rewards of those who adhered to it, without their rewards being diminished in any respect.'**
  String get settingsSupportBody;

  /// No description provided for @settingsSupportReference.
  ///
  /// In en, this message translates to:
  /// **'-Sahih Muslim: 2674'**
  String get settingsSupportReference;

  /// No description provided for @settingsSupportCta.
  ///
  /// In en, this message translates to:
  /// **'I Want to Support'**
  String get settingsSupportCta;

  /// No description provided for @mainMenu.
  ///
  /// In en, this message translates to:
  /// **'Main Menu'**
  String get mainMenu;

  /// No description provided for @supportUs.
  ///
  /// In en, this message translates to:
  /// **'Support Us'**
  String get supportUs;

  /// No description provided for @others.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get others;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @copyrightWarning.
  ///
  /// In en, this message translates to:
  /// **'Copyright Warning'**
  String get copyrightWarning;

  /// No description provided for @aboutUs.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get aboutUs;

  /// No description provided for @aboutThisApp.
  ///
  /// In en, this message translates to:
  /// **'About This App'**
  String get aboutThisApp;

  /// No description provided for @thanksAndCredit.
  ///
  /// In en, this message translates to:
  /// **'Thanks & Credit'**
  String get thanksAndCredit;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @giveRating.
  ///
  /// In en, this message translates to:
  /// **'Give Rating'**
  String get giveRating;

  /// No description provided for @shareApp.
  ///
  /// In en, this message translates to:
  /// **'Share App'**
  String get shareApp;

  /// No description provided for @visitWebsite.
  ///
  /// In en, this message translates to:
  /// **'Visit Website'**
  String get visitWebsite;

  /// No description provided for @goToDemoPage.
  ///
  /// In en, this message translates to:
  /// **'Go to Demo Page'**
  String get goToDemoPage;

  /// No description provided for @features.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get features;

  /// No description provided for @readAndListen.
  ///
  /// In en, this message translates to:
  /// **'Read & Listen'**
  String get readAndListen;

  /// No description provided for @propheticSayings.
  ///
  /// In en, this message translates to:
  /// **'Prophetic Sayings'**
  String get propheticSayings;

  /// No description provided for @supplications.
  ///
  /// In en, this message translates to:
  /// **'Supplications'**
  String get supplications;

  /// No description provided for @islamicDates.
  ///
  /// In en, this message translates to:
  /// **'Islamic Dates'**
  String get islamicDates;

  /// No description provided for @donate.
  ///
  /// In en, this message translates to:
  /// **'Donate'**
  String get donate;

  /// No description provided for @dailyNotification.
  ///
  /// In en, this message translates to:
  /// **'Daily Notification'**
  String get dailyNotification;

  /// No description provided for @dailyNotificationDesc.
  ///
  /// In en, this message translates to:
  /// **'Receive daily reminders'**
  String get dailyNotificationDesc;

  /// No description provided for @notificationNext.
  ///
  /// In en, this message translates to:
  /// **'Next:'**
  String get notificationNext;

  /// No description provided for @syncWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sync with Google'**
  String get syncWithGoogle;

  /// No description provided for @syncWithGoogleMessage.
  ///
  /// In en, this message translates to:
  /// **'To save your collection, sync with Google.'**
  String get syncWithGoogleMessage;

  /// No description provided for @signedIn.
  ///
  /// In en, this message translates to:
  /// **'Signed in successfully'**
  String get signedIn;

  /// No description provided for @signedOut.
  ///
  /// In en, this message translates to:
  /// **'Signed out successfully'**
  String get signedOut;

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign in failed'**
  String get signInFailed;

  /// No description provided for @importSuccess.
  ///
  /// In en, this message translates to:
  /// **'Import successful'**
  String get importSuccess;

  /// No description provided for @exportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Export successful'**
  String get exportSuccess;

  /// No description provided for @invalidFileFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid file format'**
  String get invalidFileFormat;

  /// No description provided for @importButton.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importButton;

  /// No description provided for @exportButton.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get exportButton;

  /// No description provided for @exportDialogMessage1.
  ///
  /// In en, this message translates to:
  /// **'To backup your bookmarks and pins, '**
  String get exportDialogMessage1;

  /// No description provided for @exportDialogExportWord.
  ///
  /// In en, this message translates to:
  /// **'\'Export\''**
  String get exportDialogExportWord;

  /// No description provided for @exportDialogMessage2.
  ///
  /// In en, this message translates to:
  /// **' click the button and select a folder.'**
  String get exportDialogMessage2;

  /// No description provided for @exportDialogMessage3.
  ///
  /// In en, this message translates to:
  /// **'To restore your previously backed up bookmarks and pins, '**
  String get exportDialogMessage3;

  /// No description provided for @exportDialogImportWord.
  ///
  /// In en, this message translates to:
  /// **'\'Import\''**
  String get exportDialogImportWord;

  /// No description provided for @exportDialogMessage4.
  ///
  /// In en, this message translates to:
  /// **' click the button and select your backup file.'**
  String get exportDialogMessage4;

  /// No description provided for @tajweedRules.
  ///
  /// In en, this message translates to:
  /// **'Tajweed Rules'**
  String get tajweedRules;

  /// No description provided for @detailedTajweedRules.
  ///
  /// In en, this message translates to:
  /// **'Detailed Tajweed Rules'**
  String get detailedTajweedRules;

  /// No description provided for @foundTimes.
  ///
  /// In en, this message translates to:
  /// **'found {count} times'**
  String foundTimes(int count);

  /// No description provided for @tajweedMustStop.
  ///
  /// In en, this message translates to:
  /// **'Must Stop'**
  String get tajweedMustStop;

  /// No description provided for @tajweedMustStopMeaning.
  ///
  /// In en, this message translates to:
  /// **'Obligatory stop'**
  String get tajweedMustStopMeaning;

  /// No description provided for @tajweedBetterToStop.
  ///
  /// In en, this message translates to:
  /// **'Better to Stop'**
  String get tajweedBetterToStop;

  /// No description provided for @tajweedBetterToStopMeaning.
  ///
  /// In en, this message translates to:
  /// **'Preferable to stop'**
  String get tajweedBetterToStopMeaning;

  /// No description provided for @tajweedPauseAtOne.
  ///
  /// In en, this message translates to:
  /// **'Pause at One'**
  String get tajweedPauseAtOne;

  /// No description provided for @tajweedPauseAtOneMeaning.
  ///
  /// In en, this message translates to:
  /// **'Stop at one of the marked places'**
  String get tajweedPauseAtOneMeaning;

  /// No description provided for @tajweedSlightPause.
  ///
  /// In en, this message translates to:
  /// **'A Slight Pause'**
  String get tajweedSlightPause;

  /// No description provided for @tajweedSlightPauseMeaning.
  ///
  /// In en, this message translates to:
  /// **'Brief pause without breaking breath'**
  String get tajweedSlightPauseMeaning;

  /// No description provided for @tajweedStopOrContinue.
  ///
  /// In en, this message translates to:
  /// **'Stop or Continue'**
  String get tajweedStopOrContinue;

  /// No description provided for @tajweedStopOrContinueMeaning.
  ///
  /// In en, this message translates to:
  /// **'Optional stop, both are permissible'**
  String get tajweedStopOrContinueMeaning;

  /// No description provided for @tajweedDontStop.
  ///
  /// In en, this message translates to:
  /// **'Don\'t Stop'**
  String get tajweedDontStop;

  /// No description provided for @tajweedDontStopMeaning.
  ///
  /// In en, this message translates to:
  /// **'Prohibited to stop'**
  String get tajweedDontStopMeaning;

  /// No description provided for @tajweedBetterToContinue.
  ///
  /// In en, this message translates to:
  /// **'Better to Continue'**
  String get tajweedBetterToContinue;

  /// No description provided for @tajweedBetterToContinueMeaning.
  ///
  /// In en, this message translates to:
  /// **'Preferable to continue without stopping'**
  String get tajweedBetterToContinueMeaning;

  /// No description provided for @tajweedHamzatAlWasl.
  ///
  /// In en, this message translates to:
  /// **'Hamzat Al Wasl'**
  String get tajweedHamzatAlWasl;

  /// No description provided for @tajweedHamzatAlWaslDesc.
  ///
  /// In en, this message translates to:
  /// **'Hamzat Al Wasl is represented by small (ص) on top of Alif and it is read when the verse is started by it. However, if it comes in the middle of verse at the start of a word or within a word, then it is silent. Also, if it comes after a Waqf (Pause) sign at the beginning of a word and you stop at that sign, then it is read.'**
  String get tajweedHamzatAlWaslDesc;

  /// No description provided for @tajweedLaamShamsiyyah.
  ///
  /// In en, this message translates to:
  /// **'Laam Ash-Shamsiyyah - (اللام الشمسية)'**
  String get tajweedLaamShamsiyyah;

  /// No description provided for @tajweedLaamShamsiyyahDesc.
  ///
  /// In en, this message translates to:
  /// **'Laam Ash-Shamsiyyah - (اللام الشمسية) Silent Laam within a word.'**
  String get tajweedLaamShamsiyyahDesc;

  /// No description provided for @tajweedMaddaNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal Prolongation: 2 Vowels'**
  String get tajweedMaddaNormal;

  /// No description provided for @tajweedMaddaNormalDesc.
  ///
  /// In en, this message translates to:
  /// **'Normal prolongation of 2 vowels'**
  String get tajweedMaddaNormalDesc;

  /// No description provided for @tajweedMaddaPermissible.
  ///
  /// In en, this message translates to:
  /// **'Permissible Prolongation: 2, 4, 6 Vowels'**
  String get tajweedMaddaPermissible;

  /// No description provided for @tajweedMaddaPermissibleDesc.
  ///
  /// In en, this message translates to:
  /// **'Permissible prolongation that can be extended by 2, 4, or 6 vowels'**
  String get tajweedMaddaPermissibleDesc;

  /// No description provided for @tajweedMaddaNecessary.
  ///
  /// In en, this message translates to:
  /// **'Necessary Prolongation: 6 Vowels'**
  String get tajweedMaddaNecessary;

  /// No description provided for @tajweedMaddaNecessaryDesc.
  ///
  /// In en, this message translates to:
  /// **'Required prolongation of 6 vowels'**
  String get tajweedMaddaNecessaryDesc;

  /// No description provided for @tajweedIdghamWoGhunnah.
  ///
  /// In en, this message translates to:
  /// **'Idgham without Ghunnah'**
  String get tajweedIdghamWoGhunnah;

  /// No description provided for @tajweedIdghamWoGhunnahDesc.
  ///
  /// In en, this message translates to:
  /// **'Merging without nasalization'**
  String get tajweedIdghamWoGhunnahDesc;

  /// No description provided for @tajweedSilent.
  ///
  /// In en, this message translates to:
  /// **'Silent'**
  String get tajweedSilent;

  /// No description provided for @tajweedSilentDesc.
  ///
  /// In en, this message translates to:
  /// **'Represents letters that are not pronounced. Generally any letter without harakat will be Silent. For instance, the silent ل in \"اَلشَّمْس\" (ash-shams) is never pronounced. Similarly, the Noon in \"كَأَن لَّمْ\" (ka\'an lamma) is pronounced like \"كَأَلَّمْ\" (ka\'allam).'**
  String get tajweedSilentDesc;

  /// No description provided for @tajweedGhunnah.
  ///
  /// In en, this message translates to:
  /// **'Ghunnah'**
  String get tajweedGhunnah;

  /// No description provided for @tajweedGhunnahDesc.
  ///
  /// In en, this message translates to:
  /// **'Ghunnah refers to the nasal sound made when pronouncing certain letters in the Quran. It occurs primarily with the letters ن and م when they have a shaddah (ّ)'**
  String get tajweedGhunnahDesc;

  /// No description provided for @tajweedQalqalah.
  ///
  /// In en, this message translates to:
  /// **'Qalqalah'**
  String get tajweedQalqalah;

  /// No description provided for @tajweedQalqalahDesc.
  ///
  /// In en, this message translates to:
  /// **'Qalqalah literally translates to \"echo\" or \"reverberation\". Qalqalah refers to the echoing or shaking sound produced when certain letters are pronounced with Sukoon, which indicates no vowel sound.'**
  String get tajweedQalqalahDesc;

  /// No description provided for @tajweedIkhfa.
  ///
  /// In en, this message translates to:
  /// **'Ikhfaa'**
  String get tajweedIkhfa;

  /// No description provided for @tajweedIkhfaDesc.
  ///
  /// In en, this message translates to:
  /// **'Hiding or concealing the sound'**
  String get tajweedIkhfaDesc;

  /// No description provided for @tajweedMaddaMunfasil.
  ///
  /// In en, this message translates to:
  /// **'Madd Al-Munfasil 2, 4, or 5 Vowels'**
  String get tajweedMaddaMunfasil;

  /// No description provided for @tajweedMaddaMunfasilDesc.
  ///
  /// In en, this message translates to:
  /// **'Occurs when a Madd letter is at the end of a word, followed by a Hamzah (ء) at the beginning of the next word.'**
  String get tajweedMaddaMunfasilDesc;

  /// No description provided for @tajweedMaddaMuttasil.
  ///
  /// In en, this message translates to:
  /// **'Madd Al-Muttasil'**
  String get tajweedMaddaMuttasil;

  /// No description provided for @tajweedMaddaMuttasilDesc.
  ///
  /// In en, this message translates to:
  /// **'Occurs when a Madd letter is followed directly by a Hamzah (ء) in the same word. The elongation is typically 4–5 counts'**
  String get tajweedMaddaMuttasilDesc;

  /// No description provided for @tajweedIdghamGhunnah.
  ///
  /// In en, this message translates to:
  /// **'Idgham with Ghunnah'**
  String get tajweedIdghamGhunnah;

  /// No description provided for @tajweedIdghamGhunnahDesc.
  ///
  /// In en, this message translates to:
  /// **'Idgham is joining a non-vowel with a vowel so that the two letters become one letter of the second type. Idgham With Ghunna is the first type of Idgham, which is called Idgham with nasalization (Ghunnah). Ghunnah is a sound that comes out of our noses.'**
  String get tajweedIdghamGhunnahDesc;

  /// No description provided for @tajweedIkhfaShafawi.
  ///
  /// In en, this message translates to:
  /// **'Ikhfa\' Shafawi - With Meem'**
  String get tajweedIkhfaShafawi;

  /// No description provided for @tajweedIkhfaShafawiDesc.
  ///
  /// In en, this message translates to:
  /// **'\"Ikhfaa Shafawi\" in Tajweed involves concealing the sound of the letter Meem sakinah (م) when followed by the letter (ب), while maintaining the nasal sound (ghunnah) for approximately two seconds.'**
  String get tajweedIkhfaShafawiDesc;

  /// No description provided for @tajweedIdghamShafawi.
  ///
  /// In en, this message translates to:
  /// **'Idgham Shafawi - With Meem'**
  String get tajweedIdghamShafawi;

  /// No description provided for @tajweedIdghamShafawiDesc.
  ///
  /// In en, this message translates to:
  /// **'If a Meem comes after Meem Sakin, then that Meem Sakin will merge with the following Meem, and you\'ll do Idghaam'**
  String get tajweedIdghamShafawiDesc;

  /// No description provided for @tajweedIqlab.
  ///
  /// In en, this message translates to:
  /// **'Iqlab'**
  String get tajweedIqlab;

  /// No description provided for @tajweedIqlabDesc.
  ///
  /// In en, this message translates to:
  /// **'Iqlab means to convert something into another. If the letter Baa comes after noon saakin or tanween, \"noon sound\" will be changed into Meem and recited with ghunnah. Simply, turning noon sound into a meem sound, and still pronouncing the letter \"Baa\"'**
  String get tajweedIqlabDesc;

  /// No description provided for @tajweedIzhar.
  ///
  /// In en, this message translates to:
  /// **'Izhar'**
  String get tajweedIzhar;

  /// No description provided for @tajweedIzharDesc.
  ///
  /// In en, this message translates to:
  /// **'Izhhaar means \"to make clear or distinct\". In the context of the recitation of the Qur\'an, it means \"pronouncing a letter without ġunnah, i.e. without a sound from the nasal cavity.\"'**
  String get tajweedIzharDesc;

  /// No description provided for @tajweedTafkheem.
  ///
  /// In en, this message translates to:
  /// **'Tafkheem'**
  String get tajweedTafkheem;

  /// No description provided for @tajweedTafkheemDesc.
  ///
  /// In en, this message translates to:
  /// **'Heavy pronunciation of certain letters'**
  String get tajweedTafkheemDesc;

  /// No description provided for @tajweedTarqeeq.
  ///
  /// In en, this message translates to:
  /// **'Tarqeeq'**
  String get tajweedTarqeeq;

  /// No description provided for @tajweedTarqeeqDesc.
  ///
  /// In en, this message translates to:
  /// **'Light pronunciation of certain letters'**
  String get tajweedTarqeeqDesc;

  /// No description provided for @tajweedMaddTamkeen.
  ///
  /// In en, this message translates to:
  /// **'Al-Madd Al-Tamkeen'**
  String get tajweedMaddTamkeen;

  /// No description provided for @tajweedMaddTamkeenDesc.
  ///
  /// In en, this message translates to:
  /// **'Al-Madd Al-Tamkeen occurs when a yaa mushaddadah ــيِّــ with a kasr is followed by a yaa saakinah. This occurs only within a word, as words cannot start with a sukoon'**
  String get tajweedMaddTamkeenDesc;

  /// No description provided for @islamicCalendar.
  ///
  /// In en, this message translates to:
  /// **'Islamic Calendar'**
  String get islamicCalendar;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @islamicEvents.
  ///
  /// In en, this message translates to:
  /// **'Islamic Events'**
  String get islamicEvents;

  /// No description provided for @upcomingEvents.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Events'**
  String get upcomingEvents;

  /// No description provided for @noUpcomingEvents.
  ///
  /// In en, this message translates to:
  /// **'No upcoming events'**
  String get noUpcomingEvents;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @hijriDate.
  ///
  /// In en, this message translates to:
  /// **'Hijri Date'**
  String get hijriDate;

  /// No description provided for @gregorianDate.
  ///
  /// In en, this message translates to:
  /// **'Gregorian Date'**
  String get gregorianDate;

  /// No description provided for @nowLabel.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get nowLabel;

  /// No description provided for @weekLabel.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get weekLabel;

  /// No description provided for @monthLabel.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get monthLabel;

  /// No description provided for @januaryFull.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get januaryFull;

  /// No description provided for @februaryFull.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get februaryFull;

  /// No description provided for @marchFull.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get marchFull;

  /// No description provided for @aprilFull.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get aprilFull;

  /// No description provided for @mayFull.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get mayFull;

  /// No description provided for @juneFull.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get juneFull;

  /// No description provided for @julyFull.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get julyFull;

  /// No description provided for @augustFull.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get augustFull;

  /// No description provided for @septemberFull.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get septemberFull;

  /// No description provided for @octoberFull.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get octoberFull;

  /// No description provided for @novemberFull.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get novemberFull;

  /// No description provided for @decemberFull.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get decemberFull;

  /// No description provided for @mondayFull.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get mondayFull;

  /// No description provided for @tuesdayFull.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get tuesdayFull;

  /// No description provided for @wednesdayFull.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get wednesdayFull;

  /// No description provided for @thursdayFull.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get thursdayFull;

  /// No description provided for @fridayFull.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get fridayFull;

  /// No description provided for @saturdayFull.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get saturdayFull;

  /// No description provided for @sundayFull.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get sundayFull;

  /// No description provided for @sunShort.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sunShort;

  /// No description provided for @monShort.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get monShort;

  /// No description provided for @tueShort.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tueShort;

  /// No description provided for @wedShort.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wedShort;

  /// No description provided for @thuShort.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thuShort;

  /// No description provided for @friShort.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get friShort;

  /// No description provided for @satShort.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get satShort;

  /// No description provided for @muharram.
  ///
  /// In en, this message translates to:
  /// **'Muharram'**
  String get muharram;

  /// No description provided for @safar.
  ///
  /// In en, this message translates to:
  /// **'Safar'**
  String get safar;

  /// No description provided for @rabiAlAwwal.
  ///
  /// In en, this message translates to:
  /// **'Rabi\' al-Awwal'**
  String get rabiAlAwwal;

  /// No description provided for @rabiAlThani.
  ///
  /// In en, this message translates to:
  /// **'Rabi\' al-Thani'**
  String get rabiAlThani;

  /// No description provided for @jumadaAlAwwal.
  ///
  /// In en, this message translates to:
  /// **'Jumada al-Awwal'**
  String get jumadaAlAwwal;

  /// No description provided for @jumadaAlThani.
  ///
  /// In en, this message translates to:
  /// **'Jumada al-Thani'**
  String get jumadaAlThani;

  /// No description provided for @rajab.
  ///
  /// In en, this message translates to:
  /// **'Rajab'**
  String get rajab;

  /// No description provided for @shaban.
  ///
  /// In en, this message translates to:
  /// **'Sha\'ban'**
  String get shaban;

  /// No description provided for @ramadan.
  ///
  /// In en, this message translates to:
  /// **'Ramadan'**
  String get ramadan;

  /// No description provided for @shawwal.
  ///
  /// In en, this message translates to:
  /// **'Shawwal'**
  String get shawwal;

  /// No description provided for @dhuAlQidah.
  ///
  /// In en, this message translates to:
  /// **'Dhu al-Qi\'dah'**
  String get dhuAlQidah;

  /// No description provided for @dhuAlHijjah.
  ///
  /// In en, this message translates to:
  /// **'Dhu al-Hijjah'**
  String get dhuAlHijjah;

  /// No description provided for @countdownHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String countdownHoursMinutes(int hours, int minutes);

  /// No description provided for @countdownMinutesSeconds.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m {seconds}s'**
  String countdownMinutesSeconds(int minutes, int seconds);

  /// No description provided for @inCountdownHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'in {hours}h {minutes}m'**
  String inCountdownHoursMinutes(int hours, int minutes);

  /// No description provided for @afterCountdownTime.
  ///
  /// In en, this message translates to:
  /// **'after {time} mins'**
  String afterCountdownTime(String time);

  /// No description provided for @inCountdownMinutes.
  ///
  /// In en, this message translates to:
  /// **'in {minutes}m'**
  String inCountdownMinutes(int minutes);

  /// No description provided for @todayWithDate.
  ///
  /// In en, this message translates to:
  /// **'Today, {day} {month}'**
  String todayWithDate(int day, String month);

  /// No description provided for @dateWithMonth.
  ///
  /// In en, this message translates to:
  /// **'{day} {month}'**
  String dateWithMonth(int day, String month);

  /// No description provided for @hijriDateFull.
  ///
  /// In en, this message translates to:
  /// **'{day} {month} {year}'**
  String hijriDateFull(int day, String month, int year);

  /// No description provided for @onboardingWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to One Ummah'**
  String get onboardingWelcome;

  /// No description provided for @onboardingWelcomeDesc.
  ///
  /// In en, this message translates to:
  /// **'Your complete Islamic companion for Quran, Hadith, Dua, and Prayer Times'**
  String get onboardingWelcomeDesc;

  /// No description provided for @onboardingNotification.
  ///
  /// In en, this message translates to:
  /// **'Stay Connected'**
  String get onboardingNotification;

  /// No description provided for @onboardingNotificationDesc.
  ///
  /// In en, this message translates to:
  /// **'Enable notifications to receive prayer time reminders and daily Islamic content'**
  String get onboardingNotificationDesc;

  /// No description provided for @onboardingLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get onboardingLanguage;

  /// No description provided for @onboardingLanguageDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred language for the app'**
  String get onboardingLanguageDesc;

  /// No description provided for @onboardingLoading.
  ///
  /// In en, this message translates to:
  /// **'Setting Up'**
  String get onboardingLoading;

  /// No description provided for @onboardingLoadingDesc.
  ///
  /// In en, this message translates to:
  /// **'We are optimizing the app for the best experience. This may take a moment.'**
  String get onboardingLoadingDesc;

  /// No description provided for @onboardingOptimizing.
  ///
  /// In en, this message translates to:
  /// **'Optimizing...'**
  String get onboardingOptimizing;

  /// No description provided for @onboardingComplete.
  ///
  /// In en, this message translates to:
  /// **'Setup Complete'**
  String get onboardingComplete;

  /// No description provided for @onboardingCompleteDesc.
  ///
  /// In en, this message translates to:
  /// **'Your app is ready to use.'**
  String get onboardingCompleteDesc;

  /// No description provided for @preparingDownload.
  ///
  /// In en, this message translates to:
  /// **'Preparing to download databases...'**
  String get preparingDownload;

  /// No description provided for @downloadsComplete.
  ///
  /// In en, this message translates to:
  /// **'Downloads complete. Initializing databases...'**
  String get downloadsComplete;

  /// No description provided for @initializingQuranDb.
  ///
  /// In en, this message translates to:
  /// **'Initializing Quran database...'**
  String get initializingQuranDb;

  /// No description provided for @initializingDuaDb.
  ///
  /// In en, this message translates to:
  /// **'Initializing Dua database...'**
  String get initializingDuaDb;

  /// No description provided for @initializingHadithDb.
  ///
  /// In en, this message translates to:
  /// **'Initializing Hadith database...'**
  String get initializingHadithDb;

  /// No description provided for @initializingAllahNames.
  ///
  /// In en, this message translates to:
  /// **'Initializing Names of Allah...'**
  String get initializingAllahNames;

  /// No description provided for @settingUpTafseer.
  ///
  /// In en, this message translates to:
  /// **'Setting up tafseer and translation...'**
  String get settingUpTafseer;

  /// No description provided for @setupComplete.
  ///
  /// In en, this message translates to:
  /// **'Setup complete!'**
  String get setupComplete;

  /// No description provided for @optionalDbFailed.
  ///
  /// In en, this message translates to:
  /// **'Some optional databases failed to download. Continuing setup...'**
  String get optionalDbFailed;

  /// No description provided for @downloadingQuran.
  ///
  /// In en, this message translates to:
  /// **'Downloading Quran...'**
  String get downloadingQuran;

  /// No description provided for @downloadingDua.
  ///
  /// In en, this message translates to:
  /// **'Downloading Dua & Ruqyah...'**
  String get downloadingDua;

  /// No description provided for @downloadingHadith.
  ///
  /// In en, this message translates to:
  /// **'Downloading Hadith...'**
  String get downloadingHadith;

  /// No description provided for @downloadingAllahNames.
  ///
  /// In en, this message translates to:
  /// **'Downloading Names of Allah...'**
  String get downloadingAllahNames;

  /// No description provided for @downloadingTafseer.
  ///
  /// In en, this message translates to:
  /// **'Downloading Tafseer...'**
  String get downloadingTafseer;

  /// No description provided for @downloadingTranslation.
  ///
  /// In en, this message translates to:
  /// **'Downloading Translation...'**
  String get downloadingTranslation;

  /// No description provided for @allowNotifications.
  ///
  /// In en, this message translates to:
  /// **'Allow Notifications'**
  String get allowNotifications;

  /// No description provided for @bookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get bookmark;

  /// No description provided for @bookmarked.
  ///
  /// In en, this message translates to:
  /// **'Bookmarked'**
  String get bookmarked;

  /// No description provided for @bookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarks;

  /// No description provided for @addBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Add Bookmarks'**
  String get addBookmarks;

  /// No description provided for @searchBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Search Bookmarks'**
  String get searchBookmarks;

  /// No description provided for @noBookmarksFound.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks found'**
  String get noBookmarksFound;

  /// No description provided for @bookmarkSaved.
  ///
  /// In en, this message translates to:
  /// **'Bookmark saved successfully'**
  String get bookmarkSaved;

  /// No description provided for @bookmarksSaved.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks saved successfully'**
  String get bookmarksSaved;

  /// No description provided for @bookmarkRemoved.
  ///
  /// In en, this message translates to:
  /// **'Bookmark removed successfully'**
  String get bookmarkRemoved;

  /// No description provided for @removeBookmark.
  ///
  /// In en, this message translates to:
  /// **'Remove Bookmark'**
  String get removeBookmark;

  /// No description provided for @removeBookmarkConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove this bookmark?'**
  String get removeBookmarkConfirmation;

  /// No description provided for @bookmarkedInFolders.
  ///
  /// In en, this message translates to:
  /// **'Bookmarked in {count} folders'**
  String bookmarkedInFolders(int count);

  /// No description provided for @collection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get collection;

  /// No description provided for @pin.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get pin;

  /// No description provided for @pins.
  ///
  /// In en, this message translates to:
  /// **'Pins'**
  String get pins;

  /// No description provided for @addPin.
  ///
  /// In en, this message translates to:
  /// **'Add Pin'**
  String get addPin;

  /// No description provided for @addPins.
  ///
  /// In en, this message translates to:
  /// **'Add Pins'**
  String get addPins;

  /// No description provided for @noPinsFound.
  ///
  /// In en, this message translates to:
  /// **'No pins found'**
  String get noPinsFound;

  /// No description provided for @noPinsAddedYet.
  ///
  /// In en, this message translates to:
  /// **'No Pins Added Yet'**
  String get noPinsAddedYet;

  /// No description provided for @addPinsToCollection.
  ///
  /// In en, this message translates to:
  /// **'Add pins to your collection'**
  String get addPinsToCollection;

  /// No description provided for @pinSaved.
  ///
  /// In en, this message translates to:
  /// **'Pin saved successfully'**
  String get pinSaved;

  /// No description provided for @pinRemoved.
  ///
  /// In en, this message translates to:
  /// **'Pin removed successfully'**
  String get pinRemoved;

  /// No description provided for @removePin.
  ///
  /// In en, this message translates to:
  /// **'Remove Pin'**
  String get removePin;

  /// No description provided for @removePinConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove this pin?'**
  String get removePinConfirmation;

  /// No description provided for @createNew.
  ///
  /// In en, this message translates to:
  /// **'Create New'**
  String get createNew;

  /// No description provided for @createNewFolder.
  ///
  /// In en, this message translates to:
  /// **'Create New Folder'**
  String get createNewFolder;

  /// No description provided for @folderName.
  ///
  /// In en, this message translates to:
  /// **'Folder Name'**
  String get folderName;

  /// No description provided for @selectColor.
  ///
  /// In en, this message translates to:
  /// **'Select Color'**
  String get selectColor;

  /// No description provided for @folderIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'This folder is empty'**
  String get folderIsEmpty;

  /// No description provided for @folderCreated.
  ///
  /// In en, this message translates to:
  /// **'Folder created successfully'**
  String get folderCreated;

  /// No description provided for @folderDeleted.
  ///
  /// In en, this message translates to:
  /// **'Folder deleted successfully'**
  String get folderDeleted;

  /// No description provided for @folderUpdated.
  ///
  /// In en, this message translates to:
  /// **'Folder updated successfully'**
  String get folderUpdated;

  /// No description provided for @searchFolderName.
  ///
  /// In en, this message translates to:
  /// **'Search Folder name'**
  String get searchFolderName;

  /// No description provided for @enterFolderName.
  ///
  /// In en, this message translates to:
  /// **'Enter folder name'**
  String get enterFolderName;

  /// No description provided for @invalidFolderName.
  ///
  /// In en, this message translates to:
  /// **'Invalid folder name'**
  String get invalidFolderName;

  /// No description provided for @duplicateFolderName.
  ///
  /// In en, this message translates to:
  /// **'Folder name already exists'**
  String get duplicateFolderName;

  /// No description provided for @createFolder.
  ///
  /// In en, this message translates to:
  /// **'Create Folder'**
  String get createFolder;

  /// No description provided for @editFolder.
  ///
  /// In en, this message translates to:
  /// **'Edit Folder'**
  String get editFolder;

  /// No description provided for @deleteFolder.
  ///
  /// In en, this message translates to:
  /// **'Delete Folder'**
  String get deleteFolder;

  /// No description provided for @deleteFolderConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this folder?'**
  String get deleteFolderConfirmation;

  /// No description provided for @favourites.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get favourites;

  /// No description provided for @noFoldersFound.
  ///
  /// In en, this message translates to:
  /// **'No folders found'**
  String get noFoldersFound;

  /// No description provided for @noFoldersYet.
  ///
  /// In en, this message translates to:
  /// **'No folders yet.\nCreate one to get started!'**
  String get noFoldersYet;

  /// No description provided for @noFoldersFoundSearch.
  ///
  /// In en, this message translates to:
  /// **'No folders found.\nTry a different search.'**
  String get noFoldersFoundSearch;

  /// No description provided for @noPinFoldersYet.
  ///
  /// In en, this message translates to:
  /// **'No pin folders yet.\nCreate one to get started!'**
  String get noPinFoldersYet;

  /// No description provided for @selectFolders.
  ///
  /// In en, this message translates to:
  /// **'Select folders for this ayah'**
  String get selectFolders;

  /// No description provided for @noNotesFound.
  ///
  /// In en, this message translates to:
  /// **'No notes found'**
  String get noNotesFound;

  /// No description provided for @createNote.
  ///
  /// In en, this message translates to:
  /// **'Create Note'**
  String get createNote;

  /// No description provided for @editNote.
  ///
  /// In en, this message translates to:
  /// **'Edit Note'**
  String get editNote;

  /// No description provided for @noteTitle.
  ///
  /// In en, this message translates to:
  /// **'Note Title'**
  String get noteTitle;

  /// No description provided for @noteContent.
  ///
  /// In en, this message translates to:
  /// **'Note Content'**
  String get noteContent;

  /// No description provided for @enterNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter note title'**
  String get enterNoteTitle;

  /// No description provided for @writeYourNote.
  ///
  /// In en, this message translates to:
  /// **'Write your note...'**
  String get writeYourNote;

  /// No description provided for @chooseColor.
  ///
  /// In en, this message translates to:
  /// **'Choose Color'**
  String get chooseColor;

  /// No description provided for @selectNoteColor.
  ///
  /// In en, this message translates to:
  /// **'Select Note Color'**
  String get selectNoteColor;

  /// No description provided for @describeNote.
  ///
  /// In en, this message translates to:
  /// **'Describe your note'**
  String get describeNote;

  /// No description provided for @writeHere.
  ///
  /// In en, this message translates to:
  /// **'Write here...'**
  String get writeHere;

  /// No description provided for @titleCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Title cannot be empty'**
  String get titleCannotBeEmpty;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get sortBy;

  /// No description provided for @sortByName.
  ///
  /// In en, this message translates to:
  /// **'Name (A-Z)'**
  String get sortByName;

  /// No description provided for @sortByCreatedDate.
  ///
  /// In en, this message translates to:
  /// **'Created Date'**
  String get sortByCreatedDate;

  /// No description provided for @sortByLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last Updated'**
  String get sortByLastUpdated;

  /// No description provided for @sortByDuaCount.
  ///
  /// In en, this message translates to:
  /// **'Total Dua'**
  String get sortByDuaCount;

  /// No description provided for @sortByScheduleTime.
  ///
  /// In en, this message translates to:
  /// **'Schedule Time'**
  String get sortByScheduleTime;

  /// No description provided for @searchByName.
  ///
  /// In en, this message translates to:
  /// **'Search by name...'**
  String get searchByName;

  /// No description provided for @shareScreenshot.
  ///
  /// In en, this message translates to:
  /// **'Share Screenshot'**
  String get shareScreenshot;

  /// No description provided for @tasbih.
  ///
  /// In en, this message translates to:
  /// **'Tasbih'**
  String get tasbih;

  /// No description provided for @tasbihCategories.
  ///
  /// In en, this message translates to:
  /// **'Tasbih Categories'**
  String get tasbihCategories;

  /// No description provided for @subhanAllah.
  ///
  /// In en, this message translates to:
  /// **'SubhanAllah'**
  String get subhanAllah;

  /// No description provided for @subhanAllahMeaning.
  ///
  /// In en, this message translates to:
  /// **'Glory be to Allah'**
  String get subhanAllahMeaning;

  /// No description provided for @alhamdulillah.
  ///
  /// In en, this message translates to:
  /// **'Alhamdulillah'**
  String get alhamdulillah;

  /// No description provided for @alhamdulillahMeaning.
  ///
  /// In en, this message translates to:
  /// **'All praise is due to Allah'**
  String get alhamdulillahMeaning;

  /// No description provided for @allahuAkbar.
  ///
  /// In en, this message translates to:
  /// **'Allahu Akbar'**
  String get allahuAkbar;

  /// No description provided for @allahuAkbarMeaning.
  ///
  /// In en, this message translates to:
  /// **'Allah is the Greatest'**
  String get allahuAkbarMeaning;

  /// No description provided for @laIlahaIllallah.
  ///
  /// In en, this message translates to:
  /// **'La Ilaha Illallah'**
  String get laIlahaIllallah;

  /// No description provided for @laIlahaIllallahMeaning.
  ///
  /// In en, this message translates to:
  /// **'There is no god but Allah'**
  String get laIlahaIllallahMeaning;

  /// No description provided for @astaghfirullah.
  ///
  /// In en, this message translates to:
  /// **'Astaghfirullah'**
  String get astaghfirullah;

  /// No description provided for @astaghfirullahMeaning.
  ///
  /// In en, this message translates to:
  /// **'I seek forgiveness from Allah'**
  String get astaghfirullahMeaning;

  /// No description provided for @subhanAllahWaBihamdihi.
  ///
  /// In en, this message translates to:
  /// **'SubhanAllahi Wa Bihamdihi'**
  String get subhanAllahWaBihamdihi;

  /// No description provided for @subhanAllahWaBihamdihiMeaning.
  ///
  /// In en, this message translates to:
  /// **'Glory be to Allah and His is the praise'**
  String get subhanAllahWaBihamdihiMeaning;

  /// No description provided for @tasbihCount.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get tasbihCount;

  /// No description provided for @tasbihReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get tasbihReset;

  /// No description provided for @tasbihTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get tasbihTarget;

  /// No description provided for @tasbihComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete!'**
  String get tasbihComplete;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get schedule;

  /// No description provided for @scheduleDuas.
  ///
  /// In en, this message translates to:
  /// **'Schedule Duas'**
  String get scheduleDuas;

  /// No description provided for @scheduleTime.
  ///
  /// In en, this message translates to:
  /// **'Schedule time'**
  String get scheduleTime;

  /// No description provided for @daysLeft.
  ///
  /// In en, this message translates to:
  /// **'days left'**
  String get daysLeft;

  /// No description provided for @noSchedulePlansFound.
  ///
  /// In en, this message translates to:
  /// **'No schedule plans found'**
  String get noSchedulePlansFound;

  /// No description provided for @noMemorizationPlansFound.
  ///
  /// In en, this message translates to:
  /// **'No memorization plans found'**
  String get noMemorizationPlansFound;

  /// No description provided for @editSchedule.
  ///
  /// In en, this message translates to:
  /// **'Edit Schedule'**
  String get editSchedule;

  /// No description provided for @enableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable Notifications'**
  String get enableNotifications;

  /// No description provided for @setTime.
  ///
  /// In en, this message translates to:
  /// **'Set Time'**
  String get setTime;

  /// No description provided for @enterPlanName.
  ///
  /// In en, this message translates to:
  /// **'Enter plan name'**
  String get enterPlanName;

  /// No description provided for @estimatedDays.
  ///
  /// In en, this message translates to:
  /// **'Estimated Days'**
  String get estimatedDays;

  /// No description provided for @enterEstimatedDays.
  ///
  /// In en, this message translates to:
  /// **'Enter days'**
  String get enterEstimatedDays;

  /// No description provided for @deletePlan.
  ///
  /// In en, this message translates to:
  /// **'Delete Plan'**
  String get deletePlan;

  /// No description provided for @createSchedulePlan.
  ///
  /// In en, this message translates to:
  /// **'Create Schedule Plan'**
  String get createSchedulePlan;

  /// No description provided for @planNameCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Plan name cannot be empty'**
  String get planNameCannotBeEmpty;

  /// No description provided for @planNameTooShort.
  ///
  /// In en, this message translates to:
  /// **'Plan name must be at least 3 characters'**
  String get planNameTooShort;

  /// No description provided for @planNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Plan name cannot exceed 50 characters'**
  String get planNameTooLong;

  /// No description provided for @enableNotification.
  ///
  /// In en, this message translates to:
  /// **'Enable Notification'**
  String get enableNotification;

  /// No description provided for @notificationTime.
  ///
  /// In en, this message translates to:
  /// **'Notification Time'**
  String get notificationTime;

  /// No description provided for @deleteScheduleConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this schedule?'**
  String get deleteScheduleConfirmation;

  /// No description provided for @addToSchedule.
  ///
  /// In en, this message translates to:
  /// **'Add to Schedule'**
  String get addToSchedule;

  /// No description provided for @searchSchedulePlans.
  ///
  /// In en, this message translates to:
  /// **'Search schedule plans'**
  String get searchSchedulePlans;

  /// No description provided for @createPlan.
  ///
  /// In en, this message translates to:
  /// **'Create Plan'**
  String get createPlan;

  /// No description provided for @createPlanToStartScheduling.
  ///
  /// In en, this message translates to:
  /// **'Create a plan to start scheduling'**
  String get createPlanToStartScheduling;

  /// No description provided for @schedulePlanCreated.
  ///
  /// In en, this message translates to:
  /// **'Schedule plan created'**
  String get schedulePlanCreated;

  /// No description provided for @schedulePlanUpdated.
  ///
  /// In en, this message translates to:
  /// **'Schedule plan updated'**
  String get schedulePlanUpdated;

  /// No description provided for @schedulePlanDeleted.
  ///
  /// In en, this message translates to:
  /// **'Schedule plan deleted'**
  String get schedulePlanDeleted;

  /// No description provided for @failedToCreateSchedulePlan.
  ///
  /// In en, this message translates to:
  /// **'Failed to create schedule plan'**
  String get failedToCreateSchedulePlan;

  /// No description provided for @failedToUpdateSchedulePlan.
  ///
  /// In en, this message translates to:
  /// **'Failed to update schedule plan'**
  String get failedToUpdateSchedulePlan;

  /// No description provided for @failedToDeleteSchedulePlan.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete schedule plan'**
  String get failedToDeleteSchedulePlan;

  /// No description provided for @planNameAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'A plan with this name already exists'**
  String get planNameAlreadyExists;

  /// No description provided for @duaAddedToSchedule.
  ///
  /// In en, this message translates to:
  /// **'Dua added to {planName}'**
  String duaAddedToSchedule(String planName);

  /// No description provided for @duaRemovedFromSchedule.
  ///
  /// In en, this message translates to:
  /// **'Dua removed from schedule'**
  String get duaRemovedFromSchedule;

  /// No description provided for @failedToAddDuaToSchedule.
  ///
  /// In en, this message translates to:
  /// **'Failed to add dua to schedule'**
  String get failedToAddDuaToSchedule;

  /// No description provided for @failedToRemoveDuaFromSchedule.
  ///
  /// In en, this message translates to:
  /// **'Failed to remove dua from schedule'**
  String get failedToRemoveDuaFromSchedule;

  /// No description provided for @scheduleUpdated.
  ///
  /// In en, this message translates to:
  /// **'Schedule updated'**
  String get scheduleUpdated;

  /// No description provided for @failedToUpdateSchedule.
  ///
  /// In en, this message translates to:
  /// **'Failed to update schedule'**
  String get failedToUpdateSchedule;

  /// No description provided for @noTimeSet.
  ///
  /// In en, this message translates to:
  /// **'No time set'**
  String get noTimeSet;

  /// No description provided for @ramadanCountdown.
  ///
  /// In en, this message translates to:
  /// **'Ramadan Countdown'**
  String get ramadanCountdown;

  /// No description provided for @ramadanMubarak.
  ///
  /// In en, this message translates to:
  /// **'Ramadan Mubarak'**
  String get ramadanMubarak;

  /// No description provided for @ramadanStartsIn.
  ///
  /// In en, this message translates to:
  /// **'Ramadan starts in'**
  String get ramadanStartsIn;

  /// No description provided for @ramadanEndsIn.
  ///
  /// In en, this message translates to:
  /// **'Ramadan ends in'**
  String get ramadanEndsIn;

  /// No description provided for @ramadanCalendar.
  ///
  /// In en, this message translates to:
  /// **'Ramadan Calendar'**
  String get ramadanCalendar;

  /// No description provided for @ofRamadan.
  ///
  /// In en, this message translates to:
  /// **'of Ramadan'**
  String get ofRamadan;

  /// No description provided for @masayel.
  ///
  /// In en, this message translates to:
  /// **'Masayel'**
  String get masayel;

  /// No description provided for @allMasayel.
  ///
  /// In en, this message translates to:
  /// **'All Masayel'**
  String get allMasayel;

  /// No description provided for @searchMasayel.
  ///
  /// In en, this message translates to:
  /// **'Search Masayel'**
  String get searchMasayel;

  /// No description provided for @jumpMasayel.
  ///
  /// In en, this message translates to:
  /// **'Jump Masayel'**
  String get jumpMasayel;

  /// No description provided for @masayelHomePage.
  ///
  /// In en, this message translates to:
  /// **'Masayel Home Page'**
  String get masayelHomePage;

  /// No description provided for @searchWriters.
  ///
  /// In en, this message translates to:
  /// **'Search Writers'**
  String get searchWriters;

  /// No description provided for @oneUmmahDemo.
  ///
  /// In en, this message translates to:
  /// **'One Ummah Demo'**
  String get oneUmmahDemo;

  /// No description provided for @prayerNotificationSettings.
  ///
  /// In en, this message translates to:
  /// **'{prayerName} notification settings'**
  String prayerNotificationSettings(String prayerName);

  /// No description provided for @notify.
  ///
  /// In en, this message translates to:
  /// **'Notify'**
  String get notify;

  /// No description provided for @repeats.
  ///
  /// In en, this message translates to:
  /// **'Repeats'**
  String get repeats;

  /// No description provided for @everyday.
  ///
  /// In en, this message translates to:
  /// **'Everyday'**
  String get everyday;

  /// No description provided for @never.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get never;

  /// No description provided for @notificationSound.
  ///
  /// In en, this message translates to:
  /// **'Notification sound'**
  String get notificationSound;

  /// No description provided for @preAdhanReminder.
  ///
  /// In en, this message translates to:
  /// **'Pre-Adhan Reminder'**
  String get preAdhanReminder;

  /// No description provided for @selectNotificationSound.
  ///
  /// In en, this message translates to:
  /// **'Select notification sound'**
  String get selectNotificationSound;

  /// No description provided for @selectPreAdhanReminder.
  ///
  /// In en, this message translates to:
  /// **'Select pre-adhan reminder'**
  String get selectPreAdhanReminder;

  /// No description provided for @sunLetter.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get sunLetter;

  /// No description provided for @monLetter.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get monLetter;

  /// No description provided for @tueLetter.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get tueLetter;

  /// No description provided for @wedLetter.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get wedLetter;

  /// No description provided for @thuLetter.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get thuLetter;

  /// No description provided for @friLetter.
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get friLetter;

  /// No description provided for @satLetter.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get satLetter;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['bn', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
