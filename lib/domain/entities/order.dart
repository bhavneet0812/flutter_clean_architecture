import 'package:equatable/equatable.dart';

/// Order entity
class Order extends Equatable {
  const Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
    this.deliveryDate,
  });

  final String id;
  final String userId;
  final List<OrderItem> items;
  final double totalAmount;
  final OrderStatus status;
  final DateTime createdAt;
  final DateTime? deliveryDate;

  @override
  List<Object?> get props => [
        id,
        userId,
        items,
        totalAmount,
        status,
        createdAt,
        deliveryDate,
      ];
}

enum OrderStatus { pending, confirmed, shipped, delivered, cancelled }

class OrderItem extends Equatable {
  const OrderItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
  });

  final String productId;
  final String productName;
  final int quantity;
  final double price;

  @override
  List<Object?> get props => [productId, productName, quantity, price];
}
