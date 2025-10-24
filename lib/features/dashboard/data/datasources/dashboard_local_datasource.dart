import '../entities/dashboard_stats.dart';
import '../../../../core/models/product.dart';
import '../../../../core/models/order.dart';
import '../../../../core/models/customer.dart';
import '../../../../core/models/category.dart';

abstract class DashboardLocalDataSource {
  Future<DashboardStats> getDashboardStats();
}

class DashboardLocalDataSourceImpl implements DashboardLocalDataSource {
  @override
  Future<DashboardStats> getDashboardStats() async {
    // Mock data - in real app, this would fetch from database
    await Future.delayed(const Duration(milliseconds: 500));
    
    return DashboardStats(
      totalProducts: 150,
      totalOrders: 89,
      todayOrders: 12,
      totalSales: 1250000.0,
      todaySales: 45000.0,
      totalCustomers: 45,
      lowStockProducts: 8,
      totalCategories: 12,
      recentOrders: _getMockRecentOrders(),
      lowStockProductsList: _getMockLowStockProducts(),
      salesByMonth: _getMockSalesByMonth(),
    );
  }

  List<Order> _getMockRecentOrders() {
    // Mock recent orders data
    return [];
  }

  List<Product> _getMockLowStockProducts() {
    // Mock low stock products data
    return [];
  }

  Map<String, double> _getMockSalesByMonth() {
    return {
      'يناير': 120000.0,
      'فبراير': 135000.0,
      'مارس': 150000.0,
      'أبريل': 140000.0,
      'مايو': 160000.0,
      'يونيو': 175000.0,
    };
  }
}