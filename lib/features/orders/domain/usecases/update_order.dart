import '../../../../core/models/order.dart';
import '../repositories/orders_repository.dart';

class UpdateOrder {
  final OrdersRepository repository;

  UpdateOrder(this.repository);

  Future<void> call(Order order) async {
    return await repository.updateOrder(order);
  }
}