import '../../../app_core/error/result.dart';
import '../../entities/order.dart';
import '../../repositories/orders_repository.dart';

/// Get orders use case
class GetOrdersUseCase {
  const GetOrdersUseCase(this.ordersRepository);

  final OrdersRepository ordersRepository;

  Future<Result<List<Order>>> call({int page = 1, int pageSize = 20}) =>
      ordersRepository.getOrders(page: page, pageSize: pageSize);
}
