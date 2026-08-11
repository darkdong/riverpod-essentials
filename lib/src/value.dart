import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'value.g.dart';

/// A generic mutable value notifier.
///
/// Use [set] to assign a value, [reset] to go back to [initialValue], and the
/// convenience methods when the state is an `int` or `bool`.
@riverpod
class Value<T> extends _$Value<T> {
  /// Builds the initial state for a keyed value provider.
  ///
  /// The [id] parameter lets callers create multiple instances of the provider.
  /// When [alwaysNotify] is `true`, listeners are notified even if the new
  /// value is equal to the previous value.
  @override
  T build(String id, {required T initialValue, bool alwaysNotify = false}) {
    return initialValue;
  }

  @override
  bool updateShouldNotify(T previous, T next) {
    return alwaysNotify ? true : super.updateShouldNotify(previous, next);
  }

  /// Replaces the current state with [value].
  void set(T value) {
    state = value;
  }

  /// Resets the state back to the original [initialValue].
  void reset() {
    state = initialValue;
  }

  /// Toggles the state when it is a `bool`.
  ///
  /// Calls on non-boolean states are ignored.
  void toggle() {
    if (state is! bool) return;
    final boolValue = state as bool;
    state = !boolValue as T;
  }

  /// Increments the state when it is an `int`.
  ///
  /// Calls on non-integer states are ignored.
  void increase() {
    if (state is! int) return;
    final intValue = state as int;
    state = (intValue + 1) as T;
  }

  /// Decrements the state when it is an `int`.
  ///
  /// Calls on non-integer states are ignored.
  void decrease() {
    if (state is! int) return;
    final intValue = state as int;
    state = (intValue - 1) as T;
  }
}
