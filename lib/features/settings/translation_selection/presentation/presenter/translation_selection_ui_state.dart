import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/entities/translation_file_entity.dart';

class TranslationSelectionUiState extends BaseUiState {
  final List<TranslationFileEntity> translations;
  final Map<String, List<TranslationFileEntity>> translationsByLanguage;
  final List<String> selectedTranslations;
  final Set<String> downloadedTranslations;
  final String? activeDownload;
  final double downloadProgress;
  final String? error;

  const TranslationSelectionUiState({
    this.translations = const [],
    this.translationsByLanguage = const {},
    this.selectedTranslations = const [],
    this.downloadedTranslations = const {},
    this.activeDownload,
    this.downloadProgress = 0.0,
    super.isLoading = false,
    this.error,
    super.userMessage,
  });

  @override
  TranslationSelectionUiState copyWith({
    List<TranslationFileEntity>? translations,
    Map<String, List<TranslationFileEntity>>? translationsByLanguage,
    List<String>? selectedTranslations,
    Set<String>? downloadedTranslations,
    String? activeDownload,
    bool clearActiveDownload = false,
    double? downloadProgress,
    bool? isLoading,
    String? error,
    String? userMessage,
  }) {
    return TranslationSelectionUiState(
      translations: translations ?? this.translations,
      translationsByLanguage:
          translationsByLanguage ?? this.translationsByLanguage,
      selectedTranslations: selectedTranslations ?? this.selectedTranslations,
      downloadedTranslations:
          downloadedTranslations ?? this.downloadedTranslations,
      activeDownload: clearActiveDownload
          ? null
          : (activeDownload ?? this.activeDownload),
      downloadProgress: downloadProgress ?? this.downloadProgress,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      userMessage: userMessage ?? this.userMessage,
    );
  }

  @override
  List<Object?> get props => [
    ...super.props,
    translations,
    translationsByLanguage,
    selectedTranslations,
    downloadedTranslations,
    activeDownload,
    downloadProgress,
    error,
  ];
}
