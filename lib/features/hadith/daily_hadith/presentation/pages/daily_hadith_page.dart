import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/features/hadith/daily_hadith/presentation/presenter/daily_hadith_presenter.dart';
import 'package:one_ummah/features/hadith/daily_hadith/presentation/widgets/daily_hadith_body.dart';

class DailyHadithPage extends StatefulWidget {
  const DailyHadithPage({super.key});

  @override
  State<DailyHadithPage> createState() => _DailyHadithPageState();
}

class _DailyHadithPageState extends State<DailyHadithPage> {
  late final DailyHadithPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = locate<DailyHadithPresenter>();
  }

  @override
  Widget build(BuildContext context) {
    return PresentableWidgetBuilder<DailyHadithPresenter>(
      presenter: _presenter,
      builder: () {
        _presenter.currentUiState;

        return Scaffold(
          appBar: CustomAppBar(
            title: context.l10n.dailyHadith,
            centerTitle: false,
            isRoot: false,
          ),
          body: DailyHadithBody(presenter: _presenter),
        );
      },
    );
  }
}
