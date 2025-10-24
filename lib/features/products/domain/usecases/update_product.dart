import '../../../../core/models/product.dart';
import '../repositories/products_repository.dart';

class UpdateProduct {
  final ProductsRepository repository;

  UpdateProduct(this.repository);

  Future<void> call(Product product) async {
    return await repository.updateProduct(product);
  }
}