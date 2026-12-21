import 'package:contacts_manager/data/sync/backoff_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BackoffCalculator', () {
    const calculator = BackoffCalculator(
      baseDelay: Duration(seconds: 2),
      maxDelay: Duration(seconds: 30),
    );

    test('returns zero for non-positive attempt count', () {
      expect(calculator.delayForAttempt(0), Duration.zero);
      expect(calculator.delayForAttempt(-3), Duration.zero);
    });

    test('doubles delay exponentially and caps at maxDelay', () {
      expect(calculator.delayForAttempt(1), const Duration(seconds: 2));
      expect(calculator.delayForAttempt(2), const Duration(seconds: 4));
      expect(calculator.delayForAttempt(3), const Duration(seconds: 8));
      expect(calculator.delayForAttempt(4), const Duration(seconds: 16));
      expect(calculator.delayForAttempt(5), const Duration(seconds: 30));
      expect(calculator.delayForAttempt(10), const Duration(seconds: 30));
    });

    test('nextRetryTime adds computed delay to provided clock time', () {
      final now = DateTime.utc(2026, 12, 21, 10, 0, 0);
      expect(
        calculator.nextRetryTime(now: now, attemptCount: 3),
        DateTime.utc(2026, 12, 21, 10, 0, 8),
      );
    });
  });
}
