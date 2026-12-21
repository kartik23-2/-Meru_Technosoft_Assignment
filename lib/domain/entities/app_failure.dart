/// Typed domain failures surfaced from data and sync layers without leaking
/// transport or database exceptions into the presentation layer.
sealed class AppFailure implements Exception {
  const AppFailure(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => '$runtimeType: $message';
}

final class NoConnectionFailure extends AppFailure {
  const NoConnectionFailure([
    super.message = 'No internet connection. Changes are saved locally.',
    Object? cause,
  ]) : super(cause: cause);
}

final class TimeoutFailure extends AppFailure {
  const TimeoutFailure([
    super.message = 'The request timed out. Please try again.',
    Object? cause,
  ]) : super(cause: cause);
}

final class ServerFailure extends AppFailure {
  const ServerFailure(
    super.message, {
    this.statusCode,
    super.cause,
  });

  final int? statusCode;

  /// Client errors other than 408 (timeout) and 429 (rate limit) are
  /// generally non-retryable.
  bool get isRetryable {
    final code = statusCode;
    if (code == null) return true;
    return code >= 500 || code == 408 || code == 429;
  }
}

final class ValidationFailure extends AppFailure {
  const ValidationFailure(super.message, {super.cause});
}

final class NotFoundFailure extends AppFailure {
  const NotFoundFailure([
    super.message = 'Contact not found.',
    Object? cause,
  ]) : super(cause: cause);
}

final class StorageFailure extends AppFailure {
  const StorageFailure([
    super.message = 'Unable to access local storage.',
    Object? cause,
  ]) : super(cause: cause);
}

final class CancelledFailure extends AppFailure {
  const CancelledFailure([
    super.message = 'Request was cancelled.',
    Object? cause,
  ]) : super(cause: cause);
}

final class UnexpectedFailure extends AppFailure {
  const UnexpectedFailure([
    super.message = 'Something went wrong. Please try again.',
    Object? cause,
  ]) : super(cause: cause);
}
