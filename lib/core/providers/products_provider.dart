import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/database_service.dart';
import '../models/product.dart';

// Products State
class ProductsState {
  final List<Product> products;
  final bool isLoading;
  final String? error;
  final String searchQuery;
  final String? selectedCategoryId;
  final ProductSortType sortType;
  final bool sortAscending;

  const ProductsState({
    this.products = const [],
    this.isLoading = false,
    this.error,
    this.searchQuery = '',
    this.selectedCategoryId,
    this.sortType = ProductSortType.name,
    this.sortAscending = true,
  });

  ProductsState copyWith({
    List<Product>? products,
    bool? isLoading,
    String? error,
    String? searchQuery,
    String? selectedCategoryId,
    ProductSortType? sortType,
    bool? sortAscending,
  }) {
    return ProductsState(
      products: products ?? this.products,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      sortType: sortType ?? this.sortType,
      sortAscending: sortAscending ?? this.sortAscending,
    );
  }
}

enum ProductSortType {
  name,
  price,
  quantity,
  createdAt,
  updatedAt,
}

// Products Notifier
class ProductsNotifier extends StateNotifier<ProductsState> {
  ProductsNotifier() : super(const ProductsState()) {
    loadProducts();
  }

  Future<void> loadProducts() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final products = DatabaseService.getAllProducts();
      final filteredProducts = _filterAndSortProducts(products);
      
      state = state.copyWith(
        products: filteredProducts,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'فشل في تحميل المنتجات: $e',
      );
    }
  }

  Future<void> addProduct(Product product) async {
    try {
      await DatabaseService.addProduct(product);
      await loadProducts();
    } catch (e) {
      state = state.copyWith(error: 'فشل في إضافة المنتج: $e');
    }
  }

  Future<void> updateProduct(Product product) async {
    try {
      await DatabaseService.updateProduct(product);
      await loadProducts();
    } catch (e) {
      state = state.copyWith(error: 'فشل في تحديث المنتج: $e');
    }
  }

  Future<void> deleteProduct(String id) async {
    try {
      await DatabaseService.deleteProduct(id);
      await loadProducts();
    } catch (e) {
      state = state.copyWith(error: 'فشل في حذف المنتج: $e');
    }
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
    _applyFiltersAndSort();
  }

  void setSelectedCategory(String? categoryId) {
    state = state.copyWith(selectedCategoryId: categoryId);
    _applyFiltersAndSort();
  }

  void setSortType(ProductSortType sortType) {
    if (state.sortType == sortType) {
      // Toggle sort direction if same sort type
      state = state.copyWith(sortAscending: !state.sortAscending);
    } else {
      state = state.copyWith(sortType: sortType, sortAscending: true);
    }
    _applyFiltersAndSort();
  }

  void _applyFiltersAndSort() {
    final allProducts = DatabaseService.getAllProducts();
    final filteredProducts = _filterAndSortProducts(allProducts);
    state = state.copyWith(products: filteredProducts);
  }

  List<Product> _filterAndSortProducts(List<Product> products) {
    var filtered = products.where((product) => product.isActive).toList();

    // Apply search filter
    if (state.searchQuery.isNotEmpty) {
      final query = state.searchQuery.toLowerCase();
      filtered = filtered.where((product) {
        return product.name.toLowerCase().contains(query) ||
               product.description.toLowerCase().contains(query) ||
               (product.barcode?.toLowerCase().contains(query) ?? false) ||
               (product.tags?.any((tag) => tag.toLowerCase().contains(query)) ?? false);
      }).toList();
    }

    // Apply category filter
    if (state.selectedCategoryId != null) {
      filtered = filtered.where((product) => 
          product.categoryId == state.selectedCategoryId).toList();
    }

    // Apply sorting
    filtered.sort((a, b) {
      int comparison;
      switch (state.sortType) {
        case ProductSortType.name:
          comparison = a.name.compareTo(b.name);
          break;
        case ProductSortType.price:
          comparison = a.price.compareTo(b.price);
          break;
        case ProductSortType.quantity:
          comparison = a.quantity.compareTo(b.quantity);
          break;
        case ProductSortType.createdAt:
          comparison = a.createdAt.compareTo(b.createdAt);
          break;
        case ProductSortType.updatedAt:
          comparison = a.updatedAt.compareTo(b.updatedAt);
          break;
      }
      return state.sortAscending ? comparison : -comparison;
    });

    return filtered;
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Providers
final productsProvider = StateNotifierProvider<ProductsNotifier, ProductsState>(
  (ref) => ProductsNotifier(),
);

// Computed providers
final lowStockProductsProvider = Provider<List<Product>>((ref) {
  final products = ref.watch(productsProvider).products;
  return products.where((product) => product.isLowStock).toList();
});

final expiredProductsProvider = Provider<List<Product>>((ref) {
  final products = ref.watch(productsProvider).products;
  return products.where((product) => product.isExpired).toList();
});

final expiringSoonProductsProvider = Provider<List<Product>>((ref) {
  final products = ref.watch(productsProvider).products;
  return products.where((product) => product.isExpiringSoon).toList();
});

final totalProductsValueProvider = Provider<double>((ref) {
  final products = ref.watch(productsProvider).products;
  return products.fold(0.0, (sum, product) => sum + product.totalValue);
});

final productsByCategoryProvider = Provider.family<List<Product>, String>((ref, categoryId) {
  final products = ref.watch(productsProvider).products;
  return products.where((product) => product.categoryId == categoryId).toList();
});

final productByIdProvider = Provider.family<Product?, String>((ref, id) {
  final products = ref.watch(productsProvider).products;
  try {
    return products.firstWhere((product) => product.id == id);
  } catch (e) {
    return null;
  }
});