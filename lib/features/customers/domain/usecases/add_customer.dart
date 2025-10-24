import '../../../../core/models/customer.dart';
import '../repositories/customers_repository.dart';

class AddCustomer {
  final CustomersRepository repository;

  AddCustomer(this.repository);

  Future<void> call(Customer customer) async {
    return await repository.addCustomer(customer);
  }
}