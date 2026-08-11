import 'package:riverpod/riverpod.dart';
import 'package:test/test.dart';

import 'package:riverpod_essentials/src/countdown.dart';

void main() {
  test('start countdown', () async {
    final container = ProviderContainer.test();
    final provider = countdownProvider();
    final sub = container.listen(provider, (_, _) {});
    expect(container.read(provider), 0);
    container.read(provider.notifier).start(3);
    expect(container.read(provider), 3);
    await Future.delayed(const Duration(seconds: 1));
    expect(container.read(provider), 2);
    await Future.delayed(const Duration(seconds: 1));
    expect(container.read(provider), 1);
    await Future.delayed(const Duration(seconds: 1));
    expect(container.read(provider), 0);
    await Future.delayed(const Duration(seconds: 1));
    expect(container.read(provider), 0);
    sub.close();
  });

  test('stop countdown', () async {
    final container = ProviderContainer.test();
    final provider = countdownProvider();
    final sub = container.listen(provider, (_, _) {});
    container.read(provider.notifier).start(3);
    expect(container.read(provider), 3);
    await Future.delayed(const Duration(seconds: 1));
    expect(container.read(provider), 2);
    container.read(provider.notifier).stop();
    expect(container.read(provider), 0);
    sub.close();
  });
}
