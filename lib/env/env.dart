/// Base environment configuration interface
abstract class Env {
  String get apiBaseUrl;
  String get apiKey;
  bool get enableLogging;
  String get flavor;
}
