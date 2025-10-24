import '../../../../core/models/customer.dart';

abstract class CustomersRepository {
  Future<List<Customer>> getCustomers();
  Future<Customer> getCustomerById(String id);
  Future<void> addCustomer(Customer customer);
  Future<void> updateCustomer(Customer customer);
  Future<void> deleteCustomer(String id);
  Future<List<Customer>> searchCustomers(String query);
  Future<List<Customer>> getVipCustomers();
}