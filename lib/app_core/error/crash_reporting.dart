import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'app_exception.dart';

/// Crash reporting service for error tracking
class CrashReporting {
  static final FirebaseCrashlytics _crashlytics = FirebaseCrashlytics.instance;

  static Future<void> initialize() async {
    // Disable collection for debug builds
    await _crashlytics.setCrashlyticsCollectionEnabled(true);
  }

  static void recordException(
    dynamic exception, {
    StackTrace? stackTrace,
    String? reason,
  }) {
    _crashlytics.recordError(
      exception,
      stackTrace,
      reason: reason,
      fatal: false,
    );
  }

  static void recordAppException(AppException exception) {
    _crashlytics.recordError(
      exception.originalException ?? exception,
      exception.stackTrace,
      reason: exception.message,
      fatal: false,
    );
  }

  static void setUserIdentifier(String userId) {
    _crashlytics.setUserIdentifier(userId);
  }

  static void setCustomKey(String key, dynamic value) {
    _crashlytics.setCustomKey(key, value);
  }

  static Future<void> sendCustomReport(
    String title,
    String message, {
    Map<String, dynamic>? metadata,
  }) async {
    await _crashlytics.recordError(
      Exception(message),
      null,
      reason: title,
      fatal: false,
    );

    if (metadata != null) {
      metadata.forEach((key, value) {
        _crashlytics.setCustomKey(key, value);
      });
    }
  }
}
