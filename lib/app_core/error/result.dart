import 'package:dartz/dartz.dart';
import 'failure.dart';

/// Type alias for result that contains either Failure or Success
typedef Result<T> = Either<Failure, T>;

/// Result wrapper with success/failure handling
abstract class ResultValue<T> {
  R fold<R>(R Function(Failure failure) ifLeft, R Function(T success) ifRight);
}

/// Success result
class Success<T> extends ResultValue<T> {
  final T value;

  Success(this.value);

  @override
  R fold<R>(R Function(Failure failure) ifLeft, R Function(T success) ifRight) {
    return ifRight(value);
  }
}

/// Error result
class Error<T> extends ResultValue<T> {
  final Failure failure;

  Error(this.failure);

  @override
  R fold<R>(R Function(Failure failure) ifLeft, R Function(T success) ifRight) {
    return ifLeft(failure);
  }
}

/// Either extension for working with Either type
extension EitherExtensions<L, R> on Either<L, R> {
  bool get isRight => this is Right;

  bool get isLeft => this is Left;

  R? getOrNull() {
    return fold((_) => null, (r) => r);
  }

  L? getErrorOrNull() {
    return fold((l) => l, (_) => null);
  }
}
