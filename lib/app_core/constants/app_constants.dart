/// Application-wide constants
class AppConstants {
  // HTTP Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Pagination
  static const int pageSize = 20;
  static const int maxPages = 1000;

  // Animations
  static const Duration shortAnimationDuration = Duration(milliseconds: 300);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 500);
  static const Duration longAnimationDuration = Duration(milliseconds: 1000);

  // Cache
  static const Duration cacheExpireTime = Duration(hours: 24);
}
