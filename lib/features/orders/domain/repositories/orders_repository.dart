import '../../../../core/models/order.dart';

abstract class OrdersRepository {
  Future<List<Order>> getOrders();
  Future<Order> getOrderById(String id);
  Future<void> addOrder(Order order);
  Future<void> updateOrder(Order order);
  Future<void> deleteOrder(String id);
  Future<List<Order>> getOrdersByStatus(OrderStatus status);
  Future<List<Order>> getOrdersByCustomer(String customerId);
  Future<List<Order>> getOrdersByDateRange(DateTime startDate, DateTime endDate);
}