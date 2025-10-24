import '../repositories/orders_repository.dart';

class DeleteOrder {
  final OrdersRepository repository;

  DeleteOrder(this.repository);

  Future<void> call(String orderId) async {
    return await repository.deleteOrder(orderId);
  }
}