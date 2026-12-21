/// Central configuration constants for networking, pagination, search, and sync.
abstract final class AppConstants {
  static const String baseUrl = 'https://dummyjson.com';
  static const String usersEndpoint = '/users';
  static const String usersSearchEndpoint = '/users/search';
  static const String addUserEndpoint = '/users/add';

  static const int pageSize = 20;
  static const double paginationScrollThreshold = 200;

  static const Duration searchDebounceDuration = Duration(milliseconds: 350);

  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 15);
  static const Duration sendTimeout = Duration(seconds: 10);

  static const Duration syncBaseBackoff = Duration(seconds: 2);
  static const Duration syncMaxBackoff = Duration(seconds: 60);
  static const int syncMaxAttempts = 5;

  static const String themeModePrefsKey = 'theme_mode';
}
