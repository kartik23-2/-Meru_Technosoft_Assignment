import 'package:dio/dio.dart';

import '../../domain/entities/app_failure.dart';
import '../config/app_constants.dart';

/// Creates a preconfigured [Dio] instance with strict timeouts.
Dio createDioClient({String baseUrl = AppConstants.baseUrl}) {
  return Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: AppConstants.connectTimeout,
      receiveTimeout: AppConstants.receiveTimeout,
      sendTimeout: AppConstants.sendTimeout,
      headers: const {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );
}

/// Converts a [DioException] into a domain-level [AppFailure].
AppFailure mapDioExceptionToFailure(DioException error) {
  switch (error.type) {
    case DioExceptionType.cancel:
      return CancelledFailure('Request cancelled.', error);
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return TimeoutFailure('The request timed out. Please try again.', error);
    case DioExceptionType.connectionError:
      return NoConnectionFailure(
        'No internet connection. Please check your network.',
        error,
      );
    case DioExceptionType.badCertificate:
      return ServerFailure('Secure connection failed.', cause: error);
    case DioExceptionType.badResponse:
      final statusCode = error.response?.statusCode;
      final serverMessage = _extractMessage(error.response?.data);
      return ServerFailure(
        serverMessage ??
            (statusCode != null
                ? 'Server returned an error ($statusCode).'
                : 'Server returned an unexpected error.'),
        statusCode: statusCode,
        cause: error,
      );
    case DioExceptionType.unknown:
      return UnexpectedFailure(
        'Network request failed. Please try again.',
        error,
      );
  }
}

String? _extractMessage(Object? data) {
  if (data is Map<String, dynamic>) {
    final message = data['message'];
    if (message is String && message.trim().isNotEmpty) {
      return message.trim();
    }
  }
  return null;
}
