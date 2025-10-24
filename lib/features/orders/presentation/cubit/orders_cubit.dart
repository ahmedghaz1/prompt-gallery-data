import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/models/order.dart';
import '../../domain/usecases/get_orders.dart';
import '../../domain/usecases/add_order.dart';
import '../../domain/usecases/update_order.dart';
import '../../domain/usecases/delete_order.dart';

part 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  final GetOrders getOrders;
  final AddOrder addOrder;
  final UpdateOrder updateOrder;
  final DeleteOrder deleteOrder;

  OrdersCubit({
    required this.getOrders,
    required this.addOrder,
    required this.updateOrder,
    required this.deleteOrder,
  }) : super(OrdersInitial());

  Future<void> getOrders() async {
    emit(OrdersLoading());
    
    try {
      final orders = await getOrders();
      emit(OrdersLoaded(orders: orders));
    } catch (e) {
      emit(OrdersError(message: e.toString()));
    }
  }

  Future<void> addOrder(Order order) async {
    try {
      await addOrder(order);
      getOrders(); // Refresh the list
    } catch (e) {
      emit(OrdersError(message: e.toString()));
    }
  }

  Future<void> updateOrder(Order order) async {
    try {
      await updateOrder(order);
      getOrders(); // Refresh the list
    } catch (e) {
      emit(OrdersError(message: e.toString()));
    }
  }

  Future<void> deleteOrder(String orderId) async {
    try {
      await deleteOrder(orderId);
      getOrders(); // Refresh the list
    } catch (e) {
      emit(OrdersError(message: e.toString()));
    }
  }
}