import 'package:hive/hive.dart';

import '../../../../core/models/order.dart';
import '../../../../core/constants/app_constants.dart';

abstract class OrdersLocalDataSource {
  Future<List<Order>> getOrders();
  Future<Order> getOrderById(String id);
  Future<void> addOrder(Order order);
  Future<void> updateOrder(Order order);
  Future<void> deleteOrder(String id);
  Future<List<Order>> getOrdersByStatus(OrderStatus status);
  Future<List<Order>> getOrdersByCustomer(String customerId);
  Future<List<Order>> getOrdersByDateRange(DateTime startDate, DateTime endDate);
}

class OrdersLocalDataSourceImpl implements OrdersLocalDataSource {
  final Box<Order> ordersBox;

  OrdersLocalDataSourceImpl(this.ordersBox);

  @override
  Future<List<Order>> getOrders() async {
    return ordersBox.values.toList();
  }

  @override
  Future<Order> getOrderById(String id) async {
    final order = ordersBox.get(id);
    if (order == null) {
      throw Exception('Order not found');
    }
    return order;
  }

  @override
  Future<void> addOrder(Order order) async {
    await ordersBox.put(order.id, order);
  }

  @override
  Future<void> updateOrder(Order order) async {
    await ordersBox.put(order.id, order);
  }

  @override
  Future<void> deleteOrder(String id) async {
    await ordersBox.delete(id);
  }

  @override
  Future<List<Order>> getOrdersByStatus(OrderStatus status) async {
    final allOrders = ordersBox.values.toList();
    return allOrders.where((order) => order.status == status).toList();
  }

  @override
  Future<List<Order>> getOrdersByCustomer(String customerId) async {
    final allOrders = ordersBox.values.toList();
    return allOrders.where((order) => order.customerId == customerId).toList();
  }

  @override
  Future<List<Order>> getOrdersByDateRange(DateTime startDate, DateTime endDate) async {
    final allOrders = ordersBox.values.toList();
    return allOrders.where((order) {
      return order.createdAt.isAfter(startDate) && order.createdAt.isBefore(endDate);
    }).toList();
  }
}