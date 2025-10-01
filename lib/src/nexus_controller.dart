import 'package:meta/meta.dart';

typedef NexusListener<State> = void Function(State previousState, State currentState);

abstract class NexusController<State> {
  NexusController(this._state);

  State _state;
  State get state => _state;

  final List<NexusListener<State>> _listeners = [];

  @protected
  void update(State newState) {
    if (_state == newState) return;

    final previousState = _state;
    _state = newState;

    for (final listener in _listeners) {
      listener(previousState, _state);
    }
  }

  void addListener(NexusListener<State> listener) {
    _listeners.add(listener);
  }

  void removeListener(NexusListener<State> listener) {
    _listeners.remove(listener);
  }

  void dispose() {
    _listeners.clear();
  }
}