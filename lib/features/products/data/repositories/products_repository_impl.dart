import '../../../../core/models/product.dart';
import '../../domain/repositories/products_repository.dart';
import '../datasources/products_local_datasource.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsLocalDataSource localDataSource;

  ProductsRepositoryImpl(this.localDataSource);

  @override
  Future<List<Product>> getProducts() async {
    return await localDataSource.getProducts();
  }

  @override
  Future<Product> getProductById(String id) async {
    return await localDataSource.getProductById(id);
  }

  @override
  Future<void> addProduct(Product product) async {
    return await localDataSource.addProduct(product);
  }

  @override
  Future<void> updateProduct(Product product) async {
    return await localDataSource.updateProduct(product);
  }

  @override
  Future<void> deleteProduct(String id) async {
    return await localDataSource.deleteProduct(id);
  }

  @override
  Future<List<Product>> searchProducts(String query) async {
    return await localDataSource.searchProducts(query);
  }

  @override
  Future<List<Product>> getProductsByCategory(String categoryId) async {
    return await localDataSource.getProductsByCategory(categoryId);
  }

  @override
  Future<List<Product>> getLowStockProducts() async {
    return await localDataSource.getLowStockProducts();
  }
}