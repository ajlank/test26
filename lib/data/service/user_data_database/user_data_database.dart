import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

part 'user_data_database.g.dart';

@DataClassName('DuaBookmarkFolderData')
class DuaBookmarkFolders extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get colorValue => integer().named('color_value')();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();
}

@DataClassName('DuaBookmarkData')
class DuaBookmarks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get duaId => integer().named('dua_id')();
  IntColumn get folderId => integer()
      .named('folder_id')
      .references(DuaBookmarkFolders, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime().named('created_at')();

  @override
  List<Set<Column>> get uniqueKeys => [
    {duaId, folderId},
  ];
}

@DataClassName('DuaPinFolderData')
class DuaPinFolders extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get colorValue => integer().named('color_value')();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();
}

@DataClassName('DuaPinData')
class DuaPins extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get duaId => integer().named('dua_id')();
  IntColumn get folderId => integer()
      .named('folder_id')
      .references(DuaPinFolders, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime().named('created_at')();

  @override
  List<Set<Column>> get uniqueKeys => [
    {duaId, folderId},
  ];
}

@DataClassName('HadithBookmarkFolderData')
class HadithBookmarkFolders extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get colorValue => integer().named('color_value')();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();
}

@DataClassName('HadithBookmarkData')
class HadithBookmarks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get hadithId => integer().named('hadith_id')();
  TextColumn get bookName => text().named('book_name')();
  IntColumn get chapterId => integer().named('chapter_id')();
  IntColumn get folderId => integer()
      .named('folder_id')
      .references(HadithBookmarkFolders, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime().named('created_at')();

  @override
  List<Set<Column>> get uniqueKeys => [
    {hadithId, bookName, chapterId, folderId},
  ];
}

@DataClassName('HadithPinFolderData')
class HadithPinFolders extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get colorValue => integer().named('color_value')();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();
}

@DataClassName('HadithPinData')
class HadithPins extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get hadithId => integer().named('hadith_id')();
  TextColumn get bookName => text().named('book_name')();
  IntColumn get chapterId => integer().named('chapter_id')();
  IntColumn get folderId => integer()
      .named('folder_id')
      .references(HadithPinFolders, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime().named('created_at')();

  @override
  List<Set<Column>> get uniqueKeys => [
    {hadithId, bookName, chapterId, folderId},
  ];
}

@DataClassName('QuranBookmarkFolderData')
class QuranBookmarkFolders extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get colorValue => integer().named('color_value')();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();
}

@DataClassName('QuranBookmarkData')
class QuranBookmarks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get surahId => integer().named('surah_id')();
  IntColumn get ayahId => integer().named('ayah_id')();
  IntColumn get folderId => integer()
      .named('folder_id')
      .references(QuranBookmarkFolders, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime().named('created_at')();

  @override
  List<Set<Column>> get uniqueKeys => [
    {surahId, ayahId, folderId},
  ];
}

@DataClassName('QuranPinFolderData')
class QuranPinFolders extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get colorValue => integer().named('color_value')();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();
}

@DataClassName('QuranPinData')
class QuranPins extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get surahId => integer().named('surah_id')();
  IntColumn get ayahId => integer().named('ayah_id')();
  IntColumn get folderId => integer()
      .named('folder_id')
      .references(QuranPinFolders, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime().named('created_at')();

  @override
  List<Set<Column>> get uniqueKeys => [
    {surahId, ayahId, folderId},
  ];
}

@DataClassName('SalahTrackerData')
class SalahTrackers extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get dateKey => integer().named('date_key')();
  IntColumn get prayerType => integer().named('prayer_type')();
  IntColumn get status => integer().withDefault(const Constant(0))();
  DateTimeColumn get completedAt =>
      dateTime().named('completed_at').nullable()();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();

  @override
  List<Set<Column>> get uniqueKeys => [
    {dateKey, prayerType},
  ];
}

