/// Error mapper for converting exceptions to user-friendly messages
class ErrorMapper {
  static String mapErrorToMessage(dynamic error) {
    if (error is String) {
      return error;
    } else if (error is Exception) {
      return error.toString();
    }
    return 'An unexpected error occurred';
  }

  static String mapErrorCode(String code) {
    const errorMessages = {
      'SERVER_ERROR': 'Server error occurred',
      'NETWORK_ERROR': 'Network connection failed',
      'CACHE_ERROR': 'Failed to cache data',
      'AUTH_ERROR': 'Authentication failed',
      'VALIDATION_ERROR': 'Invalid input',
      'NOT_FOUND': 'Resource not found',
      '401': 'Unauthorized access',
      '403': 'Access forbidden',
      '404': 'Not found',
      '500': 'Server error',
      'timeout': 'Request timeout',
      'connection_refused': 'Connection refused',
    };

    return errorMessages[code] ?? 'An error occurred';
  }
}
