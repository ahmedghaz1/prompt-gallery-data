import '../../../../core/models/customer.dart';
import '../repositories/customers_repository.dart';

class UpdateCustomer {
  final CustomersRepository repository;

  UpdateCustomer(this.repository);

  Future<void> call(Customer customer) async {
    return await repository.updateCustomer(customer);
  }
}