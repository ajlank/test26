import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/copy_entity.dart';

/// UI state for the copy functionality
class CopyUiState extends BaseUiState {
  final CopyEntity? copyEntity;
  final CopyType selectedCopyType;
  final int startAyah;
  final int endAyah;
  final String surahName;

  const CopyUiState({
    this.copyEntity,
    required this.selectedCopyType,
    required this.startAyah,
    required this.endAyah,
    required this.surahName,
    required super.isLoading,
    super.userMessage,
  });

  factory CopyUiState.initial() => const CopyUiState(
    copyEntity: null,
    selectedCopyType: CopyType.normalCopy,
    startAyah: 1,
    endAyah: 1,
    surahName: '',
    isLoading: false,
    userMessage: null,
  );

  @override
  CopyUiState copyWith({
    CopyEntity? copyEntity,
    CopyType? selectedCopyType,
    int? startAyah,
    int? endAyah,
    String? surahName,
    bool? isLoading,
    String? userMessage,
  }) {
    return CopyUiState(
      copyEntity: copyEntity ?? this.copyEntity,
      selectedCopyType: selectedCopyType ?? this.selectedCopyType,
      startAyah: startAyah ?? this.startAyah,
      endAyah: endAyah ?? this.endAyah,
      surahName: surahName ?? this.surahName,
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
    );
  }

  @override
  List<Object?> get props => [
    copyEntity,
    selectedCopyType,
    startAyah,
    endAyah,
    surahName,
    isLoading,
    userMessage,
  ];
}
