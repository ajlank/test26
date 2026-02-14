import 'dart:convert';

import 'package:hive/hive.dart';
import 'package:one_ummah/features/journal/data/models/journal_entry_model.dart';
import 'package:one_ummah/features/journal/data/models/monthly_goal_model.dart';
import 'package:one_ummah/features/journal/domain/entities/journal_entry.dart';
import 'package:one_ummah/features/journal/domain/entities/monthly_goal.dart';

/// Abstract interface for journal local data source operations
abstract class JournalLocalDataSource {
  /// Get all journal entries
  Future<List<JournalEntry>> getEntries();

  /// Get a journal entry by date
  Future<JournalEntry?> getEntryByDate(DateTime date);

  /// Save a journal entry
  Future<void> saveEntry(JournalEntry entry);

  /// Delete a journal entry by ID
  Future<void> deleteEntry(String id);

  /// Get a monthly goal by month and year
  Future<MonthlyGoal?> getMonthlyGoal(int month, int year);

  /// Save a monthly goal
  Future<void> saveMonthlyGoal(MonthlyGoal goal);

  /// Get the current streak count (consecutive days with journal entries)
  Future<int> getStreakCount();

  /// Check if user has completed journal onboarding (has any monthly goal)
  Future<bool> hasCompletedOnboarding();
}

/// Implementation of JournalLocalDataSource using Hive for storage
class JournalLocalDataSourceImpl implements JournalLocalDataSource {
  static const String _journalEntriesBoxName = 'journal_entries';
  static const String _monthlyGoalsBoxName = 'journal_monthly_goals';
  static const String _streakDataBoxName = 'journal_streak_data';
  static const String _streakCountKey = 'streak_count';
  static const String _lastEntryDateKey = 'last_entry_date';

  Box<String>? _entriesBox;
  Box<String>? _goalsBox;
  Box<dynamic>? _streakBox;

  /// Initialize the Hive boxes for journal storage
  Future<void> initialize() async {
    _entriesBox = await Hive.openBox<String>(_journalEntriesBoxName);
    _goalsBox = await Hive.openBox<String>(_monthlyGoalsBoxName);
    _streakBox = await Hive.openBox<dynamic>(_streakDataBoxName);
  }

  /// Ensure boxes are initialized before use
  Future<void> _ensureInitialized() async {
    if (_entriesBox == null || _goalsBox == null || _streakBox == null) {
      await initialize();
    }
  }

  @override
  Future<List<JournalEntry>> getEntries() async {
    await _ensureInitialized();

    final entries = <JournalEntry>[];
    for (final key in _entriesBox!.keys) {
      final jsonString = _entriesBox!.get(key);
      if (jsonString != null) {
        try {
          final json = jsonDecode(jsonString) as Map<String, dynamic>;
          final model = JournalEntryModel.fromJson(json);
          entries.add(model.toEntity());
        } catch (_) {
          // Skip invalid entries
        }
      }
    }

    // Sort by date descending (newest first)
    entries.sort((a, b) => b.date.compareTo(a.date));
    return entries;
  }

