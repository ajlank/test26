import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/salah_time/note_faq/presentation/presenter/note_faq_presenter.dart';
import 'package:one_ummah/features/salah_time/note_faq/presentation/presenter/note_faq_ui_state.dart';
import 'package:one_ummah/features/salah_time/note_faq/presentation/pages/note_faq_details_page.dart';

/// Body content widget for Note FAQ page
/// Displays a simple numbered list with titles (no search input, no subtitle)
class NoteFaqBodyWidget extends StatelessWidget {
  const NoteFaqBodyWidget({super.key, required this.presenter});

  final NoteFaqPresenter presenter;

  @override
  Widget build(BuildContext context) {
    final contextColor = context.colors;

    return CustomScrollView(
      slivers: [
        // FAQ list (non-expandable, numbered)
        if (presenter.faqItems.isNotEmpty)
          SliverPadding(
            padding: padding16,
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final NoteFaqItemModel item = presenter.faqItems[index];

                return _buildFaqListTile(context, item, index, contextColor);
              }, childCount: presenter.faqItems.length),
            ),
          ),

        SliverToBoxAdapter(child: gapH100),
      ],
    );
  }

  /// Build a simple, non-expandable FAQ list tile with number and title
  Widget _buildFaqListTile(
    BuildContext context,
    NoteFaqItemModel item,
    int index,
    dynamic contextColor,
  ) {
    final TextTheme textTheme = context.textTheme;

    return Container(
      margin: paddingBottom12,
      decoration: BoxDecoration(
        color: contextColor.cardBgColor,
        borderRadius: radius12,
      ),
      child: ListTile(
        contentPadding: paddingH12V8,
        leading: Container(
          width: fortyFivePx,
          height: fortyFivePx,
          decoration: BoxDecoration(
            color: context.colors.primaryColor,
            borderRadius: radius50,
          ),
          child: Center(
            child: Text(
              '${index + 1}',
              style: textTheme.titleLarge?.copyWith(
                color: context.colors.buttonTextColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        title: Text(
          item.title,
          style: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: contextColor.textPrimaryColor,
          ),
        ),
        onTap: () {
          context.navigatorPush(NoteFaqDetailsPage(faqItem: item));
        },
      ),
    );
  }
}
