import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';
import 'package:one_ummah/features/dua/ruqyah_sub_category/presentation/presenter/ruqyah_sub_category_presenter.dart';
import 'package:one_ummah/features/dua/ruqyah_sub_category/presentation/presenter/ruqyah_sub_category_ui_state.dart';
import 'package:one_ummah/features/dua/ruqyah_sub_category/presentation/widgets/ruqyah_sub_category_body_widget.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

/// Main page for displaying Ruqyah Sub Categories
/// Matches RuqyahSubcategoryListPage from dua-flutter-v4
class RuqyahSubCategoryPage extends StatefulWidget {
  const RuqyahSubCategoryPage({super.key, required this.category});

  final RuqyahCategoryEntity category;

  @override
  State<RuqyahSubCategoryPage> createState() => _RuqyahSubCategoryPageState();
}

class _RuqyahSubCategoryPageState extends State<RuqyahSubCategoryPage>
    with RouteAware {
  late final RuqyahSubCategoryPresenter presenter;
  RouteObserver<PageRoute>? _routeObserver;

  @override
  void initState() {
    super.initState();
    presenter = locate<RuqyahSubCategoryPresenter>();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final modalRoute = ModalRoute.of(context);
    if (modalRoute is PageRoute) {
      _routeObserver?.unsubscribe(this);
      _routeObserver = RouteObserver<PageRoute>();
      _routeObserver!.subscribe(this, modalRoute);
    }
  }

  @override
  void dispose() {
    _routeObserver?.unsubscribe(this);
    presenter.resetExpansionState();
    dislocate<RuqyahSubCategoryPresenter>();
    super.dispose();
  }

  @override
  void didPopNext() {
    // Called when returning to this page from a child route
    _resetSearchState();
    _dismissKeyboard();
  }

  void _resetSearchState() {
    if (mounted) {
      presenter.clearSearch();
    }
  }

  void _dismissKeyboard() {
    if (mounted) {
      FocusScope.of(context).unfocus(disposition: UnfocusDisposition.scope);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PresentableWidgetBuilder<RuqyahSubCategoryPresenter>(
      presenter: presenter,
      onInit: () {
        presenter.initWithCategory(widget.category);
        presenter.loadSubcategories(categoryId: widget.category.id);
      },
      builder: () {
        final RuqyahSubCategoryUiState uiState = presenter.currentUiState;
        final ThemeData theme = Theme.of(context);

        return Scaffold(
          key: const Key('ruqyah_subcategory_page_scaffold'),
          backgroundColor: theme.scaffoldBackgroundColor,
          appBar: CustomAppBar(title: widget.category.name),
          resizeToAvoidBottomInset: true,
          body: RuqyahSubCategoryBody(
            uiState: uiState,
            presenter: presenter,
            category: widget.category,
          ),
        );
      },
    );
  }
}
