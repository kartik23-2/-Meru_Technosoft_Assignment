import 'dart:math' as math;

import '../../core/config/app_constants.dart';

/// Computes capped exponential backoff delays for failed sync queue items.
class BackoffCalculator {
  const BackoffCalculator({
    this.baseDelay = AppConstants.syncBaseBackoff,
    this.maxDelay = AppConstants.syncMaxBackoff,
  });

  final Duration baseDelay;
  final Duration maxDelay;

  /// Returns the delay before retrying after [attemptCount] failed attempts
  /// (1-indexed: attempt 1 -> baseDelay, attempt 2 -> 2x baseDelay, ...).
  Duration delayForAttempt(int attemptCount) {
    if (attemptCount <= 0) return Duration.zero;
    final exponent = math.min(attemptCount - 1, 20);
    final multiplier = 1 << exponent;
    final computedMs = baseDelay.inMilliseconds * multiplier;
    return Duration(milliseconds: math.min(computedMs, maxDelay.inMilliseconds));
  }

  DateTime nextRetryTime({
    required DateTime now,
    required int attemptCount,
  }) {
    return now.add(delayForAttempt(attemptCount));
  }
}
