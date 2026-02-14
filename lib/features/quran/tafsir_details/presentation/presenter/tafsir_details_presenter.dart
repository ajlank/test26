import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/tafsir_database_service.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/create_note_bottom_sheet.dart';
import 'tafsir_details_ui_state.dart';

/// Presenter for Tafsir Details screen
/// Manages the state and business logic for displaying Tafsir of an Ayah
/// Features: Copy, Share, Notes, Tab management, Prefetching
class TafsirDetailsPresenter extends BasePresenter<TafsirDetailsUiState>
    with CommonPresenterMixin<TafsirDetailsUiState> {
  TafsirDetailsPresenter({TafsirDatabaseService? tafsirDatabaseService})
    : _tafsirDatabaseService =
          tafsirDatabaseService ?? locate<TafsirDatabaseService>();

  final TafsirDatabaseService _tafsirDatabaseService;

  // Map of ScrollControllers - one per page index
  final Map<int, ScrollController> _scrollControllers = {};

  // Current scroll controller for the visible page
  ScrollController? _currentScrollController;

  // Business data properties
  List<AyahEntity> ayahs = [];

  // Tafsir sources for tabs
  List<TafsirSourceModel> tafsirSources = [];

  // Prefetching cache for adjacent ayahs tafsir content
  // Key: "sourceId_surahId_ayahId", Value: tafsir text
  final Map<String, String> _tafsirCache = {};

  // Number of ayahs to prefetch before/after current
  static const int _prefetchBefore = 2;
  static const int _prefetchAfter = 5;

  @override
  final Obs<TafsirDetailsUiState> uiState = Obs(TafsirDetailsUiState.initial());

  @override
  TafsirDetailsUiState get currentUiState => uiState.value;

  /// Get currently displayed ayah
  AyahEntity get currentAyah {
    if (ayahs.isEmpty || currentUiState.currentAyahIndex >= ayahs.length) {
      return const AyahEntity(
        id: 0,
        surahNumber: 0,
        ayahNumber: 0,
        arabicText: '',
        translation: '',
        juzNumber: 0,
        hizbNumber: 0,
        pageNumber: 0,
      );
    }
    return ayahs[currentUiState.currentAyahIndex];
  }

  /// Get current tafsir source
  TafsirSourceModel? get currentTafsirSource {
    final int index = currentUiState.selectedTabIndex;
    if (index >= 0 && index < tafsirSources.length) {
      return tafsirSources[index];
    }
    return null;
  }

  /// Get or create a scroll controller for a specific page index
  ScrollController getScrollControllerForPage(int pageIndex) {
    if (!_scrollControllers.containsKey(pageIndex)) {
      _scrollControllers[pageIndex] = ScrollController();
    }
    return _scrollControllers[pageIndex]!;
  }

  /// Get the current scroll controller for the visible page
  ScrollController? get currentScrollController => _currentScrollController;

  /// Set the current scroll controller (called when page changes)
  void setCurrentScrollController(ScrollController controller) {
    _currentScrollController = controller;
  }

  /// Initialize the presenter with the selected Ayah and all ayahs from the same surah
  Future<void> initialize({
    required AyahEntity selectedAyah,
    required List<AyahEntity> allAyahsInSurah,
  }) async {
    // Store business data
    ayahs = allAyahsInSurah;

    // Load saved tafsir sources from storage
    tafsirSources = await _loadSelectedTafsirSources();

    // Find the index of the selected ayah in the list
    final int initialIndex = allAyahsInSurah.indexWhere(
      (ayah) => ayah.id == selectedAyah.id,
    );

    uiState.value = TafsirDetailsUiState.initial(
      initialAyahIndex: initialIndex >= 0 ? initialIndex : 0,
      initialTafsirSources: tafsirSources,
    );

    // Initialize scroll controller for initial page
    final int initialPageIndex = initialIndex >= 0 ? initialIndex : 0;
    _currentScrollController = getScrollControllerForPage(initialPageIndex);

    // Prefetch adjacent ayahs for current sources
    _prefetchAdjacentAyahs(initialPageIndex);

    // Load note for initial ayah
    _loadCurrentAyahNote();
  }

  /// Load selected tafsir sources from storage
  Future<List<TafsirSourceModel>> _loadSelectedTafsirSources() async {
    try {
      final List<TafsirSourceModel> savedSources = await _tafsirDatabaseService
          .getSelectedTafsirSources();
      if (savedSources.isNotEmpty) {
        return savedSources;
      }
    } catch (e) {
      // Fall through to defaults if loading fails
    }
    // Return bundled defaults if nothing saved
    return _getDefaultTafsirSources();
  }

  /// Get default bundled tafsir sources
  /// Returns empty list - users must download tafseers from AddTafsirSourcesPage
  List<TafsirSourceModel> _getDefaultTafsirSources() {
    // No bundled tafseers - return empty list to force users to download
    // This prevents showing "demo" tafseers that don't actually exist
    return [];
  }

  // ==================== Tafsir Loading ====================

  /// Get tafsir text for a specific ayah and source
  /// Returns cached content if available, otherwise loads from database
  Future<String?> getTafsirText(
    int surahId,
    int ayahId,
    String sourceId,
  ) async {
    final String cacheKey = '${sourceId}_${surahId}_$ayahId';

    // Check cache first
    if (_tafsirCache.containsKey(cacheKey)) {
      return _tafsirCache[cacheKey];
    }

    try {
      // Note: Don't update isTafsirLoading here as it runs synchronously
      // before await and can trigger rebuild during build phase.
      // TafsirContentView manages its own loading state via FutureBuilder.

      final String? tafsirText = await _tafsirDatabaseService.getTafsirText(
        surahId: surahId,
        ayahId: ayahId,
        tafsirId: sourceId,
      );

      if (tafsirText != null && tafsirText.isNotEmpty) {
        _tafsirCache[cacheKey] = tafsirText;
      }

      uiState.value = uiState.value.copyWith(
        isTafsirLoading: false,
        tafsirError: null,
      );

      return tafsirText;
    } catch (e) {
      uiState.value = uiState.value.copyWith(
        isTafsirLoading: false,
        tafsirError: e.toString(),
      );
      return null;
    }
  }

  /// Get cached tafsir text (synchronous, for instant display)
  String? getCachedTafsirText(int surahId, int ayahId, String sourceId) {
    final String cacheKey = '${sourceId}_${surahId}_$ayahId';
    return _tafsirCache[cacheKey];
  }

  // ==================== Prefetching ====================

  /// Prefetch tafsir content for adjacent ayahs for all selected sources
  void _prefetchAdjacentAyahs(int currentIndex) {
    final int start = (currentIndex - _prefetchBefore).clamp(0, ayahs.length);
    final int end = (currentIndex + _prefetchAfter + 1).clamp(0, ayahs.length);

    // Prefetch for all selected tafsir sources
    for (final TafsirSourceModel source in tafsirSources) {
      for (int i = start; i < end; i++) {
        final AyahEntity ayah = ayahs[i];
        final String cacheKey =
            '${source.id}_${ayah.surahNumber}_${ayah.ayahNumber}';

        if (!_tafsirCache.containsKey(cacheKey)) {
          // Load in background without awaiting
          _loadTafsirInBackground(ayah.surahNumber, ayah.ayahNumber, source.id);
        }
      }
    }
  }

  /// Load tafsir in background for prefetching
  Future<void> _loadTafsirInBackground(
    int surahId,
    int ayahId,
    String sourceId,
  ) async {
    final String cacheKey = '${sourceId}_${surahId}_$ayahId';
    if (_tafsirCache.containsKey(cacheKey)) return;

    try {
      final String? tafsirText = await _tafsirDatabaseService.getTafsirText(
        surahId: surahId,
        ayahId: ayahId,
        tafsirId: sourceId,
      );

      if (tafsirText != null && tafsirText.isNotEmpty) {
        _tafsirCache[cacheKey] = tafsirText;
      }
    } catch (e) {
      // Silently fail for background prefetch
    }
  }

  // ==================== UI State Management ====================

  /// Toggle expansion state of ayah section
  void toggleAyahExpansion() {
    uiState.value = uiState.value.copyWith(
      isAyahExpanded: !uiState.value.isAyahExpanded,
    );
  }

  /// Toggle settings panel visibility
  void toggleSettings() {
    uiState.value = uiState.value.copyWith(
      isSettingsOpen: !uiState.value.isSettingsOpen,
      isSpeedDialOpen: false, // Close speed dial when opening settings
    );
  }

  /// Toggle speed dial menu
  void toggleSpeedDial() {
    uiState.value = uiState.value.copyWith(
      isSpeedDialOpen: !uiState.value.isSpeedDialOpen,
    );
  }

  /// Close speed dial menu
  void closeSpeedDial() {
    if (currentUiState.isSpeedDialOpen) {
      uiState.value = uiState.value.copyWith(isSpeedDialOpen: false);
    }
  }

  // ==================== Tab Management ====================

  /// Handle tab change event
  /// Returns true if navigation should occur (Add More tab tapped)
  /// Note: Max tafsir limit is checked in AddTafsirSourcesPage when selecting
  bool onTabChanged(int index, {BuildContext? context}) {
    // Check if it's the last tab (Add More)
    final bool isAddMoreTab = index >= tafsirSources.length;

    if (!isAddMoreTab) {
      uiState.value = uiState.value.copyWith(
        selectedTabIndex: index,
        isTabChanging: true,
      );

      // Reset tab changing flag after animation
      Future.delayed(const Duration(milliseconds: 300), () {
        uiState.value = uiState.value.copyWith(isTabChanging: false);
      });
      return false;
    }

    // Add More tab tapped - always navigate to AddTafsirSourcesPage
    // Max selection limit is enforced there when user tries to select
    return isAddMoreTab;
  }

  /// Close a tafsir tab
  void closeTab(int index) {
    if (!currentUiState.canRemoveTafsir) return;
    if (index < 0 || index >= tafsirSources.length) return;

    final List<TafsirSourceModel> updatedSources = List<TafsirSourceModel>.from(
      tafsirSources,
    );
    updatedSources.removeAt(index);
    tafsirSources = updatedSources;

    // Adjust selected tab index if needed
    int newSelectedIndex = currentUiState.selectedTabIndex;
    if (newSelectedIndex >= updatedSources.length) {
      newSelectedIndex = updatedSources.length - 1;
    }

    uiState.value = uiState.value.copyWith(
      selectedTafsirSources: updatedSources,
      selectedTabIndex: newSelectedIndex,
    );
  }

  /// Add a new tafsir source to tabs
  void addTafsirSource(TafsirSourceModel source) {
    if (!currentUiState.canAddMoreTafsir) return;

    // Check if already added
    if (tafsirSources.any((s) => s.id == source.id)) return;

    final List<TafsirSourceModel> updatedSources = List<TafsirSourceModel>.from(
      tafsirSources,
    );
    updatedSources.add(source);
    tafsirSources = updatedSources;

    uiState.value = uiState.value.copyWith(
      selectedTafsirSources: updatedSources,
      selectedTabIndex: updatedSources.length - 1, // Switch to new tab
    );
  }

  /// Update tafsir sources from AddTafsirSourcesPage
  void updateTafsirSources(List<TafsirSourceModel> sources) {
    final List<TafsirSourceModel> visibleSources = sources
        .where((s) => s.isVisibleInTabBar && s.isDownloaded)
        .toList();

    if (visibleSources.isEmpty) {
      return;
    }

    tafsirSources = visibleSources;

    // Adjust selected tab index if needed
    int newSelectedIndex = currentUiState.selectedTabIndex;
    if (newSelectedIndex >= visibleSources.length) {
      newSelectedIndex = 0;
    }

    uiState.value = uiState.value.copyWith(
      selectedTafsirSources: visibleSources,
      selectedTabIndex: newSelectedIndex,
    );

    // Persist the changes to storage
    _tafsirDatabaseService.saveSelectedTafsirSources(visibleSources);
  }

  // ==================== Page Navigation ====================

  /// Handle page change in PageView
  void onPageChanged(int index) {
    uiState.value = uiState.value.copyWith(currentAyahIndex: index);

    // Switch to the scroll controller for this page
    _currentScrollController = getScrollControllerForPage(index);

    // Prefetch adjacent ayahs
    _prefetchAdjacentAyahs(index);

    // Reset text selection
    clearTextSelection();

    // Load note for the new ayah
    _loadCurrentAyahNote();
  }

  // ==================== Copy & Share ====================

  /// Copy tafsir text to clipboard
  Future<void> copyTafsirText(BuildContext context) async {
    closeSpeedDial();

    final AyahEntity ayah = currentAyah;
    final TafsirSourceModel? source = currentTafsirSource;

    // Get tafsir from cache (loaded dynamically from database)
    final String? tafsirText = source != null
        ? getCachedTafsirText(ayah.surahNumber, ayah.ayahNumber, source.id)
        : null;

    if (tafsirText == null || tafsirText.isEmpty) return;

    // Format the text for copying
    final StringBuffer buffer = StringBuffer();

    // Add header
    buffer.writeln('Surah ${ayah.surahNumber}, Ayah ${ayah.ayahNumber}');
    buffer.writeln();

    // Add Arabic text
    buffer.writeln(ayah.arabicText);
    buffer.writeln();

    // Add translation
    if (ayah.translation.isNotEmpty) {
      buffer.writeln('Translation:');
      buffer.writeln(ayah.translation);
      buffer.writeln();
    }

    // Add tafsir
    if (source != null) {
      buffer.writeln('Tafsir (${source.name}):');
    } else {
      buffer.writeln('Tafsir:');
    }

    // Strip HTML tags from tafsir
    final String cleanTafsir = _stripHtmlTags(tafsirText);
    buffer.writeln(cleanTafsir);

    // Copy to clipboard
    await Clipboard.setData(ClipboardData(text: buffer.toString()));

    // Show feedback
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tafsir copied to clipboard'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  /// Share tafsir text (copies to clipboard for sharing)
  Future<void> shareTafsirText(BuildContext context) async {
    closeSpeedDial();

    final AyahEntity ayah = currentAyah;
    final TafsirSourceModel? source = currentTafsirSource;

    // Get tafsir from cache (loaded dynamically from database)
    final String? tafsirText = source != null
        ? getCachedTafsirText(ayah.surahNumber, ayah.ayahNumber, source.id)
        : null;

    if (tafsirText == null || tafsirText.isEmpty) return;

    // Format the text for sharing
    final StringBuffer buffer = StringBuffer();

    // Add header
    buffer.writeln('Surah ${ayah.surahNumber}, Ayah ${ayah.ayahNumber}');
    buffer.writeln();

    // Add Arabic text
    buffer.writeln(ayah.arabicText);
    buffer.writeln();

    // Add translation
    if (ayah.translation.isNotEmpty) {
      buffer.writeln('Translation:');
      buffer.writeln(ayah.translation);
      buffer.writeln();
    }

    // Add tafsir
    if (source != null) {
      buffer.writeln('Tafsir (${source.name}):');
    } else {
      buffer.writeln('Tafsir:');
    }

    // Strip HTML tags from tafsir
    final String cleanTafsir = _stripHtmlTags(tafsirText);
    buffer.writeln(cleanTafsir);

    // Add footer
    buffer.writeln();
    buffer.writeln('— Shared via One Ummah');

    // Copy to clipboard for sharing
    await Clipboard.setData(ClipboardData(text: buffer.toString()));

    // Show feedback
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tafsir copied! You can now share it.'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  /// Copy selected text to clipboard
  Future<void> copySelectedText(BuildContext context) async {
    if (currentUiState.selectedText.isEmpty) return;

    await Clipboard.setData(ClipboardData(text: currentUiState.selectedText));

    clearTextSelection();

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Text copied to clipboard'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  /// Share selected text (copies to clipboard for sharing)
  Future<void> shareSelectedText(BuildContext context) async {
    if (currentUiState.selectedText.isEmpty) return;

    await Clipboard.setData(ClipboardData(text: currentUiState.selectedText));
    clearTextSelection();

    // Show feedback
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Text copied! You can now share it.'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  /// Strip HTML tags from text
  String _stripHtmlTags(String htmlText) {
    return htmlText
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .trim();
  }

  // ==================== Text Selection ====================

  /// Update selected text
  void onTextSelected(String text) {
    uiState.value = uiState.value.copyWith(
      hasTextSelection: text.isNotEmpty,
      selectedText: text,
    );
  }

  /// Clear text selection
  void clearTextSelection() {
    uiState.value = uiState.value.copyWith(
      hasTextSelection: false,
      selectedText: '',
    );
  }

  // ==================== Notes Management ====================

  // In-memory notes storage (will be replaced with database later)
  // Key: "surahNumber_ayahNumber", Value: NoteEntity
  final Map<String, NoteEntity> _notesCache = {};

  /// Get note for a specific ayah
  NoteEntity? getNoteForAyah(int surahNumber, int ayahNumber) {
    final String key = '${surahNumber}_$ayahNumber';
    return _notesCache[key];
  }

  /// Load note for current ayah and update state
  void _loadCurrentAyahNote() {
    final AyahEntity ayah = currentAyah;
    final NoteEntity? note = getNoteForAyah(ayah.surahNumber, ayah.ayahNumber);
    uiState.value = uiState.value.copyWith(
      currentAyahNote: note,
      clearCurrentAyahNote: note == null,
      currentAyahNotesCount: note != null ? 1 : 0,
    );
  }

  /// Add or update a note for an ayah
  void saveNote({
    required int surahNumber,
    required int ayahNumber,
    required String title,
    required String content,
    required Color color,
  }) {
    final String key = '${surahNumber}_$ayahNumber';
    final NoteEntity? existingNote = _notesCache[key];

    final NoteEntity note = NoteEntity(
      id: existingNote?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.isEmpty ? 'Note' : title,
      content: content,
      color: color,
      createdAt: existingNote?.createdAt ?? DateTime.now(),
      surahNumber: surahNumber,
      ayahNumber: ayahNumber,
    );

    _notesCache[key] = note;

    // Update state if this is the current ayah
    if (surahNumber == currentAyah.surahNumber &&
        ayahNumber == currentAyah.ayahNumber) {
      _loadCurrentAyahNote();
    }
  }

  /// Delete note for an ayah
  void deleteNote(int surahNumber, int ayahNumber) {
    final String key = '${surahNumber}_$ayahNumber';
    _notesCache.remove(key);

    // Update state if this is the current ayah
    if (surahNumber == currentAyah.surahNumber &&
        ayahNumber == currentAyah.ayahNumber) {
      _loadCurrentAyahNote();
    }
  }

  /// Open create note bottom sheet
  void onClickNoteCreate(BuildContext context) {
    closeSpeedDial();
    // This will be handled by the UI layer
  }

  /// Handle edit note action
  void onEditNote(BuildContext context) {
    final NoteEntity? note = currentUiState.currentAyahNote;
    if (note == null || !context.mounted) return;

    CreateNoteBottomSheet.show(
      context: context,
      initialTitle: note.title,
      initialContent: note.content,
      initialColor: note.color,
      isEditing: true,
      onSave: (String title, String content, Color color) {
        saveNote(
          surahNumber: currentAyah.surahNumber,
          ayahNumber: currentAyah.ayahNumber,
          title: title,
          content: content,
          color: color,
        );
      },
      onDelete: () {
        deleteNote(currentAyah.surahNumber, currentAyah.ayahNumber);
      },
    );
  }

  /// Handle delete note action
  void onDeleteNote(BuildContext context) {
    final NoteEntity? note = currentUiState.currentAyahNote;
    if (note == null) return;

    deleteNote(note.surahNumber, note.ayahNumber);
  }

  /// Update notes count for current ayah
  void updateNotesCount(int count) {
    uiState.value = uiState.value.copyWith(currentAyahNotesCount: count);
  }

  // ==================== Cleanup ====================

  @override
  void onClose() {
    // Dispose all scroll controllers
    for (final controller in _scrollControllers.values) {
      controller.dispose();
    }
    _scrollControllers.clear();
    _currentScrollController = null;
    _tafsirCache.clear();
    _notesCache.clear();
    super.onClose();
  }
}
