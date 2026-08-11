// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debounce.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Delays emitting [value] until [duration] has elapsed without disposal.
///
/// This is useful for search inputs, text filters, or other interactions where
/// rapid changes should be collapsed into a single update.

@ProviderFor(debounce)
final debounceProvider = DebounceFamily._();

/// Delays emitting [value] until [duration] has elapsed without disposal.
///
/// This is useful for search inputs, text filters, or other interactions where
/// rapid changes should be collapsed into a single update.

final class DebounceProvider<T>
    extends $FunctionalProvider<AsyncValue<T?>, T?, FutureOr<T?>>
    with $FutureModifier<T?>, $FutureProvider<T?> {
  /// Delays emitting [value] until [duration] has elapsed without disposal.
  ///
  /// This is useful for search inputs, text filters, or other interactions where
  /// rapid changes should be collapsed into a single update.
  DebounceProvider._({
    required DebounceFamily super.from,
    required (T?, {Duration duration}) super.argument,
  }) : super(
         retry: null,
         name: r'debounceProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$debounceHash();

  @override
  String toString() {
    return r'debounceProvider'
        '<${T}>'
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<T?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<T?> create(Ref ref) {
    final argument = this.argument as (T?, {Duration duration});
    return debounce<T>(ref, argument.$1, duration: argument.duration);
  }

  $R _captureGenerics<$R>($R Function<T>() cb) {
    return cb<T>();
  }

  @override
  bool operator ==(Object other) {
    return other is DebounceProvider &&
        other.runtimeType == runtimeType &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, argument);
  }
}

String _$debounceHash() => r'0f537a702ef98c69010fa9813702563f2c117dde';

/// Delays emitting [value] until [duration] has elapsed without disposal.
///
/// This is useful for search inputs, text filters, or other interactions where
/// rapid changes should be collapsed into a single update.

final class DebounceFamily extends $Family {
  DebounceFamily._()
    : super(
        retry: null,
        name: r'debounceProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Delays emitting [value] until [duration] has elapsed without disposal.
  ///
  /// This is useful for search inputs, text filters, or other interactions where
  /// rapid changes should be collapsed into a single update.

  DebounceProvider<T> call<T>(
    T? value, {
    Duration duration = const Duration(seconds: 1),
  }) =>
      DebounceProvider<T>._(argument: (value, duration: duration), from: this);

  @override
  String toString() => r'debounceProvider';

  /// {@macro riverpod.override_with}
  Override overrideWith(
    FutureOr<T?> Function<T>(Ref ref, (T?, {Duration duration}) args) create,
  ) => $FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as DebounceProvider;
      return provider._captureGenerics(<T>() {
        provider as DebounceProvider<T>;
        final argument = provider.argument as (T?, {Duration duration});
        return provider
            .$view(create: (ref) => create(ref, argument))
            .$createElement(pointer);
      });
    },
  );
}
