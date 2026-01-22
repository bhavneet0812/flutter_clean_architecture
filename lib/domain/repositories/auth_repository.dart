import '../../app_core/error/result.dart';
import '../entities/session.dart';

/// Auth repository interface
abstract class AuthRepository {
  Future<Result<Session>> login(String email, String password);
  Future<Result<void>> logout();
  Future<Result<Session>> refreshToken();
}
