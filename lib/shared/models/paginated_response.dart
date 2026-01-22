/// Paginated response model
class PaginatedResponse<T> {
  PaginatedResponse({
    required this.data,
    required this.currentPage,
    required this.totalPages,
    required this.pageSize,
    required this.totalCount,
    this.hasNextPage = false,
    this.hasPreviousPage = false,
  });

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic) fromJsonT,
  ) =>
      PaginatedResponse(
        data: List<T>.from((json['data'] as List).map((x) => fromJsonT(x))),
        currentPage: json['currentPage'] as int,
        totalPages: json['totalPages'] as int,
        pageSize: json['pageSize'] as int,
        totalCount: json['totalCount'] as int,
        hasNextPage: json['hasNextPage'] as bool? ?? false,
        hasPreviousPage: json['hasPreviousPage'] as bool? ?? false,
      );

  final List<T> data;
  final int currentPage;
  final int totalPages;
  final int pageSize;
  final int totalCount;
  final bool hasNextPage;
  final bool hasPreviousPage;
}
