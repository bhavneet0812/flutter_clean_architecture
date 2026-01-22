import 'package:equatable/equatable.dart';

/// Money value object
class Money extends Equatable {
  final double amount;
  final String currency;

  const Money({required this.amount, this.currency = 'INR'});

  String get formatted => '$currency ${amount.toStringAsFixed(2)}';

  @override
  List<Object?> get props => [amount, currency];
}
