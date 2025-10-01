import 'package:meta/meta.dart';

@immutable
abstract class AsyncNexusState<T> {
  const AsyncNexusState();
}

class NexusLoading<T> extends AsyncNexusState<T> {
  const NexusLoading();
}

class NexusData<T> extends AsyncNexusState<T> {
  const NexusData(this.value);
  final T value;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NexusData<T> && other.value == value;
  }

  @override
  int get hashCode => value.hashCode;
}

class NexusError<T> extends AsyncNexusState<T> {
  const NexusError(this.error, {this.stackTrace});
  final Object error;
  final StackTrace? stackTrace;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NexusError<T> && other.error == error;
  }

  @override
  int get hashCode => error.hashCode;
}