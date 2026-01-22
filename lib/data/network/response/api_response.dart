/// API response model
class ApiResponse<T> {
  final T? data;
  final bool success;
  final String? message;
  final int statusCode;

  ApiResponse({
    this.data,
    required this.success,
    this.message,
    required this.statusCode,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic) fromJsonT,
  ) {
    return ApiResponse(
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      success: json['success'] as bool? ?? false,
      message: json['message'] as String?,
      statusCode: json['statusCode'] as int? ?? 0,
    );
  }
}
