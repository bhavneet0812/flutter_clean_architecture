/// API request model
class ApiRequest {
  final String method;
  final String endpoint;
  final Map<String, dynamic>? body;
  final Map<String, dynamic>? queryParameters;

  ApiRequest({
    required this.method,
    required this.endpoint,
    this.body,
    this.queryParameters,
  });
}
