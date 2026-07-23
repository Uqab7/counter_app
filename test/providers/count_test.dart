import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coutner_app/providers/count.dart';

void main() {
  group('Count Provider', () {
    test('initial value should be 0', () {
      final container = ProviderContainer();
      final initialValue = container.read(countProvider);

      expect(initialValue, equals(0));
    });

    test('should increment the count', () {
      final container = ProviderContainer();

      // Get the notifier instance
      final notifier = container.read(countProvider.notifier);

      // Increment the state
      notifier.state++;

      // Verify the new value
      expect(container.read(countProvider), equals(1));
    });

    test('should decrement the count', () {
      final container = ProviderContainer();

      // Get the notifier instance
      final notifier = container.read(countProvider.notifier);

      // Set initial value to 5
      notifier.state = 5;

      // Decrement the state
      notifier.state--;

      // Verify the new value
      expect(container.read(countProvider), equals(4));
    });

    test('should set count to specific value', () {
      final container = ProviderContainer();

      // Get the notifier instance
      final notifier = container.read(countProvider.notifier);

      // Set to specific value
      notifier.state = 42;

      // Verify the value
      expect(container.read(countProvider), equals(42));
    });

    test('should handle negative values', () {
      final container = ProviderContainer();

      // Get the notifier instance
      final notifier = container.read(countProvider.notifier);

      // Set to negative value
      notifier.state = -10;

      // Verify the value
      expect(container.read(countProvider), equals(-10));
    });

    test('should notify listeners when value changes', () {
      final container = ProviderContainer();

      // Track listener calls
      final listener = Listener<int>();
      container.listen(countProvider, listener);

      // Verify initial notification
      verify(listener(null, 0)).called(1);

      // Change the value
      container.read(countProvider.notifier).state = 5;

      // Verify listener was called with new value
      verify(listener(0, 5)).called(1);
    });

    test('should maintain separate state per container', () {
      final container1 = ProviderContainer();
      final container2 = ProviderContainer();

      // Modify first container
      container1.read(countProvider.notifier).state = 10;

      // Second container should still be 0
      expect(container2.read(countProvider), equals(0));
      expect(container1.read(countProvider), equals(10));
    });

    test('should reset state when container is disposed and recreated', () {
      final container1 = ProviderContainer();
      container1.read(countProvider.notifier).state = 42;

      expect(container1.read(countProvider), equals(42));

      // Create new container (old one implicitly disposed)
      final container2 = ProviderContainer();

      // New container should have initial value
      expect(container2.read(countProvider), equals(0));
    });
  });
}

// Mock listener for testing notifications
class Listener<T> extends Mock {
  void call(T? previous, T next);
}
