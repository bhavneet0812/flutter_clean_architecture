import '../../app_core/error/result.dart';
import '../entities/user.dart';

/// User repository interface
abstract class UserRepository {
  Future<Result<User>> getProfile();
  Future<Result<User>> updateProfile(User user);
  Future<Result<void>> logout();
}
