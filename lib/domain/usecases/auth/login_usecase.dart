import '../../../app_core/error/result.dart';
import '../../entities/session.dart';
import '../../repositories/auth_repository.dart';

/// Login use case
class LoginUseCase {
  const LoginUseCase(this.authRepository);

  final AuthRepository authRepository;

  Future<Result<Session>> call(String email, String password) async =>
      authRepository.login(email, password);
}
