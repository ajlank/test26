import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';

class JumpToHadithUiState extends BaseUiState {
  const JumpToHadithUiState({
    required super.isLoading,
    required super.userMessage,
    required this.hadithBooks,
    required this.selectedBook,
    required this.isHadithInputEnabled,
  });

  factory JumpToHadithUiState.empty() => const JumpToHadithUiState(
    isLoading: false,
    userMessage: null,
    hadithBooks: [],
    selectedBook: null,
    isHadithInputEnabled: false,
  );

  final List<HadithBookEntity> hadithBooks;
  final HadithBookEntity? selectedBook;
  final bool isHadithInputEnabled;

  @override
  List<Object?> get props => [
    hadithBooks,
    isLoading,
    userMessage,
    selectedBook,
    isHadithInputEnabled,
  ];

  @override
  JumpToHadithUiState copyWith({
    List<HadithBookEntity>? hadithBooks,
    HadithBookEntity? selectedBook,
    bool? isLoading,
    String? userMessage,
    bool? isHadithInputEnabled,
    bool clearSelectedBook = false,
  }) {
    return JumpToHadithUiState(
      hadithBooks: hadithBooks ?? this.hadithBooks,
      selectedBook: clearSelectedBook
          ? null
          : (selectedBook ?? this.selectedBook),
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      isHadithInputEnabled: isHadithInputEnabled ?? this.isHadithInputEnabled,
    );
  }
}
