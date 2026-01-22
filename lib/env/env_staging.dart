import 'env.dart';

/// Staging environment configuration
class EnvStaging implements Env {
  @override
  String get apiBaseUrl => 'https://staging-api.example.com';

  @override
  String get apiKey => 'staging_api_key_xxx';

  @override
  bool get enableLogging => true;

  @override
  String get flavor => 'staging';
}
