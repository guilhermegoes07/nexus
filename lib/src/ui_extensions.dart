import 'package:flutter/widgets.dart';
import 'nexus_controller.dart';
import 'nexus_provider.dart';

extension NexusContext on BuildContext {
  T watch<T extends NexusController>() {
    return NexusProvider.of<T>(this);
  }

  T read<T extends NexusController>() {
    return NexusProvider.of<T>(this, listen: false);
  }

  R select<T extends NexusController<S>, S, R>(R Function(S state) selector) {
    final controller = NexusProvider.of<T>(this);
    final selectedState = selector(controller.state);
    return selectedState;
  }
}