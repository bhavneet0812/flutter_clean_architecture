import 'package:equatable/equatable.dart';

/// UI state for managing async operations
class UiState<T> extends Equatable {
  const UiState({
    this.data,
    this.isLoading = false,
    this.error,
    this.isEmpty = false,
  });

  final T? data;
  final bool isLoading;
  final String? error;
  final bool isEmpty;

  /// Create an initial state
  static UiState<T> initialState<T>() => const UiState(isLoading: false);

  /// Create a loading state
  static UiState<T> loadingState<T>() => const UiState(isLoading: true);

  /// Create a success state
  static UiState<T> successState<T>(T data) =>
      UiState(data: data, isLoading: false);

  /// Create an error state
  static UiState<T> errorState<T>(String message) =>
      UiState(error: message, isLoading: false);

  /// Create an empty state
  static UiState<T> empty<T>() => const UiState(isEmpty: true);

  @override
  List<Object?> get props => [data, isLoading, error, isEmpty];

  /// Copy with new values
  UiState<T> copyWith({
    T? data,
    bool? isLoading,
    String? error,
    bool? isEmpty,
  }) =>
      UiState(
        data: data ?? this.data,
        isLoading: isLoading ?? this.isLoading,
        error: error ?? this.error,
        isEmpty: isEmpty ?? this.isEmpty,
      );
}
