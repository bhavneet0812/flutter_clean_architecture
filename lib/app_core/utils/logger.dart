/// Logger utility for app-wide logging
class AppLogger {
  static const String _tag = '[AppLog]';

  void debug(String message, [Object? error, StackTrace? stackTrace]) {
    print('$_tag [DEBUG] $message');
    if (error != null) print('Error: $error');
    if (stackTrace != null) print('StackTrace: $stackTrace');
  }

  void info(String message) {
    print('$_tag [INFO] $message');
  }

  void warning(String message, [Object? error]) {
    print('$_tag [WARNING] $message');
    if (error != null) print('Error: $error');
  }

  void error(String message, [Object? error, StackTrace? stackTrace]) {
    print('$_tag [ERROR] $message');
    if (error != null) print('Error: $error');
    if (stackTrace != null) print('StackTrace: $stackTrace');
  }

  void verbose(String message) {
    print('$_tag [VERBOSE] $message');
  }
}
