import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/features/salah_time/note_faq/presentation/presenter/note_faq_details_presenter.dart';
import 'package:one_ummah/features/salah_time/note_faq/presentation/presenter/note_faq_ui_state.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/widgets/content_card/content_card.dart';

/// Details page for displaying a single FAQ item content
class NoteFaqDetailsPage extends StatelessWidget {
  const NoteFaqDetailsPage({super.key, required this.faqItem});

  final NoteFaqItemModel faqItem;

  @override
  Widget build(BuildContext context) {
    final NoteFaqDetailsPresenter presenter = NoteFaqDetailsPresenter(
      faqItem: faqItem,
    );

    return PresentableWidgetBuilder<NoteFaqDetailsPresenter>(
      presenter: presenter,
      builder: () {
        // Access observable to satisfy GetX requirements
        presenter.currentUiState;

        return Scaffold(
          appBar: const CustomAppBar(title: 'Note(FAQ)'),
          body: SingleChildScrollView(
            controller: presenter.scrollController,
            padding: paddingH12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                gapH20,

                // Question Card
                ContentCard.masayelQuestion(
                  htmlContent: presenter.currentUiState.questionHtml,
                  fontSize: presenter.currentUiState.fontSize,
                  showBookmarkAction: false,
                ),

                gapH24,

                // Answer Card
                ContentCard.masayelAnswer(
                  htmlContent: presenter.currentUiState.answerHtml,
                  fontSize: presenter.currentUiState.fontSize,
                  showShareAction: false,
                ),

                gapH100,
              ],
            ),
          ),
        );
      },
    );
  }
}