@DataClassName('SchedulePlanData')
class SchedulePlans extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get planName => text().named('plan_name')();
  TextColumn get description => text().nullable()();
  TextColumn get planTime => text().named('plan_time').nullable()();
  IntColumn get hour => integer().withDefault(const Constant(9))();
  IntColumn get minute => integer().withDefault(const Constant(0))();
  BoolColumn get notificationEnabled => boolean()
      .named('notification_enabled')
      .withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at').nullable()();
}

@DataClassName('ScheduleDuaData')
class ScheduleDuas extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get duaId => integer().named('dua_id')();
  IntColumn get planId => integer()
      .named('plan_id')
      .references(SchedulePlans, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime().named('created_at')();

  @override
  List<Set<Column>> get uniqueKeys => [
    {duaId, planId},
  ];
}

// ============================================
// AAMAL CHECKLIST TABLES
// ============================================

/// Categories for grouping Aamal tasks
@DataClassName('AamalCategoryData')
class AamalCategories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nameEn => text().named('name_en')();
  TextColumn get nameBn => text().named('name_bn')();
  TextColumn get icon => text().nullable()();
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
  TextColumn get imagePath => text().named('image_path').nullable()();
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
  IntColumn get dateKey => integer().named('date_key')();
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
  IntColumn get durationDays => integer().named('duration_days').nullable()();
  IntColumn get participantCount => integer().named('participant_count').withDefault(const Constant(0))();
  TextColumn get taskIds => text().named('task_ids').nullable()();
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

@DriftDatabase(
  tables: [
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
    AamalCategories,
    AamalTasks,
    AamalCompletions,
    AamalChallenges,
    AamalUserChallenges,
  ],
)
class UserDataDatabase extends _$UserDataDatabase {
  UserDataDatabase() : super(_openConnection());

  UserDataDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 6;

