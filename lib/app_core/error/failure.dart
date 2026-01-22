import 'app_exception.dart';

/// Failure class for representing errors at domain level
class Failure {
  final String message;
  final String code;

  Failure({required this.message, required this.code});

  factory Failure.fromException(AppException exception) {
    return Failure(message: exception.message, code: exception.code);
  }

  @override
  String toString() => message;
}

/// Specific failure types
class ServerFailure extends Failure {
  final int? statusCode;

  ServerFailure({required String message, this.statusCode})
    : super(message: message, code: 'SERVER_ERROR');
}

class NetworkFailure extends Failure {
  NetworkFailure({String message = 'Network error occurred'})
    : super(message: message, code: 'NETWORK_ERROR');
}

class CacheFailure extends Failure {
  CacheFailure({String message = 'Cache error occurred'})
    : super(message: message, code: 'CACHE_ERROR');
}

class AuthenticationFailure extends Failure {
  AuthenticationFailure({String message = 'Authentication failed'})
    : super(message: message, code: 'AUTH_ERROR');
}

class ValidationFailure extends Failure {
  ValidationFailure({String message = 'Validation failed'})
    : super(message: message, code: 'VALIDATION_ERROR');
}

class NotFoundFailure extends Failure {
  NotFoundFailure({String message = 'Resource not found'})
    : super(message: message, code: 'NOT_FOUND');
}
