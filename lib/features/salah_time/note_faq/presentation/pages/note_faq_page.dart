import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/features/salah_time/note_faq/presentation/presenter/note_faq_presenter.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/widgets/salah_time/note_faq_body_widget.dart';

/// Main page for displaying Note FAQ list
/// Pure StatelessWidget with GetX state management
class NoteFaqPage extends StatelessWidget {
  const NoteFaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    final NoteFaqPresenter presenter = NoteFaqPresenter();

    return PresentableWidgetBuilder<NoteFaqPresenter>(
      presenter: presenter,
      builder: () {
        // Access observable to satisfy GetX requirements
        presenter.currentUiState;

        return Scaffold(
          appBar: const CustomAppBar(title: 'Note(FAQ)'),
          body: NoteFaqBodyWidget(presenter: presenter),
        );
      },
    );
  }
}
