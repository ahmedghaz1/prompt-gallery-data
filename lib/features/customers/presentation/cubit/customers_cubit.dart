import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/models/customer.dart';
import '../../domain/usecases/get_customers.dart';
import '../../domain/usecases/add_customer.dart';
import '../../domain/usecases/update_customer.dart';
import '../../domain/usecases/delete_customer.dart';

part 'customers_state.dart';

class CustomersCubit extends Cubit<CustomersState> {
  final GetCustomers getCustomers;
  final AddCustomer addCustomer;
  final UpdateCustomer updateCustomer;
  final DeleteCustomer deleteCustomer;

  CustomersCubit({
    required this.getCustomers,
    required this.addCustomer,
    required this.updateCustomer,
    required this.deleteCustomer,
  }) : super(CustomersInitial());

  Future<void> getCustomers() async {
    emit(CustomersLoading());
    
    try {
      final customers = await getCustomers();
      emit(CustomersLoaded(customers: customers));
    } catch (e) {
      emit(CustomersError(message: e.toString()));
    }
  }

  Future<void> addCustomer(Customer customer) async {
    try {
      await addCustomer(customer);
      getCustomers(); // Refresh the list
    } catch (e) {
      emit(CustomersError(message: e.toString()));
    }
  }

  Future<void> updateCustomer(Customer customer) async {
    try {
      await updateCustomer(customer);
      getCustomers(); // Refresh the list
    } catch (e) {
      emit(CustomersError(message: e.toString()));
    }
  }

  Future<void> deleteCustomer(String customerId) async {
    try {
      await deleteCustomer(customerId);
      getCustomers(); // Refresh the list
    } catch (e) {
      emit(CustomersError(message: e.toString()));
    }
  }
}