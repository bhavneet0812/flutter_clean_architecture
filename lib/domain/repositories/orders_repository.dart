import '../../app_core/error/result.dart';
import '../entities/order.dart';

/// Orders repository interface
abstract class OrdersRepository {
  Future<Result<List<Order>>> getOrders({int page = 1, int pageSize = 20});
  Future<Result<Order>> getOrderDetail(String orderId);
  Future<Result<Order>> createOrder(Order order);
  Future<Result<void>> cancelOrder(String orderId);
}
