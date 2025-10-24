import 'package:hive/hive.dart';

import '../../../../core/models/product.dart';
import '../../../../core/constants/app_constants.dart';

abstract class ProductsLocalDataSource {
  Future<List<Product>> getProducts();
  Future<Product> getProductById(String id);
  Future<void> addProduct(Product product);
  Future<void> updateProduct(Product product);
  Future<void> deleteProduct(String id);
  Future<List<Product>> searchProducts(String query);
  Future<List<Product>> getProductsByCategory(String categoryId);
  Future<List<Product>> getLowStockProducts();
}

class ProductsLocalDataSourceImpl implements ProductsLocalDataSource {
  final Box<Product> productsBox;

  ProductsLocalDataSourceImpl(this.productsBox);

  @override
  Future<List<Product>> getProducts() async {
    return productsBox.values.toList();
  }

  @override
  Future<Product> getProductById(String id) async {
    final product = productsBox.get(id);
    if (product == null) {
      throw Exception('Product not found');
    }
    return product;
  }

  @override
  Future<void> addProduct(Product product) async {
    await productsBox.put(product.id, product);
  }

  @override
  Future<void> updateProduct(Product product) async {
    await productsBox.put(product.id, product);
  }

  @override
  Future<void> deleteProduct(String id) async {
    await productsBox.delete(id);
  }

  @override
  Future<List<Product>> searchProducts(String query) async {
    final allProducts = productsBox.values.toList();
    return allProducts.where((product) {
      return product.name.toLowerCase().contains(query.toLowerCase()) ||
             product.description.toLowerCase().contains(query.toLowerCase()) ||
             product.categoryName.toLowerCase().contains(query.toLowerCase()) ||
             (product.barcode?.toLowerCase().contains(query.toLowerCase()) ?? false) ||
             (product.sku?.toLowerCase().contains(query.toLowerCase()) ?? false);
    }).toList();
  }

  @override
  Future<List<Product>> getProductsByCategory(String categoryId) async {
    final allProducts = productsBox.values.toList();
    return allProducts.where((product) => product.categoryId == categoryId).toList();
  }

  @override
  Future<List<Product>> getLowStockProducts() async {
    final allProducts = productsBox.values.toList();
    return allProducts.where((product) => product.isLowStock).toList();
  }
}