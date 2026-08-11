import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debounce.g.dart';

/// Delays emitting [value] until [duration] has elapsed without disposal.
///
/// This is useful for search inputs, text filters, or other interactions where
/// rapid changes should be collapsed into a single update.
@riverpod
Future<T?> debounce<T>(
  Ref ref,
  T? value, {
  Duration duration = const Duration(seconds: 1),
}) async {
  await ref.debounce(duration);
  return value;
}

extension on Ref {
  Future<void> debounce(Duration duration) {
    final completer = Completer<void>();
    final timer = Timer(duration, () {
      if (!completer.isCompleted) completer.complete();
    });
    onDispose(() {
      timer.cancel();
      if (!completer.isCompleted) {
        completer.completeError(StateError('Cancelled'));
      }
    });
    return completer.future;
  }
}
