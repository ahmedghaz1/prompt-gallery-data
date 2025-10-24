import '../../../../core/models/customer.dart';
import '../../domain/repositories/customers_repository.dart';
import '../datasources/customers_local_datasource.dart';

class CustomersRepositoryImpl implements CustomersRepository {
  final CustomersLocalDataSource localDataSource;

  CustomersRepositoryImpl(this.localDataSource);

  @override
  Future<List<Customer>> getCustomers() async {
    return await localDataSource.getCustomers();
  }

  @override
  Future<Customer> getCustomerById(String id) async {
    return await localDataSource.getCustomerById(id);
  }

  @override
  Future<void> addCustomer(Customer customer) async {
    return await localDataSource.addCustomer(customer);
  }

  @override
  Future<void> updateCustomer(Customer customer) async {
    return await localDataSource.updateCustomer(customer);
  }

  @override
  Future<void> deleteCustomer(String id) async {
    return await localDataSource.deleteCustomer(id);
  }

  @override
  Future<List<Customer>> searchCustomers(String query) async {
    return await localDataSource.searchCustomers(query);
  }

  @override
  Future<List<Customer>> getVipCustomers() async {
    return await localDataSource.getVipCustomers();
  }
}