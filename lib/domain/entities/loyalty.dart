import 'package:equatable/equatable.dart';

/// Loyalty entity
class Loyalty extends Equatable {
  final String id;
  final String name;
  final String description;
  final List<LoyaltyTier> tiers;
  final int totalMembers;
  final double pointValue;
  final DateTime createdAt;

  const Loyalty({
    required this.id,
    required this.name,
    required this.description,
    required this.tiers,
    required this.totalMembers,
    required this.pointValue,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    tiers,
    totalMembers,
    pointValue,
    createdAt,
  ];
}

class LoyaltyTier extends Equatable {
  final String name;
  final int requiredPoints;
  final List<String> benefits;

  const LoyaltyTier({
    required this.name,
    required this.requiredPoints,
    required this.benefits,
  });

  @override
  List<Object?> get props => [name, requiredPoints, benefits];
}
