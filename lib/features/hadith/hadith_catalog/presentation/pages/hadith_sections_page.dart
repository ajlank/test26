import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_section_entity.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/pages/hadith_list_page.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_sections_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/widgets/hadith_sections_shimmer.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/widgets/hadith/hadith_item_list_page.dart';

/// Page for displaying sections of a Hadith Chapter
/// Uses generic HadithItemListPage for consistent design
class HadithSectionsPage extends StatefulWidget {
  const HadithSectionsPage({
    super.key,
    required this.book,
    required this.chapter,
  });

  final HadithBookEntity book;
  final HadithChapterEntity chapter;

  @override
  State<HadithSectionsPage> createState() => _HadithSectionsPageState();
}

class _HadithSectionsPageState extends State<HadithSectionsPage> {
  late final HadithSectionsPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = locate<HadithSectionsPresenter>();
  }

  HadithBookEntity get book => widget.book;
  HadithChapterEntity get chapter => widget.chapter;

  @override
  Widget build(BuildContext context) {
    return PresentableWidgetBuilder<HadithSectionsPresenter>(
      presenter: _presenter,
      onInit: () => _presenter.initWithBookAndChapter(book, chapter),
      builder: () {
        final uiState = _presenter.currentUiState;
        final settingsPresenter = locate<SettingsPresenter>();
        final languageCode =
            settingsPresenter.currentUiState.selectedHadithLanguage == 'Bengali'
            ? 'bn'
            : 'en';

        return HadithItemListPage<HadithSectionEntity>(
          title:'chapter',
          subTitle: chapter.title,
          items: uiState.filteredSections,
          searchHint: context.l10n.searchBySubcategoriesName,
          getId: (section) => '${section.sectionId}',
          getTitle: (section) => section.title,
          getSubtitle: (section) => null,
          onItemTap: (context, section) => _onSectionTap(context, section),
          onSearchChanged: _presenter.searchSections,
          isLoading: uiState.isLoading,
          shimmerWidget: const HadithSectionsShimmer(),
          itemVerticalPadding: twelvePx,
        );
      },
    );
  }

  void _onSectionTap(BuildContext context, HadithSectionEntity section) {
    context.navigatorPush(
      HadithListPage(
        book: book,
        chapter: chapter,
        section: section,
        scrollToSectionId: section.sectionId,
      ),
    );
  }
}
