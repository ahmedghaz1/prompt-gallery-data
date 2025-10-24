import '../../../../core/models/product.dart';
import '../repositories/products_repository.dart';

class SearchProducts {
  final ProductsRepository repository;

  SearchProducts(this.repository);

  Future<List<Product>> call(String query) async {
    return await repository.searchProducts(query);
  }
}