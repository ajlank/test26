import 'package:one_ummah/features/journal/domain/entities/journal_entry.dart';
import 'package:one_ummah/features/journal/domain/entities/monthly_goal.dart';

/// Repository interface for journal operations
///
/// This abstract class defines the contract for journal data operations.
/// Implementations can use different data sources (local, remote, etc.)
abstract class JournalRepository {
  /// Get all journal entries
  ///
  /// Returns a list of all journal entries, sorted by date descending
  Future<List<JournalEntry>> getEntries();

  /// Get a journal entry by date
  ///
  /// Returns the journal entry for the specified [date], or null if not found
  Future<JournalEntry?> getEntryByDate(DateTime date);

  /// Save a journal entry
  ///
  /// Creates or updates the journal [entry]
  Future<void> saveEntry(JournalEntry entry);

  /// Delete a journal entry by ID
  ///
  /// Removes the journal entry with the specified [id]
  Future<void> deleteEntry(String id);

  /// Get a monthly goal by month and year
  ///
  /// Returns the monthly goal for the specified [month] and [year],
  /// or null if not found
  Future<MonthlyGoal?> getMonthlyGoal(int month, int year);

  /// Save a monthly goal
  ///
  /// Creates or updates the monthly [goal]
  Future<void> saveMonthlyGoal(MonthlyGoal goal);

  /// Get the current streak count
  ///
  /// Returns the number of consecutive days with journal entries
  Future<int> getStreakCount();

  /// Check if user has completed journal onboarding
  ///
  /// Returns true if user has set at least one monthly goal
  Future<bool> hasCompletedOnboarding();
}
