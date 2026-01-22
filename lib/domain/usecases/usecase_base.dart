import '../../app_core/error/result.dart';

/// Use case base class
abstract class UseCase<Type, Params> {
  Future<Result<Type>> call(Params params);
}

/// Use case with no parameters
abstract class UseCaseNoParams<Type> {
  Future<Result<Type>> call();
}

/// No params for use cases that don't require parameters
class NoParams {
  @override
  bool operator ==(Object other) => identical(this, other) || other is NoParams;

  @override
  int get hashCode => runtimeType.hashCode;
}
