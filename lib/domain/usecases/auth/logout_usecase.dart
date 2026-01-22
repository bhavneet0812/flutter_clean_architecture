import '../../../app_core/error/result.dart';
import '../../repositories/auth_repository.dart';

/// Logout use case
class LogoutUseCase {
  const LogoutUseCase(this.authRepository);

  final AuthRepository authRepository;

  Future<Result<void>> call() async => authRepository.logout();
}
