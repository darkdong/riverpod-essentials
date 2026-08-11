import 'package:riverpod/riverpod.dart';
import 'package:test/test.dart';

import 'package:riverpod_essentials/src/debounce.dart';

void main() {
  test('debounce with custom duration', () async {
    final container = ProviderContainer.test();
    final provider = debounceProvider(42, duration: const Duration(seconds: 2));
    final sub = container.listen(provider, (_, _) {});
    expect(container.read(provider).value, null);
    await Future.delayed(const Duration(seconds: 1));
    expect(container.read(provider).value, null);
    await Future.delayed(const Duration(seconds: 1));
    expect(container.read(provider).value, 42);
    sub.close();
  });
}
