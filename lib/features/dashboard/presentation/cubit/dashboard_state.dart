part of 'dashboard_cubit.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final DashboardStats stats;

  const DashboardLoaded({required this.stats});

  @override
  List<Object> get props => [stats];
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError({required this.message});

  @override
  List<Object> get props => [message];
}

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