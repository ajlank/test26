import 'package:one_ummah/features/journal/data/datasources/journal_local_datasource.dart';
import 'package:one_ummah/features/journal/domain/entities/journal_entry.dart';
import 'package:one_ummah/features/journal/domain/entities/monthly_goal.dart';
import 'package:one_ummah/features/journal/domain/repositories/journal_repository.dart';

/// Implementation of JournalRepository using local data source
class JournalRepositoryImpl implements JournalRepository {
  final JournalLocalDataSource _localDataSource;

  JournalRepositoryImpl({
    required JournalLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  @override
  Future<List<JournalEntry>> getEntries() {
    return _localDataSource.getEntries();
  }

  @override
  Future<JournalEntry?> getEntryByDate(DateTime date) {
    return _localDataSource.getEntryByDate(date);
  }

  @override
  Future<void> saveEntry(JournalEntry entry) {
    return _localDataSource.saveEntry(entry);
  }

  @override
  Future<void> deleteEntry(String id) {
    return _localDataSource.deleteEntry(id);
  }

  @override
  Future<MonthlyGoal?> getMonthlyGoal(int month, int year) {
    return _localDataSource.getMonthlyGoal(month, year);
  }

  @override
  Future<void> saveMonthlyGoal(MonthlyGoal goal) {
    return _localDataSource.saveMonthlyGoal(goal);
  }

  @override
  Future<int> getStreakCount() {
    return _localDataSource.getStreakCount();
  }

  @override
  Future<bool> hasCompletedOnboarding() {
    return _localDataSource.hasCompletedOnboarding();
  }
}