  static LazyDatabase _openConnection() {
    return LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(path.join(dbFolder.path, 'user_data.db'));
      return NativeDatabase(file);
    });
  }

  Future<void> initialize() async {
    await customStatement('PRAGMA foreign_keys = ON');
    await createDefaultDuaBookmarkFolder();
    await createDefaultHadithBookmarkFolder();
    await createDefaultQuranBookmarkFolder();
  }

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await createDefaultDuaBookmarkFolder();
      await createDefaultHadithBookmarkFolder();
      await createDefaultQuranBookmarkFolder();
      await seedDefaultAamalData();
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

  Future<void> createDefaultDuaBookmarkFolder() async {
    try {
      final now = DateTime.now().millisecondsSinceEpoch;
      await customStatement('''
        INSERT OR IGNORE INTO dua_bookmark_folders (id, name, color_value, created_at, updated_at)
        VALUES (1, 'Favourite', ${0xFF2196F3}, $now, $now)
      ''');
    } catch (e) {
      // Ignore errors - folder might already exist
    }
  }

  Future<void> createDefaultHadithBookmarkFolder() async {
    try {
      final now = DateTime.now().millisecondsSinceEpoch;
      await customStatement('''
        INSERT OR IGNORE INTO hadith_bookmark_folders (id, name, color_value, created_at, updated_at)
        VALUES (1, 'Favourite', ${0xFF2196F3}, $now, $now)
      ''');
    } catch (e) {
      // Ignore errors - folder might already exist
    }
  }

  Future<void> createDefaultQuranBookmarkFolder() async {
    try {
      final now = DateTime.now().millisecondsSinceEpoch;
      await customStatement('''
        INSERT OR IGNORE INTO quran_bookmark_folders (id, name, color_value, created_at, updated_at)
        VALUES (1, 'Favourite', ${0xFF2196F3}, $now, $now)
      ''');
    } catch (e) {
      // Ignore errors - folder might already exist
    }
  }

  Future<void> seedDefaultAamalData() async {
    final now = DateTime.now();

    await batch((batch) {
      // Insert default categories
      batch.insertAll(aamalCategories, [
        AamalCategoriesCompanion.insert(
          nameEn: 'Daily Prayers',
          nameBn: 'দৈনিক নামাজ',
          icon: const Value('prayer'),
          colorValue: 0xFF4CAF50,
          sortOrder: const Value(0),
          isSystem: const Value(true),
          createdAt: now,
        ),
        AamalCategoriesCompanion.insert(
          nameEn: 'Dhikr & Remembrance',
          nameBn: 'জিকির ও স্মরণ',
          icon: const Value('dhikr'),
          colorValue: 0xFF2196F3,
          sortOrder: const Value(1),
          isSystem: const Value(true),
          createdAt: now,
        ),
        AamalCategoriesCompanion.insert(
          nameEn: 'Quran',
          nameBn: 'কুরআন',
          icon: const Value('quran'),
          colorValue: 0xFF9C27B0,
          sortOrder: const Value(2),
          isSystem: const Value(true),
          createdAt: now,
        ),
        AamalCategoriesCompanion.insert(
          nameEn: 'Sunnah Acts',
          nameBn: 'সুন্নাহ আমল',
          icon: const Value('sunnah'),
          colorValue: 0xFFFF9800,
          sortOrder: const Value(3),
          isSystem: const Value(true),
          createdAt: now,
        ),
        AamalCategoriesCompanion.insert(
          nameEn: 'Character & Charity',
          nameBn: 'চরিত্র ও দান',
          icon: const Value('charity'),
          colorValue: 0xFFE91E63,
          sortOrder: const Value(4),
          isSystem: const Value(true),
          createdAt: now,
        ),
      ]);

      // Insert default tasks
      batch.insertAll(aamalTasks, [
        // Daily Prayers (categoryId: 1)
        AamalTasksCompanion.insert(
          categoryId: const Value(1),
          nameEn: 'Fajr Prayer',
          nameBn: 'ফজরের নামাজ',
          descriptionEn: const Value('Perform Fajr prayer on time'),
          descriptionBn: const Value('সময়মতো ফজরের নামাজ আদায় করুন'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(0),
          createdAt: now,
        ),
        AamalTasksCompanion.insert(
          categoryId: const Value(1),
          nameEn: 'Dhuhr Prayer',
          nameBn: 'যোহরের নামাজ',
          descriptionEn: const Value('Perform Dhuhr prayer on time'),
          descriptionBn: const Value('সময়মতো যোহরের নামাজ আদায় করুন'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(1),
          createdAt: now,
        ),
        AamalTasksCompanion.insert(
          categoryId: const Value(1),
          nameEn: 'Asr Prayer',
          nameBn: 'আসরের নামাজ',
          descriptionEn: const Value('Perform Asr prayer on time'),
          descriptionBn: const Value('সময়মতো আসরের নামাজ আদায় করুন'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(2),
          createdAt: now,
        ),
        AamalTasksCompanion.insert(
          categoryId: const Value(1),
          nameEn: 'Maghrib Prayer',
          nameBn: 'মাগরিবের নামাজ',
          descriptionEn: const Value('Perform Maghrib prayer on time'),
          descriptionBn: const Value('সময়মতো মাগরিবের নামাজ আদায় করুন'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(3),
          createdAt: now,
        ),
        AamalTasksCompanion.insert(
          categoryId: const Value(1),
          nameEn: 'Isha Prayer',
          nameBn: 'ইশার নামাজ',
          descriptionEn: const Value('Perform Isha prayer on time'),
          descriptionBn: const Value('সময়মতো ইশার নামাজ আদায় করুন'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(4),
          createdAt: now,
        ),
        // Dhikr & Remembrance (categoryId: 2)
        AamalTasksCompanion.insert(
          categoryId: const Value(2),
          nameEn: 'Morning Adhkar',
          nameBn: 'সকালের আজকার',
          descriptionEn: const Value('Recite morning remembrances'),
          descriptionBn: const Value('সকালের জিকিরসমূহ পাঠ করুন'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(0),
          createdAt: now,
        ),
        AamalTasksCompanion.insert(
          categoryId: const Value(2),
          nameEn: 'Evening Adhkar',
          nameBn: 'সন্ধ্যার আজকার',
          descriptionEn: const Value('Recite evening remembrances'),
          descriptionBn: const Value('সন্ধ্যার জিকিরসমূহ পাঠ করুন'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(1),
          createdAt: now,
        ),
        // Quran (categoryId: 3)
        AamalTasksCompanion.insert(
          categoryId: const Value(3),
          nameEn: 'Read Quran',
          nameBn: 'কুরআন তিলাওয়াত',
          descriptionEn: const Value('Read at least one page of Quran'),
          descriptionBn: const Value('কুরআনের অন্তত এক পৃষ্ঠা পড়ুন'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(0),
          createdAt: now,
        ),
        AamalTasksCompanion.insert(
          categoryId: const Value(3),
          nameEn: 'Memorize Quran',
          nameBn: 'কুরআন মুখস্থ',
          descriptionEn: const Value('Memorize or revise Quran verses'),
          descriptionBn: const Value('কুরআনের আয়াত মুখস্থ বা পুনরাবৃত্তি করুন'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(1),
          createdAt: now,
        ),
        // Sunnah Acts (categoryId: 4)
        AamalTasksCompanion.insert(
          categoryId: const Value(4),
          nameEn: 'Tahajjud Prayer',
          nameBn: 'তাহাজ্জুদ নামাজ',
          descriptionEn: const Value('Perform night prayer'),
          descriptionBn: const Value('রাতের নামাজ আদায় করুন'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(0),
          createdAt: now,
        ),
        AamalTasksCompanion.insert(
          categoryId: const Value(4),
          nameEn: 'Duha Prayer',
          nameBn: 'চাশতের নামাজ',
          descriptionEn: const Value('Perform Duha (forenoon) prayer'),
          descriptionBn: const Value('চাশতের নামাজ আদায় করুন'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(1),
          createdAt: now,
        ),
        // Character & Charity (categoryId: 5)
        AamalTasksCompanion.insert(
          categoryId: const Value(5),
          nameEn: 'Give Charity',
          nameBn: 'দান করুন',
          descriptionEn: const Value('Give charity or help someone in need'),
          descriptionBn: const Value('দান করুন বা কাউকে সাহায্য করুন'),
          recurrenceType: const Value(0),
          isSystem: const Value(true),
          isEnabled: const Value(true),
          sortOrder: const Value(0),
          createdAt: now,
        ),
      ]);

      // Insert default challenges
      batch.insertAll(aamalChallenges, [
        AamalChallengesCompanion.insert(
          nameEn: '30 Days of Quran',
          nameBn: '৩০ দিনের কুরআন চ্যালেঞ্জ',
          descriptionEn: const Value('Read Quran every day for 30 days'),
          descriptionBn: const Value('৩০ দিন প্রতিদিন কুরআন পড়ুন'),
          durationDays: const Value(30),
          participantCount: const Value(0),
          taskIds: const Value('8'),
          isActive: const Value(true),
          createdAt: now,
        ),
        AamalChallengesCompanion.insert(
          nameEn: 'Fajr on Time',
          nameBn: 'সময়মতো ফজর',
          descriptionEn: const Value('Pray Fajr on time for 21 days'),
          descriptionBn: const Value('২১ দিন সময়মতো ফজরের নামাজ পড়ুন'),
          durationDays: const Value(21),
          participantCount: const Value(0),
          taskIds: const Value('1'),
          isActive: const Value(true),
          createdAt: now,
        ),
        AamalChallengesCompanion.insert(
          nameEn: 'Dhikr Challenge',
          nameBn: 'জিকির চ্যালেঞ্জ',
          descriptionEn: const Value('Complete morning and evening adhkar for 7 days'),
          descriptionBn: const Value('৭ দিন সকাল ও সন্ধ্যার আজকার সম্পূর্ণ করুন'),
          durationDays: const Value(7),
          participantCount: const Value(0),
          taskIds: const Value('6,7'),
          isActive: const Value(true),
          createdAt: now,
        ),
      ]);
    });
  }
}
