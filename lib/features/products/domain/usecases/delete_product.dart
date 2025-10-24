import '../repositories/products_repository.dart';

class DeleteProduct {
  final ProductsRepository repository;

  DeleteProduct(this.repository);

  Future<void> call(String productId) async {
    return await repository.deleteProduct(productId);
  }
}