  @override
  Future<JournalEntry?> getEntryByDate(DateTime date) async {
    await _ensureInitialized();

    final id = JournalEntry.generateId(date);
    final jsonString = _entriesBox!.get(id);

    if (jsonString == null) {
      return null;
    }

    try {
      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      final model = JournalEntryModel.fromJson(json);
      return model.toEntity();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveEntry(JournalEntry entry) async {
    await _ensureInitialized();

    final model = JournalEntryModel.fromEntity(entry);
    final jsonString = jsonEncode(model.toJson());

    await _entriesBox!.put(entry.id, jsonString);

    // Update streak data
    await _updateStreak(entry.date);
  }

  @override
  Future<void> deleteEntry(String id) async {
    await _ensureInitialized();
    await _entriesBox!.delete(id);
  }

  @override
  Future<MonthlyGoal?> getMonthlyGoal(int month, int year) async {
    await _ensureInitialized();

    final key = MonthlyGoalModel.createStorageKey(month, year);
    final jsonString = _goalsBox!.get(key);

    if (jsonString == null) {
      return null;
    }

    try {
      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      final model = MonthlyGoalModel.fromJson(json);
      return model.toEntity();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveMonthlyGoal(MonthlyGoal goal) async {
    await _ensureInitialized();

    final model = MonthlyGoalModel.fromEntity(goal);
    final jsonString = jsonEncode(model.toJson());
    final key = model.storageKey;

    await _goalsBox!.put(key, jsonString);
  }

  @override
  Future<int> getStreakCount() async {
    await _ensureInitialized();

    final streakCount = _streakBox!.get(_streakCountKey) as int?;
    return streakCount ?? 0;
  }

  /// Updates the streak count based on the entry date
  Future<void> _updateStreak(DateTime entryDate) async {
    final lastEntryDateStr = _streakBox!.get(_lastEntryDateKey) as String?;
    final currentStreak = _streakBox!.get(_streakCountKey) as int? ?? 0;

    final entryDateOnly = DateTime(
      entryDate.year,
      entryDate.month,
      entryDate.day,
    );

    if (lastEntryDateStr == null) {
      // First entry ever
      await _streakBox!.put(_streakCountKey, 1);
      await _streakBox!.put(_lastEntryDateKey, entryDateOnly.toIso8601String());
      return;
    }

    final lastEntryDate = DateTime.parse(lastEntryDateStr);
    final lastEntryDateOnly = DateTime(
      lastEntryDate.year,
      lastEntryDate.month,
      lastEntryDate.day,
    );

    final daysDifference = entryDateOnly.difference(lastEntryDateOnly).inDays;

    if (daysDifference == 0) {
      // Same day, no streak change
      return;
    } else if (daysDifference == 1) {
      // Consecutive day, increment streak
      await _streakBox!.put(_streakCountKey, currentStreak + 1);
      await _streakBox!.put(_lastEntryDateKey, entryDateOnly.toIso8601String());
    } else if (daysDifference == -1) {
      // Entry for previous day (filling in gap), recalculate streak
      await _recalculateStreak();
    } else if (daysDifference > 1) {
      // Streak broken, reset to 1
      await _streakBox!.put(_streakCountKey, 1);
      await _streakBox!.put(_lastEntryDateKey, entryDateOnly.toIso8601String());
    }
    // If daysDifference < -1, it's an older entry, don't update streak
  }

  /// Recalculates the streak by checking all entries
  Future<void> _recalculateStreak() async {
    final entries = await getEntries();
    if (entries.isEmpty) {
      await _streakBox!.put(_streakCountKey, 0);
      await _streakBox!.delete(_lastEntryDateKey);
      return;
    }

    // Sort by date descending
    entries.sort((a, b) => b.date.compareTo(a.date));

    int streak = 1;
    DateTime? previousDate;

    for (final entry in entries) {
      final entryDate = DateTime(
        entry.date.year,
        entry.date.month,
        entry.date.day,
      );

      if (previousDate == null) {
        previousDate = entryDate;
        continue;
      }

      final daysDiff = previousDate.difference(entryDate).inDays;
      if (daysDiff == 1) {
        streak++;
        previousDate = entryDate;
      } else {
        break;
      }
    }

    await _streakBox!.put(_streakCountKey, streak);
    if (entries.isNotEmpty) {
      final latestDate = DateTime(
        entries.first.date.year,
        entries.first.date.month,
        entries.first.date.day,
      );
      await _streakBox!.put(_lastEntryDateKey, latestDate.toIso8601String());
    }
  }

  /// Clears all journal data (useful for testing or user data reset)
  Future<void> clearAllData() async {
    await _ensureInitialized();
    await _entriesBox!.clear();
    await _goalsBox!.clear();
    await _streakBox!.clear();
  }

  @override
  Future<bool> hasCompletedOnboarding() async {
    await _ensureInitialized();
    return _goalsBox!.isNotEmpty;
  }
}
