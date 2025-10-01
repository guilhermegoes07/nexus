import 'package:flutter/widgets.dart';
import 'nexus_controller.dart';

typedef NexusControllerBuilder<T extends NexusController> = T Function(BuildContext context);

class NexusProvider<T extends NexusController> extends StatefulWidget {
  const NexusProvider({
    Key? key,
    required this.create,
    required this.child,
  }) : super(key: key);

  final NexusControllerBuilder<T> create;
  final Widget child;

  static T of<T extends NexusController>(BuildContext context, {bool listen = true}) {
    final provider = listen
        ? context.dependOnInheritedWidgetOfExactType<_InheritedNexusProvider<T>>()
        : context.getElementForInheritedWidgetOfExactType<_InheritedNexusProvider<T>>()?.widget
            as _InheritedNexusProvider<T>?;

    if (provider == null) {
      throw FlutterError('NexusProvider<$T> not found. '
          'To fix, please wrap the widget tree with NexusProvider<$T>.');
    }
    return provider.controller;
  }

  @override
  State<NexusProvider<T>> createState() => _NexusProviderState<T>();
}

class _NexusProviderState<T extends NexusController> extends State<NexusProvider<T>> {
  late final T _controller;
  int _updateCount = 0;

  @override
  void initState() {
    super.initState();
    _controller = widget.create(context);
    _controller.addListener((previousState, currentState) {
      setState(() {
        _updateCount++;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _InheritedNexusProvider<T>(
      controller: _controller,
      updateCount: _updateCount,
      child: widget.child,
    );
  }
}

class _InheritedNexusProvider<T extends NexusController> extends InheritedWidget {
  const _InheritedNexusProvider({
    Key? key,
    required this.controller,
    required this.updateCount,
    required super.child,
  }) : super(key: key);

  final T controller;
  final int updateCount;

  @override
  bool updateShouldNotify(_InheritedNexusProvider<T> oldWidget) {
    return oldWidget.updateCount != updateCount;
  }
}