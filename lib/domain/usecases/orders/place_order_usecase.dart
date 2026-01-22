import '../../../app_core/error/result.dart';
import '../../entities/order.dart';
import '../../repositories/orders_repository.dart';

/// Place order use case
class PlaceOrderUseCase {
  const PlaceOrderUseCase(this.ordersRepository);

  final OrdersRepository ordersRepository;

  Future<Result<Order>> call(Order order) =>
      ordersRepository.createOrder(order);
}
