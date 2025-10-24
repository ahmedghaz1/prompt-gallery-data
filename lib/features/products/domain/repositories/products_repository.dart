import '../../../../core/models/product.dart';

abstract class ProductsRepository {
  Future<List<Product>> getProducts();
  Future<Product> getProductById(String id);
  Future<void> addProduct(Product product);
  Future<void> updateProduct(Product product);
  Future<void> deleteProduct(String id);
  Future<List<Product>> searchProducts(String query);
  Future<List<Product>> getProductsByCategory(String categoryId);
  Future<List<Product>> getLowStockProducts();
}