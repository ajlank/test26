import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/features/quran/daily_ayah/presentation/presenter/daily_ayah_presenter.dart';
import 'package:one_ummah/features/quran/daily_ayah/presentation/widgets/daily_ayah_body.dart';

class DailyAyahPage extends StatefulWidget {
  const DailyAyahPage({super.key});

  @override
  State<DailyAyahPage> createState() => _DailyAyahPageState();
}

class _DailyAyahPageState extends State<DailyAyahPage> {
  late final DailyAyahPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = locate<DailyAyahPresenter>();
  }

  @override
  Widget build(BuildContext context) {
    return PresentableWidgetBuilder<DailyAyahPresenter>(
      presenter: _presenter,
      builder: () {
        _presenter.currentUiState;

        return Scaffold(
          appBar: CustomAppBar(
            title: context.l10n.dailyAyah,
            centerTitle: false,
            isRoot: false,
          ),
          body: DailyAyahBody(presenter: _presenter),
        );
      },
    );
  }
}
