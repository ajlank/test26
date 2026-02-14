import 'dart:ui';

import 'package:flutter/material.dart';

const List<Color> availableColors = [
  Color(0xff66BB6A),
  Color(0xff7986CB),
  Color(0xff4FC3F7),
  Color(0xff4DB6AC),
  Color(0xff9CCC65),
  Color(0xffDCE775),
  Color(0xffFFB74D),
  Color(0xffFF8A65),
  Color(0xffBA68C8),
  Color(0xffF06292),
  Color(0xffE57373),
  Color(0xffBCAAA4),
  Color(0xff90A4AE),
];

const String packageName = 'com.ihadis.ummah';
const String appStoreAppId = '1568942398';

const String playStoreUrl =
    'https://play.google.com/store/apps/details?id=$packageName';
const String appStoreUrl =
    'https://apps.apple.com/us/app/dua-ruqyah/id$appStoreAppId';
const String websiteUrl = 'https://ihadis.com';

const String reportEmailAddress = 'report.irdfoundation@gmail.com';
const String donationUrl = 'https://irdfoundation.com/sadaqa-jaria.html';

const String reportEmailSubjectTemplate = 'Dua App - Report Issue';
const String reportEmailBodyTemplate = '''
Dear Support Team,

I would like to report an issue with the following Dua ID: {duaId}

Device Information:
{deviceInfo}

App Information:
{appInfo}

Best regards,
User
''';

const String generalReportEmailBodyTemplate = '''
Dear Support Team,

I would like to report a general issue with the Dua app.

Device Information:
{deviceInfo}

App Information:
{appInfo}

Best regards,
User
''';
const String messengerUrl = 'https://m.me/irdofficial';
const String twitterUrl = 'https://twitter.com/irdofficial';
const String facebookGroupUrl = 'https://www.facebook.com/groups/irdofficial';
const String facebookPageUrl = 'https://www.facebook.com/ihadis.official';
const String linkedinUrl = 'https://www.linkedin.com/company/ird-foundation';
const String youtubeUrl = 'https://www.youtube.com/@IRDFoundation';
const String facebookId = '436269339900162';
const Duration defaultPageTransitionDuration = Duration(milliseconds: 370);

final String mainOptionsSheetTitle = 'Options';
final String playAudioOptionTitle = 'Play Audio';
final String memorizeOptionTitle = 'Memorize';
final String bookmarkOptionTitle = 'Bookmark';
final String schedulerOptionTitle = 'Scheduler';
final String copyOptionTitle = 'Copy';
final String shareScreenshotOptionTitle = 'Share Screenshot';
final String shareOptionTitle = 'Share';
final String reportOptionTitle = 'Report';
final String goToMainPageOptionTitle = 'Go to main page';
final String removeFromBookmarkOptionTitle = 'Remove from Bookmark';
final String removeFromMemorizationOptionTitle = 'Remove from Memorization';
final String removeSchedulerOptionTitle = 'Remove Scheduler';
final String removeFromMainOptionTitle = 'Remove from Main';

final String bookmarkSheetTitle = 'Bookmark';
final String doneButton = 'Done';

final String editBookmarkFolderTitle = 'Edit Bookmark Folder';
final String changeFolderName = 'Change Folder Name';
final String exampleFolderName = 'Example Folder Name';
final String changeColorForFolder = 'Change color for folder';

final String memorizationPlanTitle = 'Memorization Plan';
final String createNewOrSelectPrevious = 'Create New or Select Previous Plan';
final String examplePlanName = 'Example Plan Name';
final String enterEstimateDay = 'Estimate Day';
final String notification = 'Notification';
final String notificationTime = 'Notification Time';
final String createButton = 'Create';

final String editMemorizationPlanTitle = 'Edit Memorization Plan';
final String changePlanName = 'Change Plan Name';
final String planName1 = 'Plan Name 1';
final String changeEstimateDay = 'Change Estimate Day';
final String changeNotificationTime = 'Change Notification Time';
final String saveButton = 'Save';

final String schedulerPlanTitle = 'Scheduler Plan';
final String createNewOrSelectPreviousScheduler =
    'Create New or Select Previous Scheduler';
