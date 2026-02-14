# Aamal (Islamic Practices) Checklist Feature - Complete Implementation Plan

## Table of Contents

1. [Overview](#overview)
2. [Feature Requirements](#feature-requirements)
3. [Database Schema](#database-schema)
4. [Demo Seed Data](#demo-seed-data)
5. [Feature Architecture](#feature-architecture)
6. [Domain Layer](#domain-layer)
7. [Data Layer](#data-layer)
8. [Presentation Layer](#presentation-layer)
9. [Dependency Injection](#dependency-injection)
10. [UI Guidelines](#ui-guidelines)
11. [Implementation Checklist](#implementation-checklist)
12. [Verification Plan](#verification-plan)

---

## Overview

Create an Aamal (Islamic practices) Checklist feature similar to the reference app, allowing users to track daily Islamic practices with:

- Daily checklist with date navigation
- Progress tracking (completed/total)
- Community challenges
- Task reminders
- Customizable task list

---

## Feature Requirements

### From Screenshots Analysis:

**1. Main Checklist Screen:**

- AppBar with title "Checklist" and clock icon
- Green gradient "Challenges" card with badge count (5)
- Month/Year header with "Adjust Checklist" button
- Horizontal 7-day date picker (Wed-Tue visible)
- Today's date highlighted (circle)
- Progress counter "0/12"
- Scrollable list of checklist items with:
  - Checkbox (left)
  - Task title (multiline)
  - Info icon (i) for some tasks
  - Chart/stats icon (right)

**2. Challenges Page:**

- List of challenge cards with:
  - Image banner
  - Participants count + Duration
  - Title and description
  - "More info" + "+ Add to Checklist" buttons

**3. Reminder Bottom Sheet:**

- Time picker (21:45 shown)
- Toggle switch
- Description text
- Submit button

**4. Task Details Bottom Sheet:**

- "About Task" header
- Image
- Long description text

---

## Database Schema

### File: `lib/data/service/user_data_database/user_data_database.dart`

Add these tables and update schema version from 5 to 6:

```dart
// ============================================
// AAMAL CHECKLIST TABLES
// ============================================

/// Categories for grouping Aamal tasks
@DataClassName('AamalCategoryData')
class AamalCategories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nameEn => text().named('name_en')();
  TextColumn get nameBn => text().named('name_bn')();
  TextColumn get icon => text().nullable()(); // SVG asset name or icon identifier
  IntColumn get colorValue => integer().named('color_value')();
  IntColumn get sortOrder => integer().named('sort_order').withDefault(const Constant(0))();
  BoolColumn get isSystem => boolean().named('is_system').withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
}

/// Master task definitions
@DataClassName('AamalTaskData')
class AamalTasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get categoryId => integer().named('category_id').nullable()();
  TextColumn get nameEn => text().named('name_en')();
  TextColumn get nameBn => text().named('name_bn')();
  TextColumn get descriptionEn => text().named('description_en').nullable()();
  TextColumn get descriptionBn => text().named('description_bn').nullable()();
  TextColumn get imagePath => text().named('image_path').nullable()(); // Asset path for task image
  // recurrenceType: 0=daily, 1=weekly, 2=specific_days, 3=one_time
  IntColumn get recurrenceType => integer().named('recurrence_type').withDefault(const Constant(0))();
  BoolColumn get isSystem => boolean().named('is_system').withDefault(const Constant(false))();
  BoolColumn get isEnabled => boolean().named('is_enabled').withDefault(const Constant(true))();
  IntColumn get sortOrder => integer().named('sort_order').withDefault(const Constant(0))();
  IntColumn get reminderHour => integer().named('reminder_hour').nullable()();
  IntColumn get reminderMinute => integer().named('reminder_minute').nullable()();
  BoolColumn get reminderEnabled => boolean().named('reminder_enabled').withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
}

/// Daily completion tracking
@DataClassName('AamalCompletionData')
class AamalCompletions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get taskId => integer().named('task_id')();
  IntColumn get dateKey => integer().named('date_key')(); // Format: YYYYMMDD (e.g., 20260121)
  // status: 0=pending, 1=completed, 2=skipped
  IntColumn get status => integer().withDefault(const Constant(0))();
  DateTimeColumn get completedAt => dateTime().named('completed_at').nullable()();
  DateTimeColumn get createdAt => dateTime().named('created_at')();

  @override
  List<Set<Column>> get uniqueKeys => [
    {taskId, dateKey},
  ];
}

/// Community challenges
@DataClassName('AamalChallengeData')
class AamalChallenges extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nameEn => text().named('name_en')();
  TextColumn get nameBn => text().named('name_bn')();
  TextColumn get descriptionEn => text().named('description_en').nullable()();
  TextColumn get descriptionBn => text().named('description_bn').nullable()();
  TextColumn get imagePath => text().named('image_path').nullable()();
  IntColumn get durationDays => integer().named('duration_days').nullable()(); // NULL = unlimited
  IntColumn get participantCount => integer().named('participant_count').withDefault(const Constant(0))();
  TextColumn get taskIds => text().named('task_ids').nullable()(); // JSON array of task IDs to add
  BoolColumn get isActive => boolean().named('is_active').withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
}

/// User's joined challenges
@DataClassName('AamalUserChallengeData')
class AamalUserChallenges extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get challengeId => integer().named('challenge_id')();
  DateTimeColumn get joinedAt => dateTime().named('joined_at')();
  BoolColumn get isActive => boolean().named('is_active').withDefault(const Constant(true))();
  DateTimeColumn get completedAt => dateTime().named('completed_at').nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {challengeId},
  ];
}
```

### Update @DriftDatabase annotation:

```dart
@DriftDatabase(
  tables: [
    // ... existing tables ...
    DuaBookmarkFolders,
    DuaBookmarks,
    DuaPinFolders,
    DuaPins,
    HadithBookmarkFolders,
    HadithBookmarks,
    HadithPinFolders,
    HadithPins,
    QuranBookmarkFolders,
    QuranBookmarks,
    QuranPinFolders,
    QuranPins,
    SalahTrackers,
    SchedulePlans,
    ScheduleDuas,
    // NEW TABLES
    AamalCategories,
    AamalTasks,
    AamalCompletions,
    AamalChallenges,
    AamalUserChallenges,
  ],
)
class UserDataDatabase extends _$UserDataDatabase {
  // ...

  @override
  int get schemaVersion => 6; // INCREMENT FROM 5 to 6
```

### Migration Strategy:

```dart
@override
MigrationStrategy get migration => MigrationStrategy(
  onCreate: (Migrator m) async {
    await m.createAll();
    await createDefaultDuaBookmarkFolder();
    await createDefaultHadithBookmarkFolder();
    await createDefaultQuranBookmarkFolder();
    await seedDefaultAamalData(); // NEW
  },
  onUpgrade: (Migrator m, int from, int to) async {
    if (from < 2) {
      await m.createTable($HadithBookmarkFoldersTable(this));
      await m.createTable($HadithBookmarksTable(this));
      await m.createTable($HadithPinFoldersTable(this));
      await m.createTable($HadithPinsTable(this));
      await createDefaultHadithBookmarkFolder();
    }
    if (from < 3) {
      await m.createTable($SalahTrackersTable(this));
    }
    if (from < 4) {
      await m.createTable($QuranBookmarkFoldersTable(this));
      await m.createTable($QuranBookmarksTable(this));
      await m.createTable($QuranPinFoldersTable(this));
      await m.createTable($QuranPinsTable(this));
      await createDefaultQuranBookmarkFolder();
    }
    if (from < 5) {
      await m.createTable($SchedulePlansTable(this));
      await m.createTable($ScheduleDuasTable(this));
    }
    // NEW MIGRATION
    if (from < 6) {
      await m.createTable($AamalCategoriesTable(this));
      await m.createTable($AamalTasksTable(this));
      await m.createTable($AamalCompletionsTable(this));
      await m.createTable($AamalChallengesTable(this));
      await m.createTable($AamalUserChallengesTable(this));
      await seedDefaultAamalData();
    }
  },
);
```

---

## Demo Seed Data

### Add this method to UserDataDatabase:

```dart
Future<void> seedDefaultAamalData() async {
  try {
    final now = DateTime.now();

    // ========== CATEGORIES ==========
    await batch((batch) {
      batch.insertAll(aamalCategories, [
        AamalCategoriesCompanion.insert(
          nameEn: 'Daily Prayers',
          nameBn: 'দৈনিক সালাত',
          icon: const Value('ic_prayer'),
          colorValue: 0xFF1B7D4E, // Green
          sortOrder: const Value(1),
          isSystem: const Value(true),
          createdAt: now,
        ),
        AamalCategoriesCompanion.insert(
          nameEn: 'Dhikr & Remembrance',
          nameBn: 'যিকির ও স্মরণ',
          icon: const Value('ic_dhikr'),
          colorValue: 0xFF6B4EAE, // Purple
          sortOrder: const Value(2),
          isSystem: const Value(true),
          createdAt: now,
        ),
        AamalCategoriesCompanion.insert(
          nameEn: 'Quran',
          nameBn: 'কুরআন',
          icon: const Value('ic_quran'),
          colorValue: 0xFF2196F3, // Blue
          sortOrder: const Value(3),
          isSystem: const Value(true),
          createdAt: now,
        ),
        AamalCategoriesCompanion.insert(
          nameEn: 'Sunnah Acts',
          nameBn: 'সুন্নাহ আমল',
          icon: const Value('ic_sunnah'),
          colorValue: 0xFFFF9800, // Orange
          sortOrder: const Value(4),
          isSystem: const Value(true),
          createdAt: now,
        ),
        AamalCategoriesCompanion.insert(
          nameEn: 'Character & Charity',
          nameBn: 'চরিত্র ও দান',
          icon: const Value('ic_charity'),
          colorValue: 0xFFE91E63, // Pink
          sortOrder: const Value(5),
          isSystem: const Value(true),
          createdAt: now,
        ),
      ]);
    });

    // ========== TASKS ==========
    await batch((batch) {
      batch.insertAll(aamalTasks, [
        // Category 1: Daily Prayers
        AamalTasksCompanion.insert(
          categoryId: const Value(1),
          nameEn: 'Fajr Prayer at its earliest time',
          nameBn: 'সময়মত ফজরের সালাত',
          descriptionEn: const Value('Perform Fajr prayer as soon as the time enters. The Prophet (ﷺ) said: "The two rak\'ahs of Fajr are better than this world and all that is in it."'),
          descriptionBn: const Value('ফজরের সময় হওয়ার সাথে সাথে সালাত আদায় করুন। রাসূল (ﷺ) বলেছেন: "ফজরের দুই রাকাত দুনিয়া ও তার মধ্যে যা কিছু আছে তার চেয়ে উত্তম।"'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(1),
          createdAt: now,
        ),
        AamalTasksCompanion.insert(
          categoryId: const Value(1),
          nameEn: 'Dhuhr Prayer at its earliest time',
          nameBn: 'সময়মত যোহরের সালাত',
          descriptionEn: const Value('Perform Dhuhr prayer when the sun passes its zenith. This is one of the five obligatory prayers.'),
          descriptionBn: const Value('সূর্য মধ্যাকাশ অতিক্রম করলে যোহরের সালাত আদায় করুন। এটি পাঁচ ওয়াক্ত ফরজ সালাতের একটি।'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(2),
          createdAt: now,
        ),
        AamalTasksCompanion.insert(
          categoryId: const Value(1),
          nameEn: 'Asr Prayer at its earliest time',
          nameBn: 'সময়মত আসরের সালাত',
          descriptionEn: const Value('Perform Asr prayer in its time. The Prophet (ﷺ) warned against missing Asr prayer.'),
          descriptionBn: const Value('আসরের সালাত সময়মত আদায় করুন। রাসূল (ﷺ) আসরের সালাত ছেড়ে দেওয়ার ব্যাপারে সতর্ক করেছেন।'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(3),
          createdAt: now,
        ),
        AamalTasksCompanion.insert(
          categoryId: const Value(1),
          nameEn: 'Maghrib Prayer at its earliest time',
          nameBn: 'সময়মত মাগরিবের সালাত',
          descriptionEn: const Value('Perform Maghrib prayer immediately after sunset. It is recommended to pray it promptly.'),
          descriptionBn: const Value('সূর্যাস্তের পরপরই মাগরিবের সালাত আদায় করুন। দ্রুত আদায় করা মুস্তাহাব।'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(4),
          createdAt: now,
        ),
        AamalTasksCompanion.insert(
          categoryId: const Value(1),
          nameEn: 'Isha Prayer at its earliest time',
          nameBn: 'সময়মত ইশার সালাত',
          descriptionEn: const Value('Perform Isha prayer after the twilight disappears. Complete your daily obligatory prayers.'),
          descriptionBn: const Value('গোধূলি শেষ হওয়ার পর ইশার সালাত আদায় করুন। আপনার দৈনিক ফরজ সালাত সম্পূর্ণ করুন।'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(5),
          createdAt: now,
        ),
        AamalTasksCompanion.insert(
          categoryId: const Value(1),
          nameEn: 'Attend Congregational Prayer at Mosque',
          nameBn: 'মসজিদে জামাতে সালাত আদায়',
          descriptionEn: const Value('Prayer in congregation is 27 times better than praying alone. Try to attend at least one prayer at the mosque.'),
          descriptionBn: const Value('জামাতে সালাত একাকী সালাতের চেয়ে ২৭ গুণ বেশি সওয়াব। অন্তত একটি সালাত মসজিদে আদায়ের চেষ্টা করুন।'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(6),
          createdAt: now,
        ),

        // Category 2: Dhikr & Remembrance
        AamalTasksCompanion.insert(
          categoryId: const Value(2),
          nameEn: 'Morning Adhkar after Fajr',
          nameBn: 'ফজরের পর সকালের আযকার',
          descriptionEn: const Value('Recite the morning adhkar after Fajr prayer. This protects you throughout the day.'),
          descriptionBn: const Value('ফজরের সালাতের পর সকালের আযকার পাঠ করুন। এটি সারাদিন আপনাকে হেফাজত করবে।'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(1),
          createdAt: now,
        ),
        AamalTasksCompanion.insert(
          categoryId: const Value(2),
          nameEn: 'Evening Adhkar after Asr',
          nameBn: 'আসরের পর সন্ধ্যার আযকার',
          descriptionEn: const Value('Recite the evening adhkar after Asr prayer. This protects you throughout the night.'),
          descriptionBn: const Value('আসরের সালাতের পর সন্ধ্যার আযকার পাঠ করুন। এটি সারারাত আপনাকে হেফাজত করবে।'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(2),
          createdAt: now,
        ),

        // Category 3: Quran
        AamalTasksCompanion.insert(
          categoryId: const Value(3),
          nameEn: 'Recite 10 verses of Quran daily',
          nameBn: 'প্রতিদিন কুরআনের ১০ আয়াত পাঠ',
          descriptionEn: const Value('Read at least 10 verses of the Quran daily. Consistency is key - even a small amount daily is better than large amounts occasionally.'),
          descriptionBn: const Value('প্রতিদিন কমপক্ষে কুরআনের ১০ আয়াত পাঠ করুন। ধারাবাহিকতাই মূল - মাঝে মাঝে বেশি পড়ার চেয়ে প্রতিদিন অল্প পড়া উত্তম।'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(1),
          createdAt: now,
        ),
        AamalTasksCompanion.insert(
          categoryId: const Value(3),
          nameEn: 'Surah Al-Mulk before sleeping',
          nameBn: 'ঘুমানোর আগে সূরা আল-মুলক',
          descriptionEn: const Value('Recite Surah Al-Mulk before sleeping. The Prophet (ﷺ) said it protects from the punishment of the grave.'),
          descriptionBn: const Value('ঘুমানোর আগে সূরা আল-মুলক পাঠ করুন। রাসূল (ﷺ) বলেছেন এটি কবরের আযাব থেকে রক্ষা করে।'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(2),
          createdAt: now,
        ),

        // Category 4: Sunnah Acts
        AamalTasksCompanion.insert(
          categoryId: const Value(4),
          nameEn: 'Tahajjud Prayer (Night Prayer)',
          nameBn: 'তাহাজ্জুদ সালাত',
          descriptionEn: const Value('Pray Tahajjud in the last third of the night. This is the most virtuous voluntary prayer after the obligatory ones.'),
          descriptionBn: const Value('রাতের শেষ তৃতীয়াংশে তাহাজ্জুদ সালাত আদায় করুন। ফরজ সালাতের পর এটি সবচেয়ে মর্যাদাপূর্ণ নফল সালাত।'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(false), // Optional by default
          sortOrder: const Value(1),
          createdAt: now,
        ),

        // Category 5: Character & Charity
        AamalTasksCompanion.insert(
          categoryId: const Value(5),
          nameEn: 'Exercise to strengthen body and soul',
          nameBn: 'শরীর ও আত্মার শক্তির জন্য ব্যায়াম',
          descriptionEn: const Value('Take care of your body through physical exercise. A strong believer is better and more beloved to Allah than a weak believer.'),
          descriptionBn: const Value('শারীরিক ব্যায়ামের মাধ্যমে আপনার শরীরের যত্ন নিন। শক্তিশালী মুমিন দুর্বল মুমিনের চেয়ে আল্লাহর কাছে উত্তম ও অধিক প্রিয়।'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(1),
          createdAt: now,
        ),
      ]);
    });

    // ========== CHALLENGES ==========
    await batch((batch) {
      batch.insertAll(aamalChallenges, [
        AamalChallengesCompanion.insert(
          nameEn: 'Daily recitation of Surah Fath with the intention of victory for the Resistance Front',
          nameBn: 'প্রতিরোধ ফ্রন্টের বিজয়ের নিয়তে সূরা ফাতহ তেলাওয়াত',
          descriptionEn: const Value('The Blessed Surah Al-Fath is the twenty-ninth surah of the Holy Quran, which begins with the glad tidings of victory and opening for the believers.'),
          descriptionBn: const Value('পবিত্র সূরা আল-ফাতহ কুরআন মাজীদের ঊনত্রিশতম সূরা, যা মুমিনদের জন্য বিজয় ও উন্মুক্তির সুসংবাদ দিয়ে শুরু হয়।'),
          durationDays: const Value(null), // Unlimited
          participantCount: const Value(783),
          taskIds: const Value('[9]'), // Quran recitation task
          isActive: const Value(true),
          createdAt: now,
        ),
        AamalChallengesCompanion.insert(
          nameEn: '40 Day Ziyarat Ashura Challenge',
          nameBn: '৪০ দিনের যিয়ারাত আশুরা চ্যালেঞ্জ',
          descriptionEn: const Value('Perform the pilgrimage of Ziyarat Ashura for 40 consecutive days. This is a powerful practice with immense spiritual rewards.'),
          descriptionBn: const Value('ধারাবাহিক ৪০ দিন যিয়ারাত আশুরা পাঠ করুন। এটি অপরিসীম আধ্যাত্মিক পুরস্কার সহ একটি শক্তিশালী আমল।'),
          durationDays: const Value(40),
          participantCount: const Value(2648),
          taskIds: const Value(null),
          isActive: const Value(true),
          createdAt: now,
        ),
        AamalChallengesCompanion.insert(
          nameEn: '30 Day Fajr on Time Challenge',
          nameBn: '৩০ দিনের সময়মত ফজর চ্যালেঞ্জ',
          descriptionEn: const Value('Wake up for Fajr prayer on time for 30 consecutive days. Build a habit of starting your day with worship.'),
          descriptionBn: const Value('ধারাবাহিক ৩০ দিন সময়মত ফজরের সালাতের জন্য উঠুন। ইবাদত দিয়ে দিন শুরু করার অভ্যাস গড়ুন।'),
          durationDays: const Value(30),
          participantCount: const Value(1520),
          taskIds: const Value('[1]'), // Fajr task
          isActive: const Value(true),
          createdAt: now,
        ),
      ]);
    });
  } catch (e) {
    // Ignore errors - data might already exist
  }
}
```

---

## Feature Architecture

### Folder Structure

```
lib/features/aamal/
├── data/
│   ├── datasources/
│   │   └── aamal_local_datasource.dart
│   ├── mappers/
│   │   └── aamal_mappers.dart
│   └── repositories/
│       └── aamal_repository_impl.dart
├── domain/
│   ├── entities/
│   │   ├── aamal_task_entity.dart
│   │   ├── aamal_category_entity.dart
│   │   ├── aamal_completion_entity.dart
│   │   ├── aamal_challenge_entity.dart
│   │   └── daily_aamal_summary.dart
│   ├── enums/
│   │   ├── completion_status.dart
│   │   └── recurrence_type.dart
│   ├── repositories/
│   │   └── aamal_repository.dart
│   └── use_cases/
│       ├── get_daily_tasks_usecase.dart
│       ├── toggle_task_completion_usecase.dart
│       ├── get_weekly_stats_usecase.dart
│       ├── update_task_enabled_usecase.dart
│       ├── update_task_reminder_usecase.dart
│       ├── get_challenges_usecase.dart
│       └── join_challenge_usecase.dart
├── checklist_home/
│   └── presentation/
│       ├── pages/
│       │   └── aamal_home_page.dart
│       ├── presenter/
│       │   ├── aamal_home_presenter.dart
│       │   └── aamal_home_ui_state.dart
│       └── widgets/
│           ├── challenges_banner_card.dart
│           ├── date_picker_strip.dart
│           ├── checklist_item_tile.dart
│           └── progress_header.dart
├── challenges/
│   └── presentation/
│       ├── pages/
│       │   └── aamal_challenges_page.dart
│       ├── presenter/
│       │   ├── aamal_challenges_presenter.dart
│       │   └── aamal_challenges_ui_state.dart
│       └── widgets/
│           └── challenge_card.dart
├── adjust_checklist/
│   └── presentation/
│       ├── pages/
│       │   └── aamal_adjust_page.dart
│       ├── presenter/
│       │   ├── aamal_adjust_presenter.dart
│       │   └── aamal_adjust_ui_state.dart
│       └── widgets/
│           └── adjustable_task_item.dart
├── shared/
│   └── widgets/
│       ├── task_details_bottom_sheet.dart
│       └── reminder_bottom_sheet.dart
└── di/
    └── aamal_di.dart
```

---

## Domain Layer

### Enums

```dart
// lib/features/aamal/domain/enums/completion_status.dart
enum CompletionStatus {
  pending(0),
  completed(1),
  skipped(2);

  final int value;
  const CompletionStatus(this.value);

  static CompletionStatus fromInt(int value) {
    return CompletionStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => CompletionStatus.pending,
    );
  }
}

// lib/features/aamal/domain/enums/recurrence_type.dart
enum RecurrenceType {
  daily(0),
  weekly(1),
  specificDays(2),
  oneTime(3);

  final int value;
  const RecurrenceType(this.value);

  static RecurrenceType fromInt(int value) {
    return RecurrenceType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => RecurrenceType.daily,
    );
  }
}
```

### Entities

```dart
// lib/features/aamal/domain/entities/aamal_category_entity.dart
import 'package:equatable/equatable.dart';

class AamalCategoryEntity extends Equatable {
  final int id;
  final String nameEn;
  final String nameBn;
  final String? icon;
  final int colorValue;
  final int sortOrder;
  final bool isSystem;

  const AamalCategoryEntity({
    required this.id,
    required this.nameEn,
    required this.nameBn,
    this.icon,
    required this.colorValue,
    required this.sortOrder,
    required this.isSystem,
  });

  String getName(String languageCode) => languageCode == 'bn' ? nameBn : nameEn;

  @override
  List<Object?> get props => [id, nameEn, nameBn, icon, colorValue, sortOrder, isSystem];
}
```

```dart
// lib/features/aamal/domain/entities/aamal_task_entity.dart
import 'package:equatable/equatable.dart';
import 'package:one_ummah/features/aamal/domain/enums/recurrence_type.dart';

class AamalTaskEntity extends Equatable {
  final int id;
  final int? categoryId;
  final String nameEn;
  final String nameBn;
  final String? descriptionEn;
  final String? descriptionBn;
  final String? imagePath;
  final RecurrenceType recurrenceType;
  final bool isSystem;
  final bool isEnabled;
  final int sortOrder;
  final int? reminderHour;
  final int? reminderMinute;
  final bool reminderEnabled;

  const AamalTaskEntity({
    required this.id,
    this.categoryId,
    required this.nameEn,
    required this.nameBn,
    this.descriptionEn,
    this.descriptionBn,
    this.imagePath,
    required this.recurrenceType,
    required this.isSystem,
    required this.isEnabled,
    required this.sortOrder,
    this.reminderHour,
    this.reminderMinute,
    required this.reminderEnabled,
  });

  String getName(String languageCode) => languageCode == 'bn' ? nameBn : nameEn;
  String? getDescription(String languageCode) => languageCode == 'bn' ? descriptionBn : descriptionEn;

  bool get hasReminder => reminderHour != null && reminderMinute != null;
  bool get hasDescription => (descriptionEn?.isNotEmpty ?? false) || (descriptionBn?.isNotEmpty ?? false);

  AamalTaskEntity copyWith({
    int? id,
    int? categoryId,
    String? nameEn,
    String? nameBn,
    String? descriptionEn,
    String? descriptionBn,
    String? imagePath,
    RecurrenceType? recurrenceType,
    bool? isSystem,
    bool? isEnabled,
    int? sortOrder,
    int? reminderHour,
    int? reminderMinute,
    bool? reminderEnabled,
  }) {
    return AamalTaskEntity(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      nameEn: nameEn ?? this.nameEn,
      nameBn: nameBn ?? this.nameBn,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      descriptionBn: descriptionBn ?? this.descriptionBn,
      imagePath: imagePath ?? this.imagePath,
      recurrenceType: recurrenceType ?? this.recurrenceType,
      isSystem: isSystem ?? this.isSystem,
      isEnabled: isEnabled ?? this.isEnabled,
      sortOrder: sortOrder ?? this.sortOrder,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
    );
  }

  @override
  List<Object?> get props => [
    id, categoryId, nameEn, nameBn, descriptionEn, descriptionBn,
    imagePath, recurrenceType, isSystem, isEnabled, sortOrder,
    reminderHour, reminderMinute, reminderEnabled,
  ];
}
```

```dart
// lib/features/aamal/domain/entities/aamal_completion_entity.dart
import 'package:equatable/equatable.dart';
import 'package:one_ummah/features/aamal/domain/enums/completion_status.dart';

class AamalCompletionEntity extends Equatable {
  final int? id;
  final int taskId;
  final int dateKey; // YYYYMMDD format
  final CompletionStatus status;
  final DateTime? completedAt;

  const AamalCompletionEntity({
    this.id,
    required this.taskId,
    required this.dateKey,
    required this.status,
    this.completedAt,
  });

  bool get isCompleted => status == CompletionStatus.completed;

  AamalCompletionEntity copyWith({
    int? id,
    int? taskId,
    int? dateKey,
    CompletionStatus? status,
    DateTime? completedAt,
  }) {
    return AamalCompletionEntity(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      dateKey: dateKey ?? this.dateKey,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  List<Object?> get props => [id, taskId, dateKey, status, completedAt];
}
```

```dart
// lib/features/aamal/domain/entities/daily_aamal_summary.dart
import 'package:equatable/equatable.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_task_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_completion_entity.dart';
import 'package:one_ummah/features/aamal/domain/enums/completion_status.dart';

class TaskWithCompletion {
  final AamalTaskEntity task;
  final AamalCompletionEntity? completion;

  const TaskWithCompletion({required this.task, this.completion});

  bool get isCompleted => completion?.isCompleted ?? false;
  CompletionStatus get status => completion?.status ?? CompletionStatus.pending;
}

class DailyAamalSummary extends Equatable {
  final DateTime date;
  final int dateKey;
  final List<TaskWithCompletion> tasks;

  const DailyAamalSummary({
    required this.date,
    required this.dateKey,
    required this.tasks,
  });

  int get totalTasks => tasks.length;
  int get completedTasks => tasks.where((t) => t.isCompleted).length;
  double get progressPercentage => totalTasks > 0 ? (completedTasks / totalTasks) : 0;

  factory DailyAamalSummary.empty(DateTime date, int dateKey) {
    return DailyAamalSummary(date: date, dateKey: dateKey, tasks: const []);
  }

  @override
  List<Object?> get props => [date, dateKey, tasks];
}
```

```dart
// lib/features/aamal/domain/entities/aamal_challenge_entity.dart
import 'package:equatable/equatable.dart';

class AamalChallengeEntity extends Equatable {
  final int id;
  final String nameEn;
  final String nameBn;
  final String? descriptionEn;
  final String? descriptionBn;
  final String? imagePath;
  final int? durationDays; // null = unlimited
  final int participantCount;
  final List<int> taskIds;
  final bool isActive;
  final bool isJoined;
  final DateTime? joinedAt;

  const AamalChallengeEntity({
    required this.id,
    required this.nameEn,
    required this.nameBn,
    this.descriptionEn,
    this.descriptionBn,
    this.imagePath,
    this.durationDays,
    required this.participantCount,
    required this.taskIds,
    required this.isActive,
    this.isJoined = false,
    this.joinedAt,
  });

  String getName(String languageCode) => languageCode == 'bn' ? nameBn : nameEn;
  String? getDescription(String languageCode) => languageCode == 'bn' ? descriptionBn : descriptionEn;
  String get durationText => durationDays != null ? '$durationDays' : 'Unlimited';

  @override
  List<Object?> get props => [
    id, nameEn, nameBn, descriptionEn, descriptionBn, imagePath,
    durationDays, participantCount, taskIds, isActive, isJoined, joinedAt,
  ];
}
```

### Repository Interface

```dart
// lib/features/aamal/domain/repositories/aamal_repository.dart
import 'package:one_ummah/features/aamal/domain/entities/aamal_task_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_category_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_completion_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_challenge_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/daily_aamal_summary.dart';

abstract class AamalRepository {
  // Categories
  Future<List<AamalCategoryEntity>> getAllCategories();

  // Tasks
  Future<List<AamalTaskEntity>> getAllTasks();
  Future<List<AamalTaskEntity>> getEnabledTasks();
  Future<AamalTaskEntity?> getTaskById(int id);
  Future<void> updateTaskEnabled(int taskId, bool enabled);
  Future<void> updateTaskReminder(int taskId, int? hour, int? minute, bool enabled);
  Future<void> updateTaskSortOrder(int taskId, int sortOrder);

  // Completions
  Future<DailyAamalSummary> getDailySummary(DateTime date);
  Future<List<AamalCompletionEntity>> getCompletionsForDateRange(int startDateKey, int endDateKey);
  Future<void> toggleTaskCompletion(int taskId, int dateKey);
  Future<void> setTaskCompletion(int taskId, int dateKey, bool completed);

  // Challenges
  Future<List<AamalChallengeEntity>> getAllChallenges();
  Future<void> joinChallenge(int challengeId);
  Future<void> leaveChallenge(int challengeId);

  // Streams for reactive updates
  Stream<DailyAamalSummary> watchDailySummary(DateTime date);
}
```

### Use Cases

```dart
// lib/features/aamal/domain/use_cases/get_daily_tasks_usecase.dart
import 'package:one_ummah/features/aamal/domain/entities/daily_aamal_summary.dart';
import 'package:one_ummah/features/aamal/domain/repositories/aamal_repository.dart';

class GetDailyTasksUseCase {
  final AamalRepository _repository;

  GetDailyTasksUseCase({required AamalRepository repository}) : _repository = repository;

  Future<DailyAamalSummary> call(DateTime date) {
    return _repository.getDailySummary(date);
  }

  Stream<DailyAamalSummary> watch(DateTime date) {
    return _repository.watchDailySummary(date);
  }
}
```

```dart
// lib/features/aamal/domain/use_cases/toggle_task_completion_usecase.dart
import 'package:one_ummah/features/aamal/domain/repositories/aamal_repository.dart';

class ToggleTaskCompletionUseCase {
  final AamalRepository _repository;

  ToggleTaskCompletionUseCase({required AamalRepository repository}) : _repository = repository;

  Future<void> call({required int taskId, required int dateKey}) {
    return _repository.toggleTaskCompletion(taskId, dateKey);
  }
}
```

```dart
// lib/features/aamal/domain/use_cases/get_challenges_usecase.dart
import 'package:one_ummah/features/aamal/domain/entities/aamal_challenge_entity.dart';
import 'package:one_ummah/features/aamal/domain/repositories/aamal_repository.dart';

class GetChallengesUseCase {
  final AamalRepository _repository;

  GetChallengesUseCase({required AamalRepository repository}) : _repository = repository;

  Future<List<AamalChallengeEntity>> call() {
    return _repository.getAllChallenges();
  }
}
```

---

## Data Layer

### Mappers

```dart
// lib/features/aamal/data/mappers/aamal_mappers.dart
import 'dart:convert';
import 'package:one_ummah/data/service/user_data_database/user_data_database.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_task_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_category_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_completion_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_challenge_entity.dart';
import 'package:one_ummah/features/aamal/domain/enums/completion_status.dart';
import 'package:one_ummah/features/aamal/domain/enums/recurrence_type.dart';

class AamalMappers {
  static AamalCategoryEntity categoryFromData(AamalCategoryData data) {
    return AamalCategoryEntity(
      id: data.id,
      nameEn: data.nameEn,
      nameBn: data.nameBn,
      icon: data.icon,
      colorValue: data.colorValue,
      sortOrder: data.sortOrder,
      isSystem: data.isSystem,
    );
  }

  static AamalTaskEntity taskFromData(AamalTaskData data) {
    return AamalTaskEntity(
      id: data.id,
      categoryId: data.categoryId,
      nameEn: data.nameEn,
      nameBn: data.nameBn,
      descriptionEn: data.descriptionEn,
      descriptionBn: data.descriptionBn,
      imagePath: data.imagePath,
      recurrenceType: RecurrenceType.fromInt(data.recurrenceType),
      isSystem: data.isSystem,
      isEnabled: data.isEnabled,
      sortOrder: data.sortOrder,
      reminderHour: data.reminderHour,
      reminderMinute: data.reminderMinute,
      reminderEnabled: data.reminderEnabled,
    );
  }

  static AamalCompletionEntity completionFromData(AamalCompletionData data) {
    return AamalCompletionEntity(
      id: data.id,
      taskId: data.taskId,
      dateKey: data.dateKey,
      status: CompletionStatus.fromInt(data.status),
      completedAt: data.completedAt,
    );
  }

  static AamalChallengeEntity challengeFromData(
    AamalChallengeData data, {
    bool isJoined = false,
    DateTime? joinedAt,
  }) {
    List<int> taskIds = [];
    if (data.taskIds != null && data.taskIds!.isNotEmpty) {
      try {
        taskIds = (jsonDecode(data.taskIds!) as List).cast<int>();
      } catch (_) {}
    }

    return AamalChallengeEntity(
      id: data.id,
      nameEn: data.nameEn,
      nameBn: data.nameBn,
      descriptionEn: data.descriptionEn,
      descriptionBn: data.descriptionBn,
      imagePath: data.imagePath,
      durationDays: data.durationDays,
      participantCount: data.participantCount,
      taskIds: taskIds,
      isActive: data.isActive,
      isJoined: isJoined,
      joinedAt: joinedAt,
    );
  }
}
```

### Data Source

```dart
// lib/features/aamal/data/datasources/aamal_local_datasource.dart
import 'package:drift/drift.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database.dart';
import 'package:one_ummah/features/aamal/domain/enums/completion_status.dart';

class AamalLocalDataSource {
  final UserDataDatabase _database;

  AamalLocalDataSource({required UserDataDatabase database}) : _database = database;

  // ========== CATEGORIES ==========
  Future<List<AamalCategoryData>> getAllCategories() {
    return (_database.select(_database.aamalCategories)
      ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
      .get();
  }

  // ========== TASKS ==========
  Future<List<AamalTaskData>> getAllTasks() {
    return (_database.select(_database.aamalTasks)
      ..orderBy([
        (t) => OrderingTerm.asc(t.categoryId),
        (t) => OrderingTerm.asc(t.sortOrder),
      ]))
      .get();
  }

  Future<List<AamalTaskData>> getEnabledTasks() {
    return (_database.select(_database.aamalTasks)
      ..where((t) => t.isEnabled.equals(true))
      ..orderBy([
        (t) => OrderingTerm.asc(t.categoryId),
        (t) => OrderingTerm.asc(t.sortOrder),
      ]))
      .get();
  }

  Future<AamalTaskData?> getTaskById(int id) {
    return (_database.select(_database.aamalTasks)
      ..where((t) => t.id.equals(id)))
      .getSingleOrNull();
  }

  Future<void> updateTaskEnabled(int taskId, bool enabled) {
    return (_database.update(_database.aamalTasks)
      ..where((t) => t.id.equals(taskId)))
      .write(AamalTasksCompanion(isEnabled: Value(enabled)));
  }

  Future<void> updateTaskReminder(int taskId, int? hour, int? minute, bool enabled) {
    return (_database.update(_database.aamalTasks)
      ..where((t) => t.id.equals(taskId)))
      .write(AamalTasksCompanion(
        reminderHour: Value(hour),
        reminderMinute: Value(minute),
        reminderEnabled: Value(enabled),
      ));
  }

  // ========== COMPLETIONS ==========
  Future<List<AamalCompletionData>> getCompletionsForDate(int dateKey) {
    return (_database.select(_database.aamalCompletions)
      ..where((t) => t.dateKey.equals(dateKey)))
      .get();
  }

  Future<List<AamalCompletionData>> getCompletionsForDateRange(int startDateKey, int endDateKey) {
    return (_database.select(_database.aamalCompletions)
      ..where((t) => t.dateKey.isBetweenValues(startDateKey, endDateKey)))
      .get();
  }

  Future<AamalCompletionData?> getCompletion(int taskId, int dateKey) {
    return (_database.select(_database.aamalCompletions)
      ..where((t) => t.taskId.equals(taskId) & t.dateKey.equals(dateKey)))
      .getSingleOrNull();
  }

  Future<void> upsertCompletion(int taskId, int dateKey, CompletionStatus status) async {
    final existing = await getCompletion(taskId, dateKey);
    final now = DateTime.now();

    if (existing != null) {
      await (_database.update(_database.aamalCompletions)
        ..where((t) => t.id.equals(existing.id)))
        .write(AamalCompletionsCompanion(
          status: Value(status.value),
          completedAt: Value(status == CompletionStatus.completed ? now : null),
        ));
    } else {
      await _database.into(_database.aamalCompletions).insert(
        AamalCompletionsCompanion.insert(
          taskId: taskId,
          dateKey: dateKey,
          status: Value(status.value),
          completedAt: Value(status == CompletionStatus.completed ? now : null),
          createdAt: now,
        ),
      );
    }
  }

  Stream<List<AamalCompletionData>> watchCompletionsForDate(int dateKey) {
    return (_database.select(_database.aamalCompletions)
      ..where((t) => t.dateKey.equals(dateKey)))
      .watch();
  }

  // ========== CHALLENGES ==========
  Future<List<AamalChallengeData>> getAllChallenges() {
    return (_database.select(_database.aamalChallenges)
      ..where((t) => t.isActive.equals(true)))
      .get();
  }

  Future<List<AamalUserChallengeData>> getUserChallenges() {
    return (_database.select(_database.aamalUserChallenges)
      ..where((t) => t.isActive.equals(true)))
      .get();
  }

  Future<void> joinChallenge(int challengeId) async {
    await _database.into(_database.aamalUserChallenges).insert(
      AamalUserChallengesCompanion.insert(
        challengeId: challengeId,
        joinedAt: DateTime.now(),
      ),
      mode: InsertMode.insertOrReplace,
    );
  }

  Future<void> leaveChallenge(int challengeId) {
    return (_database.delete(_database.aamalUserChallenges)
      ..where((t) => t.challengeId.equals(challengeId)))
      .go();
  }
}
```

---

## Presentation Layer

### UI State Classes

```dart
// lib/features/aamal/checklist_home/presentation/presenter/aamal_home_ui_state.dart
import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/aamal/domain/entities/daily_aamal_summary.dart';

class AamalHomeUiState extends BaseUiState {
  final DateTime selectedDate;
  final int selectedDateKey;
  final List<DateTime> weekDates;
  final int currentWeekOffset;
  final DailyAamalSummary? dailySummary;
  final int activeChallengesCount;

  const AamalHomeUiState({
    required super.isLoading,
    super.userMessage,
    required this.selectedDate,
    required this.selectedDateKey,
    required this.weekDates,
    required this.currentWeekOffset,
    this.dailySummary,
    required this.activeChallengesCount,
  });

  factory AamalHomeUiState.initial() {
    final now = DateTime.now();
    return AamalHomeUiState(
      isLoading: true,
      selectedDate: now,
      selectedDateKey: _dateToKey(now),
      weekDates: _getWeekDates(now, 0),
      currentWeekOffset: 0,
      activeChallengesCount: 0,
    );
  }

  int get completedCount => dailySummary?.completedTasks ?? 0;
  int get totalCount => dailySummary?.totalTasks ?? 0;
  bool get canGoNextWeek => currentWeekOffset < 0;

  static int _dateToKey(DateTime date) {
    return date.year * 10000 + date.month * 100 + date.day;
  }

  static List<DateTime> _getWeekDates(DateTime referenceDate, int weekOffset) {
    final startOfWeek = referenceDate.subtract(Duration(days: referenceDate.weekday - 1));
    final offsetStart = startOfWeek.add(Duration(days: weekOffset * 7));
    return List.generate(7, (i) => offsetStart.add(Duration(days: i)));
  }

  @override
  AamalHomeUiState copyWith({
    bool? isLoading,
    String? userMessage,
    DateTime? selectedDate,
    int? selectedDateKey,
    List<DateTime>? weekDates,
    int? currentWeekOffset,
    DailyAamalSummary? dailySummary,
    int? activeChallengesCount,
  }) {
    return AamalHomeUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedDateKey: selectedDateKey ?? this.selectedDateKey,
      weekDates: weekDates ?? this.weekDates,
      currentWeekOffset: currentWeekOffset ?? this.currentWeekOffset,
      dailySummary: dailySummary ?? this.dailySummary,
      activeChallengesCount: activeChallengesCount ?? this.activeChallengesCount,
    );
  }

  @override
  List<Object?> get props => [
    isLoading, userMessage, selectedDate, selectedDateKey,
    weekDates, currentWeekOffset, dailySummary, activeChallengesCount,
  ];
}
```

### Presenter Example

```dart
// lib/features/aamal/checklist_home/presentation/presenter/aamal_home_presenter.dart
import 'package:get/get.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/aamal/checklist_home/presentation/presenter/aamal_home_ui_state.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/get_daily_tasks_usecase.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/toggle_task_completion_usecase.dart';

class AamalHomePresenter extends BasePresenter<AamalHomeUiState> {
  final GetDailyTasksUseCase _getDailyTasksUseCase;
  final ToggleTaskCompletionUseCase _toggleTaskCompletionUseCase;

  final Obs<AamalHomeUiState> _uiState = Obs(AamalHomeUiState.initial());

  @override
  Obs<AamalHomeUiState> get uiState => _uiState;

  AamalHomePresenter({
    required GetDailyTasksUseCase getDailyTasksUseCase,
    required ToggleTaskCompletionUseCase toggleTaskCompletionUseCase,
  })  : _getDailyTasksUseCase = getDailyTasksUseCase,
        _toggleTaskCompletionUseCase = toggleTaskCompletionUseCase;

  @override
  void onInit() {
    super.onInit();
    _loadDailySummary();
    _watchDailySummary();
  }

  Future<void> _loadDailySummary() async {
    final summary = await _getDailyTasksUseCase(currentUiState.selectedDate);
    _uiState.value = currentUiState.copyWith(
      isLoading: false,
      dailySummary: summary,
    );
  }

  void _watchDailySummary() {
    final subscription = _getDailyTasksUseCase.watch(currentUiState.selectedDate).listen((summary) {
      _uiState.value = currentUiState.copyWith(dailySummary: summary);
    });
    addSubscription(subscription);
  }

  void selectDate(DateTime date) {
    final dateKey = date.year * 10000 + date.month * 100 + date.day;
    _uiState.value = currentUiState.copyWith(
      selectedDate: date,
      selectedDateKey: dateKey,
      isLoading: true,
    );
    _loadDailySummary();
  }

  void goToPreviousWeek() {
    final newOffset = currentUiState.currentWeekOffset - 1;
    final newWeekDates = _getWeekDates(DateTime.now(), newOffset);
    _uiState.value = currentUiState.copyWith(
      currentWeekOffset: newOffset,
      weekDates: newWeekDates,
    );
  }

  void goToNextWeek() {
    if (!currentUiState.canGoNextWeek) return;
    final newOffset = currentUiState.currentWeekOffset + 1;
    final newWeekDates = _getWeekDates(DateTime.now(), newOffset);
    _uiState.value = currentUiState.copyWith(
      currentWeekOffset: newOffset,
      weekDates: newWeekDates,
    );
  }

  Future<void> toggleTaskCompletion(int taskId) async {
    await _toggleTaskCompletionUseCase(
      taskId: taskId,
      dateKey: currentUiState.selectedDateKey,
    );
  }

  List<DateTime> _getWeekDates(DateTime referenceDate, int weekOffset) {
    final startOfWeek = referenceDate.subtract(Duration(days: referenceDate.weekday - 1));
    final offsetStart = startOfWeek.add(Duration(days: weekOffset * 7));
    return List.generate(7, (i) => offsetStart.add(Duration(days: i)));
  }
}
```

---

## Dependency Injection

```dart
// lib/features/aamal/di/aamal_di.dart
import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database_service.dart';

import 'package:one_ummah/features/aamal/data/datasources/aamal_local_datasource.dart';
import 'package:one_ummah/features/aamal/data/repositories/aamal_repository_impl.dart';
import 'package:one_ummah/features/aamal/domain/repositories/aamal_repository.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/get_daily_tasks_usecase.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/toggle_task_completion_usecase.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/get_challenges_usecase.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/join_challenge_usecase.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/update_task_enabled_usecase.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/update_task_reminder_usecase.dart';
import 'package:one_ummah/features/aamal/checklist_home/presentation/presenter/aamal_home_presenter.dart';
import 'package:one_ummah/features/aamal/challenges/presentation/presenter/aamal_challenges_presenter.dart';
import 'package:one_ummah/features/aamal/adjust_checklist/presentation/presenter/aamal_adjust_presenter.dart';

class AamalDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'Aamal';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<AamalLocalDataSource>(
      () => AamalLocalDataSource(
        database: locate<UserDataDatabaseService>().database,
      ),
    );
  }

  @override
  void registerRepositories(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<AamalRepository>(
      () => AamalRepositoryImpl(
        localDataSource: locate<AamalLocalDataSource>(),
      ),
    );
  }

  @override
  void registerUseCases(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<GetDailyTasksUseCase>(
      () => GetDailyTasksUseCase(repository: locate<AamalRepository>()),
    );

    serviceLocator.registerLazySingleton<ToggleTaskCompletionUseCase>(
      () => ToggleTaskCompletionUseCase(repository: locate<AamalRepository>()),
    );

    serviceLocator.registerLazySingleton<GetChallengesUseCase>(
      () => GetChallengesUseCase(repository: locate<AamalRepository>()),
    );

    serviceLocator.registerLazySingleton<JoinChallengeUseCase>(
      () => JoinChallengeUseCase(repository: locate<AamalRepository>()),
    );

    serviceLocator.registerLazySingleton<UpdateTaskEnabledUseCase>(
      () => UpdateTaskEnabledUseCase(repository: locate<AamalRepository>()),
    );

    serviceLocator.registerLazySingleton<UpdateTaskReminderUseCase>(
      () => UpdateTaskReminderUseCase(repository: locate<AamalRepository>()),
    );
  }

  @override
  void registerPresenters(GetIt serviceLocator) {
    registerPresenterFactory<AamalHomePresenter>(
      serviceLocator,
      () => loadPresenter(
        AamalHomePresenter(
          getDailyTasksUseCase: locate<GetDailyTasksUseCase>(),
          toggleTaskCompletionUseCase: locate<ToggleTaskCompletionUseCase>(),
        ),
      ),
    );

    registerPresenterFactory<AamalChallengesPresenter>(
      serviceLocator,
      () => loadPresenter(
        AamalChallengesPresenter(
          getChallengesUseCase: locate<GetChallengesUseCase>(),
          joinChallengeUseCase: locate<JoinChallengeUseCase>(),
        ),
      ),
    );

    registerPresenterFactory<AamalAdjustPresenter>(
      serviceLocator,
      () => loadPresenter(
        AamalAdjustPresenter(
          updateTaskEnabledUseCase: locate<UpdateTaskEnabledUseCase>(),
          updateTaskReminderUseCase: locate<UpdateTaskReminderUseCase>(),
        ),
      ),
    );
  }

  static Future<void> setupAamal(GetIt serviceLocator) async {
    final di = AamalDi();
    await di.initialize(serviceLocator);
  }
}
```

### Register in Service Locator

**File:** `lib/core/di/service_locator.dart`

Add import:

```dart
import 'package:one_ummah/features/aamal/di/aamal_di.dart';
```

Add in `_setupFeatures()` method:

```dart
await AamalDi.setupAamal(_serviceLocator);
```

---

## UI Guidelines

### CRITICAL: Font Sizes - Use AdaptiveTextSize

```dart
import 'package:one_ummah/core/utils/adaptive_text_size.dart';

// CORRECT - Always use context extensions
Text(
  'Checklist',
  style: TextStyle(fontSize: context.headlineMediumFontSize), // 18px
),

Text(
  task.getName(languageCode),
  style: TextStyle(fontSize: context.bodyMediumFontSize), // 15px
),

Text(
  '0/12',
  style: TextStyle(fontSize: context.titleMediumFontSize), // 15px
),

Text(
  'View challenges',
  style: TextStyle(fontSize: context.labelSmallFontSize), // 13px
),

// WRONG - Never use hardcoded sizes
fontSize: 15,      // ❌
fontSize: tenPx,   // ❌
fontSize: 18.0,    // ❌
```

### Size Mapping Reference

| Hardcoded Size | Use Instead                       |
| -------------- | --------------------------------- |
| 8-11px         | `context.labelExtraSmallFontSize` |
| 13px           | `context.bodySmallFontSize`       |
| 14-15px        | `context.bodyMediumFontSize`      |
| 16-17px        | `context.titleMediumFontSize`     |
| 18px           | `context.headlineMediumFontSize`  |
| 22-28px        | `context.headlineLargeFontSize`   |

### Colors

```dart
// Primary green
context.colors.primaryColor  // #288061

// Card background
context.colors.cardBgColor

// Text colors
context.colors.textPrimaryColor
context.colors.textSecondaryColor

// Challenge banner gradient
AppColor.homeAppBarBgColor  // #06985C
```

### Spacing (from ui_const.dart)

```dart
// Gaps
gapH4, gapH8, gapH12, gapH16, gapH24, gapH32
gapW4, gapW8, gapW12, gapW16, gapW24

// Padding
padding8, padding12, padding16, padding24

// Radius
eightPx, twelvePx, sixteenPx
```

---

## Implementation Checklist

### Phase 1: Database

- [ ] Add 5 new table classes to `user_data_database.dart`
- [ ] Update `@DriftDatabase` annotation with new tables
- [ ] Update `schemaVersion` from 5 to 6
- [ ] Add migration logic in `onUpgrade`
- [ ] Add `seedDefaultAamalData()` method
- [ ] Run `dart run build_runner build --delete-conflicting-outputs`

### Phase 2: Domain Layer

- [ ] Create `lib/features/aamal/domain/enums/completion_status.dart`
- [ ] Create `lib/features/aamal/domain/enums/recurrence_type.dart`
- [ ] Create `lib/features/aamal/domain/entities/aamal_category_entity.dart`
- [ ] Create `lib/features/aamal/domain/entities/aamal_task_entity.dart`
- [ ] Create `lib/features/aamal/domain/entities/aamal_completion_entity.dart`
- [ ] Create `lib/features/aamal/domain/entities/aamal_challenge_entity.dart`
- [ ] Create `lib/features/aamal/domain/entities/daily_aamal_summary.dart`
- [ ] Create `lib/features/aamal/domain/repositories/aamal_repository.dart`
- [ ] Create all use case files (7 files)

### Phase 3: Data Layer

- [ ] Create `lib/features/aamal/data/mappers/aamal_mappers.dart`
- [ ] Create `lib/features/aamal/data/datasources/aamal_local_datasource.dart`
- [ ] Create `lib/features/aamal/data/repositories/aamal_repository_impl.dart`

### Phase 4: DI

- [ ] Create `lib/features/aamal/di/aamal_di.dart`
- [ ] Register in `lib/core/di/service_locator.dart`

### Phase 5: Presentation - Home

- [ ] Create `aamal_home_ui_state.dart`
- [ ] Create `aamal_home_presenter.dart`
- [ ] Create `aamal_home_page.dart`
- [ ] Create `challenges_banner_card.dart`
- [ ] Create `date_picker_strip.dart`
- [ ] Create `checklist_item_tile.dart`
- [ ] Create `progress_header.dart`

### Phase 6: Presentation - Challenges

- [ ] Create `aamal_challenges_ui_state.dart`
- [ ] Create `aamal_challenges_presenter.dart`
- [ ] Create `aamal_challenges_page.dart`
- [ ] Create `challenge_card.dart`

### Phase 7: Presentation - Adjust

- [ ] Create `aamal_adjust_ui_state.dart`
- [ ] Create `aamal_adjust_presenter.dart`
- [ ] Create `aamal_adjust_page.dart`
- [ ] Create `adjustable_task_item.dart`

### Phase 8: Shared Widgets

- [ ] Create `task_details_bottom_sheet.dart`
- [ ] Create `reminder_bottom_sheet.dart`

### Phase 9: Navigation

- [ ] Add entry point from Home page to AamalHomePage

---

## Verification Plan

### Build Commands

```bash
cd /Users/devsufi/Documents/GitHub/one_ummah
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

### Manual Testing Checklist

1. [ ] Launch app → Navigate to Aamal Checklist
2. [ ] Verify 12 default tasks appear grouped by category
3. [ ] Check a task → Verify checkbox updates
4. [ ] Uncheck a task → Verify checkbox clears
5. [ ] Close and reopen app → Verify completion persists
6. [ ] Select different date → Verify completions are date-specific
7. [ ] Navigate to previous week → Verify dates change
8. [ ] Navigate back to current week → Verify "today" is highlighted
9. [ ] Tap info icon → Verify TaskDetailsBottomSheet shows
10. [ ] Navigate to Challenges page → Verify 3 challenges display
11. [ ] Tap "Add to Checklist" → Verify challenge is joined
12. [ ] Navigate to Adjust Checklist → Verify all tasks listed
13. [ ] Toggle task off → Verify it disappears from main checklist
14. [ ] Toggle task on → Verify it reappears
15. [ ] Switch language to Bengali → Verify all text changes
16. [ ] Switch to dark mode → Verify styling adapts

### Edge Cases

- [ ] Empty state when all tasks disabled
- [ ] First launch seeds demo data correctly
- [ ] Database migration works from v5 to v6
- [ ] Long task names wrap correctly
- [ ] Date picker handles month boundaries

---

## Files Summary

### Files to Modify (2)

1. `lib/data/service/user_data_database/user_data_database.dart`
2. `lib/core/di/service_locator.dart`

### Files to Create (~35)

| Category                | Count   |
| ----------------------- | ------- |
| Domain Enums            | 2       |
| Domain Entities         | 5       |
| Domain Repository       | 1       |
| Domain Use Cases        | 7       |
| Data Mappers            | 1       |
| Data Datasource         | 1       |
| Data Repository Impl    | 1       |
| DI                      | 1       |
| Home Presentation       | 6       |
| Challenges Presentation | 4       |
| Adjust Presentation     | 4       |
| Shared Widgets          | 2       |
| **Total**               | **~35** |
