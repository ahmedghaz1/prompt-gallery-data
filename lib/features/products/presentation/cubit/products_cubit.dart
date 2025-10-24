import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/models/product.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/add_product.dart';
import '../../domain/usecases/update_product.dart';
import '../../domain/usecases/delete_product.dart';
import '../../domain/usecases/search_products.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final GetProducts getProducts;
  final AddProduct addProduct;
  final UpdateProduct updateProduct;
  final DeleteProduct deleteProduct;
  final SearchProducts searchProducts;

  ProductsCubit({
    required this.getProducts,
    required this.addProduct,
    required this.updateProduct,
    required this.deleteProduct,
    required this.searchProducts,
  }) : super(ProductsInitial());

  Future<void> getProducts() async {
    emit(ProductsLoading());
    
    try {
      final products = await getProducts();
      emit(ProductsLoaded(products: products));
    } catch (e) {
      emit(ProductsError(message: e.toString()));
    }
  }

  Future<void> addProduct(Product product) async {
    try {
      await addProduct(product);
      getProducts(); // Refresh the list
    } catch (e) {
      emit(ProductsError(message: e.toString()));
    }
  }

  Future<void> updateProduct(Product product) async {
    try {
      await updateProduct(product);
      getProducts(); // Refresh the list
    } catch (e) {
      emit(ProductsError(message: e.toString()));
    }
  }

  Future<void> deleteProduct(String productId) async {
    try {
      await deleteProduct(productId);
      getProducts(); // Refresh the list
    } catch (e) {
      emit(ProductsError(message: e.toString()));
    }
  }

  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      getProducts();
      return;
    }

    emit(ProductsLoading());
    
    try {
      final products = await searchProducts(query);
      emit(ProductsLoaded(products: products));
    } catch (e) {
      emit(ProductsError(message: e.toString()));
    }
  }
}