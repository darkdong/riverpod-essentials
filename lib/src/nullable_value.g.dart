// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nullable_value.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// A nullable variant of [Value] for optional state.
///
/// It keeps the same mutable API as [Value], but allows the current state to be
/// `null`.

@ProviderFor(NullableValue)
final nullableValueProvider = NullableValueFamily._();

/// A nullable variant of [Value] for optional state.
///
/// It keeps the same mutable API as [Value], but allows the current state to be
/// `null`.
final class NullableValueProvider<T>
    extends $NotifierProvider<NullableValue<T>, T?> {
  /// A nullable variant of [Value] for optional state.
  ///
  /// It keeps the same mutable API as [Value], but allows the current state to be
  /// `null`.
  NullableValueProvider._({
    required NullableValueFamily super.from,
    required (String, {T? initialValue, bool alwaysNotify}) super.argument,
  }) : super(
         retry: null,
         name: r'nullableValueProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$nullableValueHash();

  @override
  String toString() {
    return r'nullableValueProvider'
        '<${T}>'
        '$argument';
  }

  @$internal
  @override
  NullableValue<T> create() => NullableValue<T>();

  $R _captureGenerics<$R>($R Function<T>() cb) {
    return cb<T>();
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(T? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<T?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is NullableValueProvider &&
        other.runtimeType == runtimeType &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, argument);
  }
}

String _$nullableValueHash() => r'ca8855b5f924b247e6f5047a587e67afbcf0e025';

/// A nullable variant of [Value] for optional state.
///
/// It keeps the same mutable API as [Value], but allows the current state to be
/// `null`.

final class NullableValueFamily extends $Family {
  NullableValueFamily._()
    : super(
        retry: null,
        name: r'nullableValueProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// A nullable variant of [Value] for optional state.
  ///
  /// It keeps the same mutable API as [Value], but allows the current state to be
  /// `null`.

  NullableValueProvider<T> call<T>(
    String id, {
    T? initialValue,
    bool alwaysNotify = false,
  }) => NullableValueProvider<T>._(
    argument: (id, initialValue: initialValue, alwaysNotify: alwaysNotify),
    from: this,
  );

  @override
  String toString() => r'nullableValueProvider';

  /// {@macro riverpod.override_with}
  Override overrideWith(NullableValue<T> Function<T>() create) =>
      $FamilyOverride(
        from: this,
        createElement: (pointer) {
          final provider = pointer.origin as NullableValueProvider;
          return provider._captureGenerics(<T>() {
            provider as NullableValueProvider<T>;
            return provider.$view(create: create<T>).$createElement(pointer);
          });
        },
      );

  /// {@macro riverpod.override_with_build}
  Override overrideWithBuild(
    T? Function<T>(Ref ref, NullableValue<T> notifier) build,
  ) => $FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as NullableValueProvider;
      return provider._captureGenerics(<T>() {
        provider as NullableValueProvider<T>;
        return provider
            .$view(runNotifierBuildOverride: build<T>)
            .$createElement(pointer);
      });
    },
  );
}

/// A nullable variant of [Value] for optional state.
///
/// It keeps the same mutable API as [Value], but allows the current state to be
/// `null`.

abstract class _$NullableValue<T> extends $Notifier<T?> {
  late final _$args =
      ref.$arg as (String, {T? initialValue, bool alwaysNotify});
  String get id => _$args.$1;
  T? get initialValue => _$args.initialValue;
  bool get alwaysNotify => _$args.alwaysNotify;

  T? build(String id, {T? initialValue, bool alwaysNotify = false});
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<T?, T?>;
    final element =
        ref.element
            as $ClassProviderElement<AnyNotifier<T?, T?>, T?, Object?, Object?>;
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
