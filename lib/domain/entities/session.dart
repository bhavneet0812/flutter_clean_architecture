import 'package:equatable/equatable.dart';

/// Session entity
class Session extends Equatable {
  final String token;
  final String refreshToken;
  final DateTime expiresAt;

  const Session({
    required this.token,
    required this.refreshToken,
    required this.expiresAt,
  });

  bool get isExpired => DateTime.now().isAfter(expiresAt);

  @override
  List<Object?> get props => [token, refreshToken, expiresAt];
}
