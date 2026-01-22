import 'package:equatable/equatable.dart';

/// User entity
class User extends Equatable {
  const User({
    required this.id,
    required this.email,
    required this.name,
    required this.createdAt,
    this.profileImage,
    this.phoneNumber,
  });

  final String id;
  final String email;
  final String name;
  final String? profileImage;
  final String? phoneNumber;
  final DateTime createdAt;

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        profileImage,
        phoneNumber,
        createdAt,
      ];
}
