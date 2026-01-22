/// Storage keys for local data persistence
class StorageKeys {
  // Auth
  static const String authToken = 'auth_token';
  static const String refreshToken = 'refresh_token';
  static const String userId = 'user_id';
  static const String userEmail = 'user_email';

  // User
  static const String userData = 'user_data';
  static const String userPreferences = 'user_preferences';

  // App
  static const String appTheme = 'app_theme';
  static const String appLanguage = 'app_language';
  static const String lastSyncTime = 'last_sync_time';

  // Cache
  static const String cachedOrders = 'cached_orders';
  static const String cachedUsers = 'cached_users';
}
