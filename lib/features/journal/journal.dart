// Journal feature barrel file
// Exports all journal feature files for convenient importing

// Pages
export 'presentation/pages/journal_home_page.dart';
export 'presentation/pages/journal_welcome_page.dart';
export 'presentation/pages/journal_goal_page.dart';

// Widgets
// Note: Some widgets define their own versions of Emotion, SunnahItem, SadaqahItem
// Use 'hide' to avoid ambiguous exports with domain entities
export 'presentation/widgets/emotion_selector.dart' hide Emotion;
export 'presentation/widgets/prayer_tracker.dart';
export 'presentation/widgets/fasting_tracker.dart';
export 'presentation/widgets/sunnah_checklist.dart' hide SunnahItem;
export 'presentation/widgets/sadaqah_checklist.dart' hide SadaqahItem;
export 'presentation/widgets/journal_calendar.dart';

// Entities
export 'domain/entities/prayer.dart';
export 'domain/entities/emotion.dart';
export 'domain/entities/sunnah_item.dart';
export 'domain/entities/sadaqah_item.dart';
export 'domain/entities/journal_entry.dart';
export 'domain/entities/monthly_goal.dart';

// Models
export 'data/models/journal_entry_model.dart';
export 'data/models/monthly_goal_model.dart';

// Repository
export 'domain/repositories/journal_repository.dart';
export 'data/repositories/journal_repository_impl.dart';

// Datasource
export 'data/datasources/journal_local_datasource.dart';
