/// Application-specific exception
class AppException implements Exception {
  final String message;
  final String code;
  final dynamic originalException;
  final StackTrace? stackTrace;

  AppException({
    required this.message,
    this.code = 'APP_ERROR',
    this.originalException,
    this.stackTrace,
  });

  @override
  String toString() => message;
}

/// Server/Network exception
class ServerException extends AppException {
  final int? statusCode;

  ServerException({
    required String message,
    this.statusCode,
    dynamic originalException,
    StackTrace? stackTrace,
  }) : super(
         message: message,
         code: 'SERVER_ERROR',
         originalException: originalException,
         stackTrace: stackTrace,
       );
}

/// Cache exception
class CacheException extends AppException {
  CacheException({
    required String message,
    dynamic originalException,
    StackTrace? stackTrace,
  }) : super(
         message: message,
         code: 'CACHE_ERROR',
         originalException: originalException,
         stackTrace: stackTrace,
       );
}

/// Connection exception
class ConnectionException extends AppException {
  ConnectionException({
    required String message,
    dynamic originalException,
    StackTrace? stackTrace,
  }) : super(
         message: message,
         code: 'CONNECTION_ERROR',
         originalException: originalException,
         stackTrace: stackTrace,
       );
}

/// Authentication exception
class AuthException extends AppException {
  AuthException({
    required String message,
    dynamic originalException,
    StackTrace? stackTrace,
  }) : super(
         message: message,
         code: 'AUTH_ERROR',
         originalException: originalException,
         stackTrace: stackTrace,
       );
}

/// Validation exception
class ValidationException extends AppException {
  ValidationException({
    required String message,
    dynamic originalException,
    StackTrace? stackTrace,
  }) : super(
         message: message,
         code: 'VALIDATION_ERROR',
         originalException: originalException,
         stackTrace: stackTrace,
       );
}
