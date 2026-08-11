import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'nullable_value.g.dart';

/// A nullable variant of [Value] for optional state.
///
/// It keeps the same mutable API as [Value], but allows the current state to be
/// `null`.
@riverpod
class NullableValue<T> extends _$NullableValue<T> {
  /// Builds the initial nullable state for a keyed value provider.
  ///
  /// The [id] parameter lets callers create multiple instances of the provider.
  /// When [alwaysNotify] is `true`, listeners are notified even if the new
  /// value is equal to the previous value.
  @override
  T? build(String id, {T? initialValue, bool alwaysNotify = false}) {
    return initialValue;
  }

  @override
  bool updateShouldNotify(T? previous, T? next) {
    return alwaysNotify ? true : super.updateShouldNotify(previous, next);
  }

  /// Replaces the current state with [value].
  void set(T? value) {
    state = value;
  }

  /// Resets the state back to the original [initialValue].
  void reset() {
    state = initialValue;
  }

  /// Toggles the state when it is a `bool`.
  ///
  /// `null` is treated as `false`. Calls on non-boolean states are ignored.
  void toggle() {
    if (state is! bool) return;
    final boolValue = (state ?? false) as bool;
    state = !boolValue as T;
  }

  /// Increments the state when it is an `int`.
  ///
  /// `null` is treated as `0`. Calls on non-integer states are ignored.
  void increase() {
    if (state is! int) return;
    final intValue = (state ?? 0) as int;
    state = (intValue + 1) as T;
  }

  /// Decrements the state when it is an `int`.
  ///
  /// `null` is treated as `0`. Calls on non-integer states are ignored.
  void decrease() {
    if (state is! int) return;
    final intValue = (state ?? 0) as int;
    state = (intValue - 1) as T;
  }
}
