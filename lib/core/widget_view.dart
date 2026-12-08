import 'package:flutter/widgets.dart';

/// Base class for separating declarative UI from [State] business logic.
///
/// Subclasses receive the [controller] (`State<TWidget>`) and expose [widget]
/// for reading configuration passed into the public [StatefulWidget].
abstract class WidgetView<
  TWidget extends StatefulWidget,
  TController extends State<TWidget>
>
    extends StatelessWidget {
  const WidgetView(this.controller, {super.key});

  /// The [State] object that owns mutable state, lifecycle hooks, and handlers.
  final TController controller;

  /// Convenience accessor for the parent [StatefulWidget] configuration.
  TWidget get widget => controller.widget;

  @override
  Widget build(BuildContext context);
}
