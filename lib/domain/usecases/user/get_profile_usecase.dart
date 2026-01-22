import 'package:dartz/dartz.dart';

import '../../../app_core/error/result.dart';
import '../../repositories/auth_repository.dart';

/// Refresh token use case
class RefreshTokenUseCase {
  const RefreshTokenUseCase(this.authRepository);

  final AuthRepository authRepository;

  Future<Result<void>> call() async =>
      authRepository.refreshToken().then((_) => const Right(null));
}
