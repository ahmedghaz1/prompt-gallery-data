import 'package:hive/hive.dart';

import '../../../../core/models/customer.dart';
import '../../../../core/constants/app_constants.dart';

abstract class CustomersLocalDataSource {
  Future<List<Customer>> getCustomers();
  Future<Customer> getCustomerById(String id);
  Future<void> addCustomer(Customer customer);
  Future<void> updateCustomer(Customer customer);
  Future<void> deleteCustomer(String id);
  Future<List<Customer>> searchCustomers(String query);
  Future<List<Customer>> getVipCustomers();
}

class CustomersLocalDataSourceImpl implements CustomersLocalDataSource {
  final Box<Customer> customersBox;

  CustomersLocalDataSourceImpl(this.customersBox);

  @override
  Future<List<Customer>> getCustomers() async {
    return customersBox.values.toList();
  }

  @override
  Future<Customer> getCustomerById(String id) async {
    final customer = customersBox.get(id);
    if (customer == null) {
      throw Exception('Customer not found');
    }
    return customer;
  }

  @override
  Future<void> addCustomer(Customer customer) async {
    await customersBox.put(customer.id, customer);
  }

  @override
  Future<void> updateCustomer(Customer customer) async {
    await customersBox.put(customer.id, customer);
  }

  @override
  Future<void> deleteCustomer(String id) async {
    await customersBox.delete(id);
  }

  @override
  Future<List<Customer>> searchCustomers(String query) async {
    final allCustomers = customersBox.values.toList();
    return allCustomers.where((customer) {
      return customer.name.toLowerCase().contains(query.toLowerCase()) ||
             customer.phone.toLowerCase().contains(query.toLowerCase()) ||
             (customer.email?.toLowerCase().contains(query.toLowerCase()) ?? false) ||
             (customer.companyName?.toLowerCase().contains(query.toLowerCase()) ?? false);
    }).toList();
  }

  @override
  Future<List<Customer>> getVipCustomers() async {
    final allCustomers = customersBox.values.toList();
    return allCustomers.where((customer) => customer.isVip).toList();
  }
}