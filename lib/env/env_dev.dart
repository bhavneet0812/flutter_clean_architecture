import 'env.dart';

/// Development environment configuration
class EnvDev implements Env {
  @override
  String get apiBaseUrl => 'https://dev-api.example.com';

  @override
  String get apiKey => 'dev_api_key_xxx';

  @override
  bool get enableLogging => true;

  @override
  String get flavor => 'dev';
}
