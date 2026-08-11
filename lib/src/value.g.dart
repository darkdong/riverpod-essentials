// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'value.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// A generic mutable value notifier.
///
/// Use [set] to assign a value, [reset] to go back to [initialValue], and the
/// convenience methods when the state is an `int` or `bool`.

@ProviderFor(Value)
final valueProvider = ValueFamily._();

/// A generic mutable value notifier.
///
/// Use [set] to assign a value, [reset] to go back to [initialValue], and the
/// convenience methods when the state is an `int` or `bool`.
final class ValueProvider<T> extends $NotifierProvider<Value<T>, T> {
  /// A generic mutable value notifier.
  ///
  /// Use [set] to assign a value, [reset] to go back to [initialValue], and the
  /// convenience methods when the state is an `int` or `bool`.
  ValueProvider._({
    required ValueFamily super.from,
    required (String, {T initialValue, bool alwaysNotify}) super.argument,
  }) : super(
         retry: null,
         name: r'valueProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$valueHash();

  @override
  String toString() {
    return r'valueProvider'
        '<${T}>'
        '$argument';
  }

  @$internal
  @override
  Value<T> create() => Value<T>();

  $R _captureGenerics<$R>($R Function<T>() cb) {
    return cb<T>();
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(T value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<T>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ValueProvider &&
        other.runtimeType == runtimeType &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, argument);
  }
}

String _$valueHash() => r'c5b1c624f41afeb532ad4d715f3a3ce750a1ec98';

/// A generic mutable value notifier.
///
/// Use [set] to assign a value, [reset] to go back to [initialValue], and the
/// convenience methods when the state is an `int` or `bool`.

final class ValueFamily extends $Family {
  ValueFamily._()
    : super(
        retry: null,
        name: r'valueProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// A generic mutable value notifier.
  ///
  /// Use [set] to assign a value, [reset] to go back to [initialValue], and the
  /// convenience methods when the state is an `int` or `bool`.

  ValueProvider<T> call<T>(
    String id, {
    required T initialValue,
    bool alwaysNotify = false,
  }) => ValueProvider<T>._(
    argument: (id, initialValue: initialValue, alwaysNotify: alwaysNotify),
    from: this,
  );

  @override
  String toString() => r'valueProvider';

  /// {@macro riverpod.override_with}
  Override overrideWith(Value<T> Function<T>() create) => $FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as ValueProvider;
      return provider._captureGenerics(<T>() {
        provider as ValueProvider<T>;
        return provider.$view(create: create<T>).$createElement(pointer);
      });
    },
  );

  /// {@macro riverpod.override_with_build}
  Override overrideWithBuild(T Function<T>(Ref ref, Value<T> notifier) build) =>
      $FamilyOverride(
        from: this,
        createElement: (pointer) {
          final provider = pointer.origin as ValueProvider;
          return provider._captureGenerics(<T>() {
            provider as ValueProvider<T>;
            return provider
                .$view(runNotifierBuildOverride: build<T>)
                .$createElement(pointer);
          });
        },
      );
}

/// A generic mutable value notifier.
///
/// Use [set] to assign a value, [reset] to go back to [initialValue], and the
/// convenience methods when the state is an `int` or `bool`.

abstract class _$Value<T> extends $Notifier<T> {
  late final _$args = ref.$arg as (String, {T initialValue, bool alwaysNotify});
  String get id => _$args.$1;
  T get initialValue => _$args.initialValue;
  bool get alwaysNotify => _$args.alwaysNotify;

  T build(String id, {required T initialValue, bool alwaysNotify = false});
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<T, T>;
    final element =
        ref.element
            as $ClassProviderElement<AnyNotifier<T, T>, T, Object?, Object?>;
    return element.handleCreate(
      ref,
      () => build(
        _$args.$1,
        initialValue: _$args.initialValue,
        alwaysNotify: _$args.alwaysNotify,
      ),
    );
  }
}
