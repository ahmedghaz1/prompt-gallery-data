import '../../../../core/models/product.dart';
import '../../../../core/models/order.dart';
import '../../../../core/models/customer.dart';
import '../../../../core/models/category.dart';
import '../entities/dashboard_stats.dart';
import '../repositories/dashboard_repository.dart';

class GetDashboardStats {
  final DashboardRepository repository;

  GetDashboardStats(this.repository);

  Future<DashboardStats> call() async {
    return await repository.getDashboardStats();
  }
}