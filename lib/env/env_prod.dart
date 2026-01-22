import 'env.dart';

/// Production environment configuration
class EnvProd implements Env {
  @override
  String get apiBaseUrl => 'https://api.example.com';

  @override
  String get apiKey => 'prod_api_key_xxx';

  @override
  bool get enableLogging => false;

  @override
  String get flavor => 'prod';
}
