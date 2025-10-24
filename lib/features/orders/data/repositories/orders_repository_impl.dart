import '../../../../core/models/order.dart';
import '../../domain/repositories/orders_repository.dart';
import '../datasources/orders_local_datasource.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  final OrdersLocalDataSource localDataSource;

  OrdersRepositoryImpl(this.localDataSource);

  @override
  Future<List<Order>> getOrders() async {
    return await localDataSource.getOrders();
  }

  @override
  Future<Order> getOrderById(String id) async {
    return await localDataSource.getOrderById(id);
  }

  @override
  Future<void> addOrder(Order order) async {
    return await localDataSource.addOrder(order);
  }

  @override
  Future<void> updateOrder(Order order) async {
    return await localDataSource.updateOrder(order);
  }

  @override
  Future<void> deleteOrder(String id) async {
    return await localDataSource.deleteOrder(id);
  }

  @override
  Future<List<Order>> getOrdersByStatus(OrderStatus status) async {
    return await localDataSource.getOrdersByStatus(status);
  }

  @override
  Future<List<Order>> getOrdersByCustomer(String customerId) async {
    return await localDataSource.getOrdersByCustomer(customerId);
  }

  @override
  Future<List<Order>> getOrdersByDateRange(DateTime startDate, DateTime endDate) async {
    return await localDataSource.getOrdersByDateRange(startDate, endDate);
  }
}