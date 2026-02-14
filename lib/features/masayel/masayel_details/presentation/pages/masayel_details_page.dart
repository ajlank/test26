import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/features/masayel/masayel_details/presentation/presenter/masayel_details_presenter.dart';
import 'package:one_ummah/features/masayel/masayel_home/domain/entities/masayel_entity.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/widgets/content_card/content_card.dart';

/// Page to display the details of a masayel (question and answer)
class MasayelDetailsPage extends StatelessWidget {
  const MasayelDetailsPage({super.key, required this.masayel});

  final MasayelEntity masayel;

  @override
  Widget build(BuildContext context) {
    final MasayelDetailsPresenter presenter = MasayelDetailsPresenter(
      masayel: masayel,
    );

    return PresentableWidgetBuilder<MasayelDetailsPresenter>(
      presenter: presenter,
      builder: () {
        return Scaffold(
          appBar: CustomAppBar(title: 'Masayel', isRoot: false),
          body: SingleChildScrollView(
            controller: presenter.scrollController,
            padding: paddingH12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                gapH20,

                // Question Card
                // TODO: To enable bookmark functionality, uncomment the lines below:
                // isBookmarked: presenter.currentUiState.isBookmarked,
                // onBookmarkPressed: () => presenter.toggleBookmark(),
                ContentCard.masayelQuestion(
                  htmlContent: presenter.currentUiState.questionHtml,
                  fontSize: presenter.currentUiState.fontSize,
                ),

                gapH24,

                // Answer Card
                ContentCard.masayelAnswer(
                  htmlContent: presenter.currentUiState.answerHtml,
                  onCopyPressed: () => presenter.copyAnswerToClipboard(),
                  onSharePressed: () => presenter.shareContent(),
                  fontSize: presenter.currentUiState.fontSize,
                ),

                gapH100, // Bottom padding for better scrolling
              ],
            ),
          ),
        );
      },
    );
  }
}
