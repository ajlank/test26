import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_sub_category/presentation/presenter/dua_sub_category_presenter.dart';
import 'package:one_ummah/features/dua/dua_sub_category/presentation/presenter/dua_sub_category_ui_state.dart';
import 'package:one_ummah/shared/widgets/dua/sub_category_body_widget.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

/// Main page for displaying Dua Sub Categories
class DuaSubCategoryPage extends StatefulWidget {
  const DuaSubCategoryPage({super.key, required this.category});

  final CategoryEntity category;

  @override
  State<DuaSubCategoryPage> createState() => _DuaSubCategoryPageState();
}

class _DuaSubCategoryPageState extends State<DuaSubCategoryPage> {
  late final DuaSubCategoryPresenter presenter;

  @override
  void initState() {
    super.initState();
    presenter = locate<DuaSubCategoryPresenter>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      presenter.initWithCategory(widget.category);
    });
  }

  @override
  void dispose() {
    presenter.resetExpansionState();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PresentableWidgetBuilder<DuaSubCategoryPresenter>(
      presenter: presenter,
      builder: () {
        final DuaSubCategoryUiState uiState = presenter.currentUiState;

        return Scaffold(
          appBar: CustomAppBar(title: widget.category.name),
          body: SubCategoryBodyWidget(presenter: presenter, uiState: uiState),
        );
      },
    );
  }
}
