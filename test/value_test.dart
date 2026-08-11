import 'package:riverpod/riverpod.dart';
import 'package:test/test.dart';

import 'package:riverpod_essentials/src/value.dart';

void main() {
  test('test string value', () {
    final container = ProviderContainer.test();
    final provider = valueProvider<String>(
      'string-value-provider',
      initialValue: 'hi',
    );
    expect(container.read(provider), 'hi');
    container.read(provider.notifier).increase();
    expect(container.read(provider), 'hi');
    container.read(provider.notifier).decrease();
    expect(container.read(provider), 'hi');
    container.read(provider.notifier).toggle();
    expect(container.read(provider), 'hi');
    container.read(provider.notifier).set('hello');
    expect(container.read(provider), 'hello');
    container.read(provider.notifier).reset();
    expect(container.read(provider), 'hi');
  });

  test('test int value', () {
    final container = ProviderContainer.test();
    final provider = valueProvider<int>('int-value-provider', initialValue: 7);
    expect(container.read(provider), 7);
    container.read(provider.notifier).increase();
    expect(container.read(provider), 8);
    container.read(provider.notifier).toggle();
    expect(container.read(provider), 8);
    container.read(provider.notifier).set(0);
    expect(container.read(provider), 0);
    container.read(provider.notifier).decrease();
    expect(container.read(provider), -1);
    container.read(provider.notifier).reset();
    expect(container.read(provider), 7);
  });

  test('test bool value', () {
    final container = ProviderContainer.test();
    final provider = valueProvider<bool>(
      'bool-value-provider',
      initialValue: false,
    );
    expect(container.read(provider), false);
    container.read(provider.notifier).increase();
    expect(container.read(provider), false);
    container.read(provider.notifier).toggle();
    expect(container.read(provider), true);
    container.read(provider.notifier).toggle();
    expect(container.read(provider), false);
    container.read(provider.notifier).set(true);
    expect(container.read(provider), true);
    container.read(provider.notifier).decrease();
    expect(container.read(provider), true);
    container.read(provider.notifier).reset();
    expect(container.read(provider), false);
  });

  test('do not emit the same value', () {
    final container = ProviderContainer.test();
    final provider = valueProvider<int>('int-value-provider', initialValue: 6);
    final listener = <int>[];
    container.listen(
      provider,
      (previous, next) => listener.add(next),
      fireImmediately: true,
    );
    expect(listener, [6]);
    container.read(provider.notifier).set(6);
    expect(listener, [6]);
    container.read(provider.notifier).reset();
    expect(listener, [6]);
  });

  test('emit the same value', () {
    final container = ProviderContainer.test();
    final provider = valueProvider<int>(
      'int-value-provider',
      initialValue: 6,
      alwaysNotify: true,
    );
    final listener = <int>[];
    container.listen(
      provider,
      (previous, next) => listener.add(next),
      fireImmediately: true,
    );
    expect(listener, [6]);
    container.read(provider.notifier).set(6);
    expect(listener, [6, 6]);
    container.read(provider.notifier).reset();
    expect(listener, [6, 6, 6]);
  });
}
