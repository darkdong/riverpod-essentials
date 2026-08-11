import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'countdown.g.dart';

/// A simple countdown notifier generated with Riverpod code generation.
///
/// The provider state is the remaining tick count. Call [start] to begin a new
/// countdown and [stop] to cancel the active timer.
@riverpod
class Countdown extends _$Countdown {
  Timer? _timer;

  /// Builds the initial countdown value.
  ///
  /// The optional [id] lets callers create multiple independent countdown
  /// providers.
  @override
  int build([String id = '']) {
    ref.onDispose(() {
      _cancelTimer();
    });
    return 0;
  }

  /// Starts a countdown from [tick].
  ///
  /// If [tick] is less than or equal to `0`, the countdown is ignored.
  /// Starting again cancels the previous timer and restarts from the new value.
  /// The interval between ticks defaults to one second, but can be customized
  /// with [duration].
  void start(int tick, [Duration duration = const Duration(seconds: 1)]) {
    if (tick <= 0) return;
    state = tick;
    _timer?.cancel();
    _timer = Timer.periodic(duration, (timer) {
      state--;
      if (timer.tick == tick) {
        timer.cancel();
      }
    });
  }

  /// Stops the current countdown and releases the timer.
  void stop() {
    state = 0;
    _cancelTimer();
  }

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }
}
