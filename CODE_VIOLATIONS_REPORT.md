# Code Architecture & Principles Violations Report

**Project:** One Ummah
**Date:** 2026-01-15
**Analysis Scope:** 960 Dart files across the codebase

---

## Table of Contents

1. [DRY (Don't Repeat Yourself) Violations](#1-dry-dont-repeat-yourself-violations)
2. [Clean Architecture Violations](#2-clean-architecture-violations)
3. [SOLID Principle Violations](#3-solid-principle-violations)
4. [Other Coding Standard Issues](#4-other-coding-standard-issues)
5. [Summary & Priority Matrix](#5-summary--priority-matrix)

---

## 1. DRY (Don't Repeat Yourself) Violations

### 1.1 Duplicated Use Cases - MAJOR VIOLATION

The hadith collection feature has **14 near-identical use case files** structured in two parallel hierarchies:

#### Bookmark Use Cases (7 files):
| File Path | Lines |
|-----------|-------|
| `lib/features/hadith/hadith_collection/domain/use_cases/bookmarks/create_bookmark_folder_use_case.dart` | 21 |
| `lib/features/hadith/hadith_collection/domain/use_cases/bookmarks/delete_bookmark_folder_use_case.dart` | 21 |
| `lib/features/hadith/hadith_collection/domain/use_cases/bookmarks/update_bookmark_folder_use_case.dart` | 21 |
| `lib/features/hadith/hadith_collection/domain/use_cases/bookmarks/get_bookmark_folders_use_case.dart` | 21 |
| `lib/features/hadith/hadith_collection/domain/use_cases/bookmarks/get_bookmarks_for_hadith_use_case.dart` | 21 |
| `lib/features/hadith/hadith_collection/domain/use_cases/bookmarks/save_bookmarks_for_hadith_use_case.dart` | 21 |
| `lib/features/hadith/hadith_collection/domain/use_cases/bookmarks/sort_bookmark_folders_use_case.dart` | 35 |

#### Pin Use Cases (7 files - Identical Structure):
| File Path | Lines |
|-----------|-------|
| `lib/features/hadith/hadith_collection/domain/use_cases/pins/create_pin_folder_use_case.dart` | 21 |
| `lib/features/hadith/hadith_collection/domain/use_cases/pins/delete_pin_folder_use_case.dart` | 21 |
| `lib/features/hadith/hadith_collection/domain/use_cases/pins/update_pin_folder_use_case.dart` | 21 |
| `lib/features/hadith/hadith_collection/domain/use_cases/pins/get_pin_folders_use_case.dart` | 21 |
| `lib/features/hadith/hadith_collection/domain/use_cases/pins/get_pins_for_hadith_use_case.dart` | 21 |
| `lib/features/hadith/hadith_collection/domain/use_cases/pins/save_pins_for_hadith_use_case.dart` | 21 |
| `lib/features/hadith/hadith_collection/domain/use_cases/pins/sort_pin_folders_use_case.dart` | 35 |

#### Example of Duplication:

**CreateBookmarkFolderUseCase** (lines 1-21):
```dart
class CreateBookmarkFolderUseCase {
  final HadithBookmarkRepository _repository;
  CreateBookmarkFolderUseCase(this._repository);
  Future<int> execute({
    required String name,
    required int colorValue,
  }) async {
    return await _repository.createBookmarkFolder(name: name, colorValue: colorValue);
  }
}
```

**CreatePinFolderUseCase** (lines 1-21) - **Identical except for class/repository names**:
```dart
class CreatePinFolderUseCase {
  final HadithPinRepository _repository;
  CreatePinFolderUseCase(this._repository);
  Future<int> execute({
    required String name,
    required int colorValue,
  }) async {
    return await _repository.createPinFolder(name: name, colorValue: colorValue);
  }
}
```

**Recommended Solution:** Create a generic `FolderUseCase<T>` base class for bookmark/pin operations.

---

### 1.2 Duplicated Folder Options Bottom Sheets

Three nearly identical folder options UI components in different features:

| File Path | Lines | Similarity |
|-----------|-------|------------|
| `lib/features/dua/dua_bookmark/presentation/widgets/dua_folder_options_bottom_sheet.dart` | 57 | 95%+ |
| `lib/features/hadith/hadith_collection/presentation/widgets/hadith_folder_options_bottom_sheet.dart` | 56 | 95%+ |
| `lib/features/quran/collection/collection_main/presentation/widgets/folder_options_bottom_sheet.dart` | 57 | 95%+ |

**All three implement identical UI logic** with Edit and Delete options using `FlexiBottomSheet.show()`.

**Only Difference:** Enum names (`FolderOptionResult` vs `DuaFolderOptionsBottomSheet` vs `HadithFolderOptionsBottomSheet`).

**Recommended Solution:** Create a single reusable `FolderOptionsBottomSheet` widget.

---

### 1.3 Duplicated Bookmark/Pin Bottom Sheets - CRITICAL VIOLATION

#### Bookmark Bottom Sheets (3 files):
| File Path | Lines |
|-----------|-------|
| `lib/features/dua/dua_details/presentation/widgets/bookmark_bottom_sheet.dart` | 269 |
| `lib/features/quran/quran_details/presentation/widgets/bookmark_bottom_sheet.dart` | 338 |
| `lib/features/hadith/hadith_details/presentation/widgets/hadith_bookmark_bottom_sheet.dart` | 316 |

#### Pin Bottom Sheets (3 files):
| File Path | Lines |
|-----------|-------|
| `lib/features/dua/dua_details/presentation/widgets/pin_bottom_sheet.dart` | 150+ |
| `lib/features/quran/quran_details/presentation/widgets/pin_bottom_sheet.dart` | 150+ |
| `lib/features/hadith/hadith_details/presentation/widgets/hadith_pin_bottom_sheet.dart` | 150+ |

**Code Duplication Details:**

| Aspect | Dua | Quran | Hadith |
|--------|-----|-------|--------|
| Search placeholder text | Line 184 | Line 234 | Line 228 |
| Folder filtering logic | ~10 lines | ~10 lines | ~10 lines |
| Checkbox list UI | ~25 lines | ~25 lines | ~25 lines |
| Save/Cancel button logic | ~20 lines | ~20 lines | ~20 lines |
| Overall structure | Identical | Identical | Identical |

**Recommended Solution:** Create a generic `CollectionBottomSheet<T>` widget.

---

### 1.4 Duplicated Create Folder Bottom Sheets - NEW FINDING

#### Create Folder Bottom Sheets (6 files):
| File Path |
|-----------|
| `lib/features/dua/dua_details/presentation/widgets/create_bookmark_folder_bottom_sheet.dart` |
| `lib/features/dua/dua_details/presentation/widgets/create_pin_folder_bottom_sheet.dart` |
| `lib/features/quran/quran_details/presentation/widgets/create_bookmark_folder_bottomsheet.dart` |
| `lib/features/quran/quran_details/presentation/widgets/create_pin_folder_bottomsheet.dart` |
| `lib/features/hadith/hadith_details/presentation/widgets/hadith_create_bookmark_folder_bottomsheet.dart` |
| `lib/features/hadith/hadith_details/presentation/widgets/hadith_create_pin_folder_bottomsheet.dart` |

**Status:** 6 files with ~90% code similarity across Dua, Quran, and Hadith features.

**Recommended Solution:** Create a single reusable `CreateFolderBottomSheet` widget with configurable callbacks.

---

### 1.5 Duplicated Shimmer/Skeleton Loading Widgets

#### Home Page Shimmers (3 files - Nearly Identical Structure):
| File Path |
|-----------|
| `lib/features/dua/dua_home/presentation/widgets/dua_home_shimmer.dart` |
| `lib/features/hadith/hadith_home/presentation/widgets/hadith_home_shimmer.dart` |
| `lib/features/quran/quran_home/presentation/widgets/quran_list_shimmer.dart` |

**Common Pattern:** All use identical `Skeletonizer` wrapper with same search bar shimmer, grid shimmer items, and tab bar shimmer structure (~85% duplication).

**Recommended Solution:** Create a `HomeShimmerTemplate` widget with configurable sections.

---

### 1.6 Duplicated Sort Bottom Sheets

#### Sorting UI Components (4 files):
| File Path |
|-----------|
| `lib/features/dua/dua_bookmark/presentation/widgets/dua_sort_bottom_sheet.dart` |
| `lib/features/dua/schedule/presentation/widgets/schedule_sort_bottom_sheet.dart` |
| `lib/features/hadith/hadith_collection/presentation/widgets/hadith_sort_bottom_sheet.dart` |
| `lib/features/quran/collection/collection_main/presentation/widgets/sort_bottom_sheet.dart` |

**Recommended Solution:** Create a generic `SortBottomSheet<T extends Enum>` widget.

---

### 1.7 Duplicated Entity Definitions

**BookmarkFolderEntity** exists in multiple features with inconsistent implementations:

| File Path | Lines | Color Type | Extra Fields |
|-----------|-------|------------|--------------|
| `lib/features/dua/dua_bookmark/domain/entities/bookmark_folder_entity.dart` | 55 | `Color` | `isEmpty`, `isFavorite` getters |
| `lib/features/hadith/hadith_details/domain/entities/bookmark_folder_entity.dart` | 128 | `int colorValue` | `isSelected`, demo data class |
| `lib/features/quran/quran_details/domain/entities/bookmark_folder_entity.dart` | 79 | `Color` | `isSelected`, factory constructor, `favouritesFolderId` constant |

**Key Inconsistencies:**
- **Color storage:** Dua/Quran use `Color` type, Hadith uses `int colorValue`
- **Class naming:** Dua and Quran use `BookmarkFolderEntity`, Hadith uses `HadithBookmarkFolderEntity`
- **Default folder handling:** Quran has explicit factory constructor, Hadith/Dua use getter methods
- **Selection state:** Hadith and Quran have `isSelected` field, Dua doesn't

**Recommended Solution:** Create a base `FolderEntity` class with shared properties in a shared domain.

---

### 1.8 Magic Strings & Numbers

#### Repeated Hardcoded Strings:
| String | Occurrences | Files | Should Be |
|--------|-------------|-------|-----------|
| `'Search Folder name'` | 6 files | bookmark/pin bottom sheets | `l10n.searchFolderName` |
| `'Bookmarks'` | Multiple | bottom sheets | `l10n.bookmarks` |
| `'Pin to Folder'` | Multiple | files | `l10n.pinToFolder` |

**Specific Locations for "Search Folder name":**
| File | Line |
|------|------|
| `lib/features/dua/dua_details/presentation/widgets/bookmark_bottom_sheet.dart` | 184 |
| `lib/features/dua/dua_details/presentation/widgets/pin_bottom_sheet.dart` | 253 |
| `lib/features/hadith/hadith_details/presentation/widgets/hadith_bookmark_bottom_sheet.dart` | 228 |
| `lib/features/hadith/hadith_details/presentation/widgets/hadith_pin_bottom_sheet.dart` | 229 |
| `lib/features/quran/quran_details/presentation/widgets/bookmark_bottom_sheet.dart` | 234 |
| `lib/features/quran/quran_details/presentation/widgets/pin_bottom_sheet.dart` | 214 |

---

### 1.9 Duplicate Color Conversion Logic

`.toARGB32()` and `.toColor()` extension methods are called repeatedly:
- **Appears:** 30+ times across 19 files
- **Issue:** Conversion between `Color` and `int colorValue` is inconsistent

**Recommended Solution:** Standardize color representation across features (Color vs int).

---

## 2. Clean Architecture Violations

### 2.1 Layer Violations - UI/Presentation Directly Accessing Data Sources

#### Violation 2.1.1: DuaHomePresenter Directly Calling Database Services

**File:** `lib/features/dua/dua_home/presentation/presenter/dua_home_presenter.dart`
**Lines:** 6, 224

```dart
import 'package:one_ummah/data/service/dua_database/dua_database_service.dart';  // Line 6
...
locate<DuaDatabaseService>().close();  // Line 224
```

**Issue:** Presenter should NOT directly interact with database services. The dependency should flow through repositories → use cases → presenters.

#### Violation 2.1.2: HadithHomePresenter Directly Accessing Database Services

**File:** `lib/features/hadith/hadith_home/presentation/presenter/hadith_home_presenter.dart`
**Lines:** 3, 9-10, 708

```dart
import 'package:dio/dio.dart';  // Line 3 - Framework coupling
import 'package:one_ummah/data/service/hadith_database/hadith_database_service.dart';  // Line 9
import 'package:one_ummah/data/service/hadith_database/hadith_download_service.dart';  // Line 10
...
locate<HadithDatabaseService>().close();  // Line 708
```

**Issue:** Presentation layer importing infrastructure-level download service and managing database lifecycle.

#### Violation 2.1.3: QuranHomePresenter Directly Using DatabaseService

**File:** `lib/features/quran/quran_home/presentation/presenter/quran_home_presenter.dart`
**Lines:** 6, 239

```dart
import 'package:one_ummah/data/service/database/quran_database_service.dart';  // Line 6
...
locate<QuranDatabaseService>().close();  // Line 239
```

**Issue:** Presentation directly imports data service and manages database lifecycle.

---

### 2.2 Dependency Rule Violations - Inner Layers Depending on Outer Layers

#### Violation 2.2.1: DuaInteractionService Importing Presentation Widgets - CRITICAL

**File:** `lib/features/dua/dua_details/domain/services/dua_interaction_service.dart`
**Lines:** 1-15, 144-164

```dart
import 'package:flutter/material.dart';  // Line 1 - Framework
import 'package:one_ummah/features/dua/daily_dua/presentation/widgets/dua_more_bottom_sheet.dart';  // Line 4 - PRESENTATION
import 'package:one_ummah/features/dua/dua_details/presentation/presenter/dua_details_presenter.dart';  // Line 6 - PRESENTATION
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/bookmark_bottom_sheet.dart';  // Line 7 - PRESENTATION
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/copy_scope_picker_bottom_sheet.dart';  // Line 8
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/pin_bottom_sheet.dart';  // Line 9
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/schedule_bottom_sheet.dart';  // Line 10
import 'package:one_ummah/features/dua/schedule/presentation/presenter/schedule_presenter.dart';  // Line 12
...
class DuaInteractionService {
  final DuaDetailsPresenter presenter;  // Line 24 - Depends on presenter
```

**Critical Issue:** Domain layer should NEVER import presentation layer. This is a fundamental violation of the Dependency Inversion Principle.

#### Violation 2.2.2: RuqyahInteractionService Importing Presentation Widgets

**File:** `lib/features/dua/ruqyah_details/domain/services/ruqyah_interaction_service.dart`
**Lines:** 4, 6, 7, 10

```dart
import 'package:one_ummah/features/dua/daily_dua/presentation/widgets/dua_more_bottom_sheet.dart';  // Line 4
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/bookmark_bottom_sheet.dart';  // Line 6
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/copy_scope_picker_bottom_sheet.dart';  // Line 7
import 'package:one_ummah/features/dua/ruqyah_details/presentation/presenter/ruqyah_details_presenter.dart';  // Line 10
```

**Issue:** Domain service depends on presentation layer presenter and widgets.

#### Violation 2.2.3: DailyHadithRepository Importing Presentation

**File:** `lib/features/hadith/daily_hadith/domain/repositories/daily_hadith_repository.dart`
**Line:** 3

```dart
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_sub_category_ui_state.dart';
```

**Issue:** Domain repository imports presentation layer UI state.

---

### 2.3 Framework Coupling - Business Logic Tightly Coupled to Frameworks

#### Violation 2.3.1: GetX Framework Coupling (8 Presenter Files)

All of these presenters import `package:get/get.dart`:
| File |
|------|
| `lib/features/dua/dua_home/presentation/presenter/dua_home_presenter.dart` |
| `lib/features/hadith/hadith_home/presentation/presenter/hadith_home_presenter.dart` |
| `lib/features/quran/quran_home/presentation/presenter/quran_home_presenter.dart` |
| `lib/features/home/presentation/presenter/home_presenter.dart` |
| `lib/features/quran/collection/collection_main/presentation/presenter/collection_presenter.dart` |
| `lib/features/hadith/hadith_collection/presentation/presenter/hadith_collection_presenter.dart` |
| `lib/features/tiktik_task/presentation/presenter/tiktik_task_home_presenter.dart` |
| `lib/features/masayel/masayel_home/presentation/presenter/masayel_home_presenter.dart` |

**Impact:** Presenters are tightly coupled to GetX framework.

#### Violation 2.3.2: Dio Framework Coupling (4 Presenter Files)

Presenters importing `package:dio/dio.dart`:
| File |
|------|
| `lib/features/hadith/hadith_home/presentation/presenter/hadith_home_presenter.dart` |
| `lib/features/settings/translation_selection/presentation/presenter/translation_selection_presenter.dart` |
| `lib/features/quran/tafsir_details/presentation/presenter/add_tafsir_sources_presenter.dart` |
| `lib/features/quran/audio/presentation/presenter/reciter_downloads_presenter.dart` |

**Impact:** Presenters are tightly coupled to Dio HTTP client implementation details.

---

### 2.4 Use Case Pattern Violations - Presenters Calling Repositories Directly

#### Violation 2.4.1: QuranHomePresenter Directly Using Repositories

**File:** `lib/features/quran/quran_home/presentation/presenter/quran_home_presenter.dart`
**Lines:** 7-11, 23-27

```dart
import 'package:one_ummah/features/quran/quran_home/data/repositories/hizb_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/juz_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/last_read_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/page_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
...
final SurahRepository _surahRepository = locate<SurahRepository>();
final JuzRepository _juzRepository = locate<JuzRepository>();
final PageRepository _pageRepository = locate<PageRepository>();
final HizbRepository _hizbRepository = locate<HizbRepository>();
final LastReadRepository _lastReadRepository = locate<LastReadRepository>();
```

**Issue:** Presenter should use use cases, not repositories directly.

#### Violation 2.4.2: DuaHomePresenter Directly Using Repositories

**File:** `lib/features/dua/dua_home/presentation/presenter/dua_home_presenter.dart`
**Lines:** 8-9

```dart
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_last_read_repository.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_repository.dart';
```

#### Violation 2.4.3: Multiple Presenters Bypassing Use Case Layer

**Additional Presenters with direct repository usage:**
- `lib/features/dua/dua_details/presentation/presenter/dua_details_presenter.dart`
- `lib/features/quran/collection/collection_main/presentation/presenter/collection_presenter.dart`
- `lib/features/quran/collection/bookmark_details/presentation/presenter/bookmark_details_presenter.dart`

---

### 2.5 Service Locator Violations

**Total `locate<T>()` calls in codebase:** 350+ occurrences

**Critical usage patterns:**
- Presenters use `locate<>()` extensively for both use cases and repositories
- Service locator is used in domain layer (inappropriate)
- Multiple layers depend on service locator, creating hidden dependencies

**Recommended Solution:** Replace with constructor injection + factory methods.

---

## 3. SOLID Principle Violations

### 3.1 Single Responsibility Principle (SRP) Violations

#### ~~Violation 3.1.1: God Class - ContentCard Widget~~ ✅ RESOLVED (2026-01-16)

**Status:** FIXED - See [REFACTORING_SUMMARY.md](REFACTORING_SUMMARY.md) for details.

**Previous Issue:** `ContentCard` was a 1,578-line "God Class" handling 6 different content types.

**Solution Applied:** Extracted each content type into dedicated widgets:
- `DuaContentCard` (382 lines)
- `HadithContentCard` (291 lines)
- `QuranContentCard` (433 lines)
- `MasayelQuestionCard` (197 lines)
- `MasayelAnswerCard` (207 lines)
- `ContentCardBase` (59 lines - shared functionality)

**Results:**
| Metric | Before | After |
|--------|--------|-------|
| ContentCard Lines | 1,578 | 665 (-58%) |
| Responsibilities per Class | 6 | 1 |
| Largest Single File | 1,578 | 433 |

**Backward Compatibility:** All existing `ContentCard.dua()`, `ContentCard.hadith()`, etc. factory constructors still work unchanged.

#### Violation 3.1.2: ContentCardWidgetConfig - Parameter Overload

**File:** `lib/shared/widgets/content_card/src/models/content_card_widget_config.dart`
**Total Parameters:** 70+ parameters

**Constructor signature** (lines 211-288): 76 parameters
**copyWith() method** (lines 290-456): Mirror of 76 parameters

**Impact:** Interface Segregation Principle (ISP) severely violated.

#### Violation 3.1.3: QuranDetailsPresenter - Too Many Responsibilities

**File:** `lib/features/quran/quran_details/presentation/presenter/quran_details_presenter.dart`
**Total Lines:** 1,047 lines
**Repository Dependencies:** 7 repositories

```dart
late final AyahRepository _ayahRepository;
late final QuranCollectionRepository _collectionRepository;
late final SurahRepository _surahRepository;
late final JuzRepository _juzRepository;
late final PageRepository _pageRepository;
late final HizbRepository _hizbRepository;
late final LastReadRepository _lastReadRepository;
```

**Responsibilities:**
1. UI State management
2. Data loading (7 different data types)
3. Caching logic (_pageCache, _preloadingPages, _loadingTranslations, _loadingWordByWord)
4. Scroll position tracking
5. Auto-scroll feature
6. Ayah synchronization
7. Translation loading
8. Word-by-word data loading
9. Collection flags application
10. Last-read tracking

**Recommended Solution:** Create separate ScrollManager, CacheManager, and RepositoryLocator classes.

#### Violation 3.1.4: CollectionSyncService - Multiple Content Types

**File:** `lib/core/services/firebase/collection_sync_service.dart`
**Total Lines:** 608 lines
**Sync Methods:** 8 sync operations

`CollectionSyncService` handles:
- Folder syncing
- Quran items syncing (101 lines)
- Hadith items syncing (66 lines)
- Dua items syncing (62 lines)
- Timestamp management
- Error handling for all above

**Recommended Solution:** Create separate sync strategies (QuranSyncStrategy, HadithSyncStrategy, etc.)

#### Violation 3.1.5: CollectionImportExportService

**File:** `lib/core/services/collection_import_export_service.dart`
**Total Lines:** 795 lines
**Code Duplication:** ~66% across three content types

Single class handling:
- Quran collection import/export
- Hadith collection import/export
- Dua collection import/export
- File I/O operations
- JSON serialization/deserialization
- Cache management for all three collections

**Recommended Solution:** Create CollectionImporter and CollectionExporter, with separate handlers per collection type.

---

### 3.2 Open/Closed Principle (OCP) Violations

#### Violation 3.2.1: ContentCard Switch Statement

**File:** `lib/shared/widgets/content_card/src/content_card_widget.dart`
**Lines:** 498-512

```dart
switch (config.contentType) {
  case ContentType.dua:
    return _buildDuaLayout(context, effectiveTheme);
  case ContentType.hadith:
    return _buildHadithLayout(context, effectiveTheme);
  case ContentType.quran:
    return _buildQuranLayout(context, effectiveTheme);
  case ContentType.masayelQuestion:
    return _buildMasayelQuestionLayout(context, effectiveTheme);
  case ContentType.masayelAnswer:
    return _buildMasayelAnswerLayout(context, effectiveTheme);
  case ContentType.generic:
    return _buildGenericLayout(context, effectiveTheme);
}
```

**Issue:** Adding new content types requires modifying ContentCard class.

**Recommended Solution:** Use Strategy pattern with ContentBuilder interface.

#### Violation 3.2.2: BackendAsAService Sync Metadata Switch

**File:** `lib/core/services/firebase/backend_as_a_service.dart`
**Lines:** 334-338

```dart
final field = switch (type) {
  ContentType.quran => 'lq',
  ContentType.hadith => 'lh',
  ContentType.dua => 'ld',
};
```

**Recommended Solution:** Use mapping configuration instead of switch statement.

---

### 3.3 Interface Segregation Principle (ISP) Violations

#### Violation 3.3.1: ContentCard Large Parameter Lists

**File:** `lib/shared/widgets/content_card/src/content_card_widget.dart`

| Factory | Parameters | Issue |
|---------|------------|-------|
| `ContentCard.dua()` | 54 parameters | Unused for non-Dua types |
| `ContentCard.hadith()` | 52 parameters | Unused for other types |
| `ContentCard.quran()` | 38 parameters | Quran-specific params |
| `ContentCard.masayelQuestion()` | 7 parameters | Minimal |
| `ContentCard.masayelAnswer()` | 11 parameters | Social share-specific |

**Recommended Solution:** Create separate interfaces for each content type (DuaCardConfig, HadithCardConfig, QuranCardConfig).

---

### 3.4 Dependency Inversion Principle (DIP) Violations

#### Violation 3.4.1: QuranDetailsPresenter Using Service Locator

**File:** `lib/features/quran/quran_details/presentation/presenter/quran_details_presenter.dart`
**Lines:** 88-96

```dart
QuranDetailsPresenter() {
  _ayahRepository = locate<AyahRepository>();
  _collectionRepository = locate<QuranCollectionRepository>();
  _surahRepository = locate<SurahRepository>();
  _juzRepository = locate<JuzRepository>();
  _pageRepository = locate<PageRepository>();
  _hizbRepository = locate<HizbRepository>();
  _lastReadRepository = locate<LastReadRepository>();
}
```

**Issues:**
1. **Service Locator Anti-Pattern:** Using `locate<T>()` instead of constructor injection
2. **Hidden Dependencies:** Impossible to see all dependencies from constructor signature
3. **Testability Issues:** Cannot mock dependencies for unit testing
4. **Runtime Errors:** Type casting errors occur at runtime, not compile-time

**Recommended Solution:** Use constructor parameters for all dependencies.

#### Violation 3.4.2: BackendAsAService Concrete Dependency

**File:** `lib/core/services/firebase/backend_as_a_service.dart`
**Lines:** 8-13

```dart
class BackendAsAService {
  final FirebaseFirestore _firestore;

  BackendAsAService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;
```

**Issue:** Directly depends on concrete FirebaseFirestore, not abstraction.

**Recommended Solution:** Inject FirestoreRepository interface instead.

---

## 4. Other Coding Standard Issues

### 4.1 Long Method / Complex Method Issues

#### 4.1.1 ContentCard Layout Methods

**File:** `lib/shared/widgets/content_card/src/content_card_widget.dart`

| Method | Lines | Size | Complexity |
|--------|-------|------|------------|
| `_buildQuranLayout()` | 840-1068 | 229 lines | 20+ children |
| `_buildDuaLayout()` | 516-703 | 188 lines | 7+ nested conditions |
| `_buildHadithLayout()` | 707-835 | 129 lines | Deep nesting |
| `_buildGenericLayout()` | 1383-1577 | 195 lines | Complex |
| `_buildMasayelAnswerLayout()` | 1192-1301 | 110 lines | Medium |
| `_buildHtmlWidget()` | 1304-1379 | 76 lines | 50+ style configs |

---

### 4.2 Hardcoded Values

#### 4.2.1 app_screen.dart - 75+ Magic Numbers

**File:** `lib/core/config/app_screen.dart`

| Lines | Values | Purpose |
|-------|--------|---------|
| 21, 27 | `375.0`, `812.0` | Default fallback dimensions |
| 44, 50 | `1024`, `600` | Breakpoint thresholds |
| 64-217 | Multiple | Percentage multipliers (0.01 to 0.90) |
| 299-673 | Many | Pixel-based sizing constants |
| 716-729 | `4.0` to `48.0` | Spacing and border radius |

#### 4.2.2 Location Service

**File:** `lib/core/services/location_service.dart`

| Line | Value | Should Be |
|------|-------|-----------|
| 9 | `23.8103` | Default latitude config |
| 10 | `90.4125` | Default longitude config |
| 130 | `0.01` | Significance threshold constant |

#### 4.2.3 Prayer Times Service

**File:** `lib/core/services/prayer_times_service.dart`

| Line | Value | Should Be |
|------|-------|-----------|
| 99 | `Duration(seconds: 2)` | Named constant |
| 116 | `Duration(seconds: 5)` | Named constant |

#### 4.2.4 Compass Service

**File:** `lib/core/services/compass_service.dart`

| Line | Value | Should Be |
|------|-------|-----------|
| 17 | `15.0` | Accuracy threshold constant |
| 54 | `Duration(seconds: 2)` | Named constant |

---

### 4.3 Late Initialization Antipattern

**Total `late final` declarations:** 410 occurrences across codebase

**File:** `lib/features/quran/quran_details/presentation/presenter/quran_details_presenter.dart`
**Lines:** 59-65

```dart
late final AyahRepository _ayahRepository;
late final QuranCollectionRepository _collectionRepository;
late final SurahRepository _surahRepository;
late final JuzRepository _juzRepository;
late final PageRepository _pageRepository;
late final HizbRepository _hizbRepository;
late final LastReadRepository _lastReadRepository;
```

**Problem:** Late initialization means constructor can't validate completeness.

**Recommended Solution:** Use constructor parameters with final assignments.

---

### 4.4 Mixin Usage & Unclear Contracts

**File:** `lib/core/base/base_presenter.dart`
**Lines:** 18-54

`CommonPresenterMixin<U>`:
- Requires implementing abstract properties but adds implementation
- Mixed concerns: state management (uiState) + messaging (addUserMessage) + loading (toggleLoading)
- Used in 11+ presenters, creating implicit contract

**Key Methods:**
- `addUserMessage(String message)` - Defers state updates via microtask
- `toggleLoading({required bool loading})` - Manages loading state

**Recommended Solution:** Create explicit `PresenterContract` interface with clear contracts.

---

## 5. Summary & Priority Matrix

### 5.1 Violations by Category

| Category | Count | Severity |
|----------|-------|----------|
| DRY Violations | 9 major areas | HIGH |
| Clean Architecture Violations | 30+ | CRITICAL |
| SRP Violations | 4 (1 fixed) | HIGH |
| OCP Violations | 2 | HIGH |
| ISP Violations | 2 | HIGH |
| DIP Violations | 5 | CRITICAL |
| Long Methods | 6+ | HIGH |
| Hardcoded Values | 75+ | MEDIUM |
| Late Init Pattern | 410+ | MEDIUM |

### 5.2 Priority Recommendations

#### CRITICAL (Fix Immediately)
1. ~~**Refactor `ContentCard` widget** (1,578 lines) into type-specific classes~~ ✅ DONE (2026-01-16)
2. **Replace all `locate<T>()`** (350+ occurrences) with constructor injection
3. **Fix DuaInteractionService** - move UI logic to presentation layer
4. **Fix RuqyahInteractionService** - same issue as DuaInteractionService
5. **Split `CollectionImportExportService`** (795 lines) and `CollectionSyncService` (608 lines)

#### HIGH (Fix Soon)
6. Create generic base classes for bookmark/pin use cases (14 duplicated files)
7. Extract HTML styles and layout builders to separate classes
8. Create reusable bottom sheet components (consolidate 6+ duplicate files)
9. Standardize entity definitions across features (3 inconsistent BookmarkFolderEntity)
10. Remove presentation imports from domain services

#### MEDIUM (Plan for Refactoring)
11. Consolidate hardcoded values into configuration classes
12. Replace `late final` repositories with constructor parameters
13. Create presentation models separate from domain entities
14. Implement lazy feature registration in ServiceLocator
15. Reduce framework coupling (GetX: 8 files, Dio: 4 files)

#### LOW (Address When Touching Code)
16. Improve variable naming consistency
17. Reduce deep nesting in layout methods
18. Extract shimmer widgets to reusable templates
19. Move hardcoded strings to localization

---

### 5.3 Estimated Impact

| Area | Files Affected | Effort |
|------|----------------|--------|
| ~~ContentCard Refactoring~~ | ~~1 + 6 new files~~ | ✅ DONE |
| Service Locator Replacement | 50+ | Large |
| Domain Layer Fixes | 5-8 | Medium |
| Bookmark/Pin Consolidation | 14 use cases + 6 bottom sheets | Medium |
| Entity Standardization | 3 entity files | Small |
| Bottom Sheet Reusability | 12+ files | Medium |
| Create Folder Sheet Consolidation | 6 files | Small |

---

### 5.4 Metrics Comparison

| Metric | Previous (2026-01-14) | 2026-01-15 | Current (2026-01-16) | Change |
|--------|----------------------|------------|---------------------|--------|
| Total Dart Files | 918 | 960 | 966 | +6 (new card widgets) |
| Late Final Declarations | 11+ | 410 | 410 | No change |
| Service Locator Usages | 50+ | 350+ | 350+ | No change |
| Duplicated Bottom Sheets | 9 | 12+ | 12+ | No change |
| God Class Lines (ContentCard) | 1,553 | 1,578 | 665 | ✅ -58% FIXED |
| ContentCardWidgetConfig Params | N/A | 70+ | 70+ | No change |
| SRP Violations Fixed | 0 | 0 | 1 | +1 ✅ |

---

*Report updated on 2026-01-16 - ContentCard SRP violation fixed*
