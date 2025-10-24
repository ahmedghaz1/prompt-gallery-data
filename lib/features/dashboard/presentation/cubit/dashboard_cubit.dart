import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/models/product.dart';
import '../../../../core/models/order.dart';
import '../../../../core/models/customer.dart';
import '../../../../core/models/category.dart';
import '../../domain/usecases/get_dashboard_stats.dart';

part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final GetDashboardStats getDashboardStats;

  DashboardCubit({
    required this.getDashboardStats,
  }) : super(DashboardInitial());

  Future<void> loadDashboardStats() async {
    emit(DashboardLoading());
    
    try {
      final stats = await getDashboardStats();
      emit(DashboardLoaded(stats: stats));
    } catch (e) {
      emit(DashboardError(message: e.toString()));
    }
  }
}