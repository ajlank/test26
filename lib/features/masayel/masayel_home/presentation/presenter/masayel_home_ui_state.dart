import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/masayel/masayel_home/domain/entities/bookmarked_masayel_entity.dart';
import 'package:one_ummah/features/masayel/masayel_home/domain/entities/masayel_category_entity.dart';
import 'package:one_ummah/features/masayel/masayel_home/domain/entities/masayel_entity.dart';

/// UI State for Masayel Home screen
class MasayelHomeUiState extends BaseUiState {
  // 1. Properties (all final)
  final List<MasayelEntity> masayelList;
  final List<MasayelCategoryEntity> categories;
  final List<BookmarkedMasayelEntity> bookmarkedMasayel;
  final int selectedTabIndex;
  final String searchQuery;
  final int? lastReadMasayelNumber;

  // 2. Constructor (const, with super for base properties)
  const MasayelHomeUiState({
    super.isLoading = false,
    super.userMessage,
    this.masayelList = const [],
    this.categories = const [],
    this.bookmarkedMasayel = const [],
    this.selectedTabIndex = 0,
    this.searchQuery = '',
    this.lastReadMasayelNumber,
  });

  // Static default data for masayel (moved from presenter for proper initialization)
  static const List<MasayelEntity> _defaultMasayelList = [
    MasayelEntity(id: 1, title: '২৭৫৭৫. নামাজের কল আয়াত্বে।', categoryId: 1),
    MasayelEntity(
      id: 2,
      title:
          '২৭৫৭৫. ফজরের পর নামাজের খান তেকে ইয়ানাক পল্লব কি একটি নম্বু করুন হবে?',
      categoryId: 1,
    ),
    MasayelEntity(
      id: 3,
      title:
          '২৩৬৭৭. নামাজ উপাজীব তেহে গিয়ে হালাল উপাজীব আয়ুব করলে সেগুলি তেকে নোয়া কল্লু হবে?',
      categoryId: 2,
    ),
    MasayelEntity(
      id: 4,
      title: '২২৭৭৭. জানাজার অসিয়ত পূর্ব করার বিধান',
      categoryId: 2,
    ),
    MasayelEntity(
      id: 5,
      title:
          '২৩৬৭৫. নামাজ উপাজীব তেহে গিয়ে হালাল উপাজীব আয়ুব করলে সেগুলি তেকে নোয়া কল্লু হবে?',
      categoryId: 3,
    ),
    MasayelEntity(
      id: 6,
      title: '২৭৩৪৮. রোবাা অবস্থায় চীফঃ চূরন ও আলিনাত করা যাবে কি?',
      categoryId: 3,
    ),
  ];

  static const List<MasayelCategoryEntity> _defaultCategories = [
    MasayelCategoryEntity(id: 1, name: 'Masayel Topic', masayelCount: 25),
    MasayelCategoryEntity(id: 2, name: 'Masayel Topic', masayelCount: 25),
    MasayelCategoryEntity(id: 3, name: 'Masayel Topic', masayelCount: 25),
    MasayelCategoryEntity(id: 4, name: 'Masayel Topic', masayelCount: 25),
    MasayelCategoryEntity(id: 5, name: 'Masayel Topic', masayelCount: 25),
    MasayelCategoryEntity(id: 6, name: 'Masayel Topic', masayelCount: 25),
    MasayelCategoryEntity(id: 7, name: 'Masayel Topic', masayelCount: 25),
  ];

  static const List<BookmarkedMasayelEntity> _defaultBookmarks = [
    BookmarkedMasayelEntity(
      id: 1,
      subjectName: 'Subject Name',
      bookmarkedCount: 51,
    ),
    BookmarkedMasayelEntity(
      id: 2,
      subjectName: 'Subject Name',
      bookmarkedCount: 51,
    ),
    BookmarkedMasayelEntity(
      id: 3,
      subjectName: 'Subject Name',
      bookmarkedCount: 51,
    ),
    BookmarkedMasayelEntity(
      id: 4,
      subjectName: 'Subject Name',
      bookmarkedCount: 51,
    ),
    BookmarkedMasayelEntity(
      id: 5,
      subjectName: 'Subject Name',
      bookmarkedCount: 51,
    ),
    BookmarkedMasayelEntity(
      id: 6,
      subjectName: 'Subject Name',
      bookmarkedCount: 51,
    ),
    BookmarkedMasayelEntity(
      id: 7,
      subjectName: 'Subject Name',
      bookmarkedCount: 51,
    ),
  ];

  // 3. Factory constructor for initial state with static default data
  factory MasayelHomeUiState.initial() {
    return const MasayelHomeUiState(
      isLoading: false,
      masayelList: _defaultMasayelList,
      categories: _defaultCategories,
      bookmarkedMasayel: _defaultBookmarks,
      selectedTabIndex: 0,
      searchQuery: '',
      lastReadMasayelNumber: 27575,
    );
  }

  // 4. copyWith method
  @override
  MasayelHomeUiState copyWith({
    bool? isLoading,
    String? userMessage,
    List<MasayelEntity>? masayelList,
    List<MasayelCategoryEntity>? categories,
    List<BookmarkedMasayelEntity>? bookmarkedMasayel,
    int? selectedTabIndex,
    String? searchQuery,
    int? lastReadMasayelNumber,
  }) {
    return MasayelHomeUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      masayelList: masayelList ?? this.masayelList,
      categories: categories ?? this.categories,
      bookmarkedMasayel: bookmarkedMasayel ?? this.bookmarkedMasayel,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      searchQuery: searchQuery ?? this.searchQuery,
      lastReadMasayelNumber:
          lastReadMasayelNumber ?? this.lastReadMasayelNumber,
    );
  }

  // 5. Equatable props
  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    masayelList,
    categories,
    bookmarkedMasayel,
    selectedTabIndex,
    searchQuery,
    lastReadMasayelNumber,
  ];
}
