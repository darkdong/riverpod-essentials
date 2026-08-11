// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'countdown.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// A simple countdown notifier generated with Riverpod code generation.
///
/// The provider state is the remaining tick count. Call [start] to begin a new
/// countdown and [stop] to cancel the active timer.

@ProviderFor(Countdown)
final countdownProvider = CountdownFamily._();

/// A simple countdown notifier generated with Riverpod code generation.
///
/// The provider state is the remaining tick count. Call [start] to begin a new
/// countdown and [stop] to cancel the active timer.
final class CountdownProvider extends $NotifierProvider<Countdown, int> {
  /// A simple countdown notifier generated with Riverpod code generation.
  ///
  /// The provider state is the remaining tick count. Call [start] to begin a new
  /// countdown and [stop] to cancel the active timer.
  CountdownProvider._({
    required CountdownFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'countdownProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$countdownHash();

  @override
  String toString() {
    return r'countdownProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  Countdown create() => Countdown();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CountdownProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$countdownHash() => r'a65f24951868fd137da80ba585e463ebeb19b06d';

/// A simple countdown notifier generated with Riverpod code generation.
///
/// The provider state is the remaining tick count. Call [start] to begin a new
/// countdown and [stop] to cancel the active timer.

final class CountdownFamily extends $Family
    with $ClassFamilyOverride<Countdown, int, int, int, String> {
  CountdownFamily._()
    : super(
        retry: null,
        name: r'countdownProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// A simple countdown notifier generated with Riverpod code generation.
  ///
  /// The provider state is the remaining tick count. Call [start] to begin a new
  /// countdown and [stop] to cancel the active timer.

  CountdownProvider call([String id = '']) =>
      CountdownProvider._(argument: id, from: this);

  @override
  String toString() => r'countdownProvider';
}

/// A simple countdown notifier generated with Riverpod code generation.
///
/// The provider state is the remaining tick count. Call [start] to begin a new
/// countdown and [stop] to cancel the active timer.

abstract class _$Countdown extends $Notifier<int> {
  late final _$args = ref.$arg as String;
  String get id => _$args;

  int build([String id = '']);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
