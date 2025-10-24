import 'package:equatable/equatable.dart';

import '../../../../core/models/product.dart';
import '../../../../core/models/order.dart';

class DashboardStats extends Equatable {
  final int totalProducts;
  final int totalOrders;
  final int todayOrders;
  final double totalSales;
  final double todaySales;
  final int totalCustomers;
  final int lowStockProducts;
  final int totalCategories;
  final List<Order> recentOrders;
  final List<Product> lowStockProductsList;
  final Map<String, double> salesByMonth;

  const DashboardStats({
    required this.totalProducts,
    required this.totalOrders,
    required this.todayOrders,
    required this.totalSales,
    required this.todaySales,
    required this.totalCustomers,
    required this.lowStockProducts,
    required this.totalCategories,
    required this.recentOrders,
    required this.lowStockProductsList,
    required this.salesByMonth,
  });

  @override
  List<Object> get props => [
    totalProducts,
    totalOrders,
    todayOrders,
    totalSales,
    todaySales,
    totalCustomers,
    lowStockProducts,
    totalCategories,
    recentOrders,
    lowStockProductsList,
    salesByMonth,
  ];
}