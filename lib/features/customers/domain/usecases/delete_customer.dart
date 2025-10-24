import '../repositories/customers_repository.dart';

class DeleteCustomer {
  final CustomersRepository repository;

  DeleteCustomer(this.repository);

  Future<void> call(String customerId) async {
    return await repository.deleteCustomer(customerId);
  }
}