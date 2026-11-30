import 'package:flutter/widgets.dart';
import 'package:mss_app/core/base/base_view_model.dart';
import 'package:provider/provider.dart';

/// Binds a [BaseViewModel] to a widget subtree at screen level.
///
/// The ViewModel is created once by [create], disposed automatically with
/// the screen, and [builder] rebuilds whenever it notifies listeners.
class BaseView<T extends BaseViewModel> extends StatelessWidget {
  const BaseView({
    super.key,
    required this.create,
    required this.builder,
    this.child,
  });

  final T Function(BuildContext context) create;
  final Widget Function(BuildContext context, T viewModel, Widget? child)
  builder;

  /// Optional subtree that does not depend on the ViewModel.
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<T>(
      create: create,
      child: Consumer<T>(builder: builder, child: child),
    );
  }
}
