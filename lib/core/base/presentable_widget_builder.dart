import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class PresentableWidgetBuilder<T extends DisposableInterface>
    extends StatelessWidget {
  const PresentableWidgetBuilder({
    super.key,
    this.presenter,
    this.onInit,
    this.dispose,
    required this.builder,
  });

  final T? presenter;
  final VoidCallback? onInit;
  final VoidCallback? dispose;
  final Widget Function() builder;

  @override
  Widget build(BuildContext context) {
    if (presenter == null) {
      return builder();
    }

    // Always pass the presenter to GetX - it internally handles deduplication.
    // Checking isRegistered and changing init param causes widget recreation
    // because Flutter sees different widget configuration on rebuilds.
    return GetX<T>(
      init: presenter,
      initState: onInit == null ? null : (_) => onInit?.call(),
      dispose: dispose == null ? null : (_) => dispose?.call(),
      builder: (_) => builder(),
    );
  }
}
