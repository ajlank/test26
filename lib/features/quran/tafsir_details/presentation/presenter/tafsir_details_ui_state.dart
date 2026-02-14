import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/create_note_bottom_sheet.dart';

/// UI State for Tafsir Details screen
/// Immutable state class following MVP architecture
class TafsirDetailsUiState extends BaseUiState {
  /// Index of currently displayed ayah in the PageView
  final int currentAyahIndex;

  /// Whether the ayah section is expanded or collapsed
  final bool isAyahExpanded;

  /// Index of currently selected tafsir tab
  final int selectedTabIndex;

  /// Whether the settings panel is open
  final bool isSettingsOpen;

  /// Whether the speed dial menu is open
  final bool isSpeedDialOpen;

  /// Currently selected tafsir sources for tabs
  final List<TafsirSourceModel> selectedTafsirSources;

  /// Maximum number of tafsir tabs allowed
  static const int maxTafsirTabs = 2;

  /// Notes count for current ayah (used for badge on speed dial)
  final int currentAyahNotesCount;

  /// Maximum notes per ayah
  static const int maxNotesPerAyah = 5;

  /// Whether text is currently selected (for showing copy menu)
  final bool hasTextSelection;

  /// Currently selected text content
  final String selectedText;

  /// Whether the tafsir content is loading
  final bool isTafsirLoading;

  /// Error message for tafsir loading
  final String? tafsirError;

  /// Flag for tab change animation
  final bool isTabChanging;

  /// Current ayah's note (null if no note exists)
  final NoteEntity? currentAyahNote;

  const TafsirDetailsUiState({
    super.isLoading = false,
    super.userMessage,
    this.currentAyahIndex = 0,
    this.isAyahExpanded = true,
    this.selectedTabIndex = 0,
    this.isSettingsOpen = false,
    this.isSpeedDialOpen = false,
    this.selectedTafsirSources = const [],
    this.currentAyahNotesCount = 0,
    this.hasTextSelection = false,
    this.selectedText = '',
    this.isTafsirLoading = false,
    this.tafsirError,
    this.isTabChanging = false,
    this.currentAyahNote,
  });

  /// Factory constructor for initial state
  factory TafsirDetailsUiState.initial({
    int initialAyahIndex = 0,
    List<TafsirSourceModel>? initialTafsirSources,
  }) {
    return TafsirDetailsUiState(
      isLoading: false,
      currentAyahIndex: initialAyahIndex,
      isAyahExpanded: true,
      selectedTabIndex: 0,
      selectedTafsirSources: initialTafsirSources ?? const [],
    );
  }

  /// Check if can add more tafsir tabs
  bool get canAddMoreTafsir => selectedTafsirSources.length < maxTafsirTabs;

  /// Check if can remove tafsir tab (must have at least 1)
  bool get canRemoveTafsir => selectedTafsirSources.length > 1;

  /// Check if can add more notes for current ayah
  bool get canAddMoreNotes => currentAyahNotesCount < maxNotesPerAyah;

  @override
  TafsirDetailsUiState copyWith({
    bool? isLoading,
    String? userMessage,
    int? currentAyahIndex,
    bool? isAyahExpanded,
    int? selectedTabIndex,
    bool? isSettingsOpen,
    bool? isSpeedDialOpen,
    List<TafsirSourceModel>? selectedTafsirSources,
    int? currentAyahNotesCount,
    bool? hasTextSelection,
    String? selectedText,
    bool? isTafsirLoading,
    String? tafsirError,
    bool? isTabChanging,
    NoteEntity? currentAyahNote,
    bool clearCurrentAyahNote = false,
  }) {
    return TafsirDetailsUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      currentAyahIndex: currentAyahIndex ?? this.currentAyahIndex,
      isAyahExpanded: isAyahExpanded ?? this.isAyahExpanded,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      isSettingsOpen: isSettingsOpen ?? this.isSettingsOpen,
      isSpeedDialOpen: isSpeedDialOpen ?? this.isSpeedDialOpen,
      selectedTafsirSources:
          selectedTafsirSources ?? this.selectedTafsirSources,
      currentAyahNotesCount:
          currentAyahNotesCount ?? this.currentAyahNotesCount,
      hasTextSelection: hasTextSelection ?? this.hasTextSelection,
      selectedText: selectedText ?? this.selectedText,
      isTafsirLoading: isTafsirLoading ?? this.isTafsirLoading,
      tafsirError: tafsirError,
      isTabChanging: isTabChanging ?? this.isTabChanging,
      currentAyahNote: clearCurrentAyahNote
          ? null
          : (currentAyahNote ?? this.currentAyahNote),
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    currentAyahIndex,
    isAyahExpanded,
    selectedTabIndex,
    isSettingsOpen,
    isSpeedDialOpen,
    selectedTafsirSources,
    currentAyahNotesCount,
    hasTextSelection,
    selectedText,
    isTafsirLoading,
    tafsirError,
    isTabChanging,
    currentAyahNote,
  ];
}
