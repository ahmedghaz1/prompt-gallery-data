import '../../../../core/models/order.dart';
import '../repositories/orders_repository.dart';

class AddOrder {
  final OrdersRepository repository;

  AddOrder(this.repository);

  Future<void> call(Order order) async {
    return await repository.addOrder(order);
  }
}