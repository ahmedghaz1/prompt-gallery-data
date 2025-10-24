import 'package:hive_flutter/hive_flutter.dart';
import '../models/product.dart';
import '../models/category.dart';
import '../constants/app_constants.dart';

class DatabaseService {
  static late Box<Product> _productsBox;
  static late Box<Category> _categoriesBox;
  static late Box _settingsBox;
  static late Box _statisticsBox;

  static Future<void> initialize() async {
    // Register adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ProductAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(CategoryAdapter());
    }

    // Open boxes
    _productsBox = await Hive.openBox<Product>(AppConstants.productsBox);
    _categoriesBox = await Hive.openBox<Category>(AppConstants.categoriesBox);
    _settingsBox = await Hive.openBox(AppConstants.settingsBox);
    _statisticsBox = await Hive.openBox(AppConstants.statisticsBox);

    // Initialize default categories if empty
    await _initializeDefaultCategories();
  }

  static Future<void> _initializeDefaultCategories() async {
    if (_categoriesBox.isEmpty) {
      final defaultCategories = [
        Category(
          id: '1',
          name: 'إلكترونيات',
          description: 'الأجهزة الإلكترونية والتقنية',
          color: 0xFF2196F3,
          icon: 'electronics',
        ),
        Category(
          id: '2',
          name: 'ملابس',
          description: 'الملابس والأزياء',
          color: 0xFF9C27B0,
          icon: 'clothing',
        ),
        Category(
          id: '3',
          name: 'طعام ومشروبات',
          description: 'المواد الغذائية والمشروبات',
          color: 0xFF4CAF50,
          icon: 'food',
        ),
        Category(
          id: '4',
          name: 'كتب ومكتبة',
          description: 'الكتب والمواد التعليمية',
          color: 0xFFFF9800,
          icon: 'books',
        ),
        Category(
          id: '5',
          name: 'منزل وحديقة',
          description: 'أدوات المنزل والحديقة',
          color: 0xFF795548,
          icon: 'home',
        ),
      ];

      for (final category in defaultCategories) {
        await _categoriesBox.put(category.id, category);
      }
    }
  }

  // Products CRUD Operations
  static Future<void> addProduct(Product product) async {
    await _productsBox.put(product.id, product);
    await _updateStatistics();
  }

  static Future<void> updateProduct(Product product) async {
    await _productsBox.put(product.id, product);
    await _updateStatistics();
  }

  static Future<void> deleteProduct(String id) async {
    await _productsBox.delete(id);
    await _updateStatistics();
  }

  static Product? getProduct(String id) {
    return _productsBox.get(id);
  }

  static List<Product> getAllProducts() {
    return _productsBox.values.toList();
  }

  static List<Product> getProductsByCategory(String categoryId) {
    return _productsBox.values
        .where((product) => product.categoryId == categoryId)
        .toList();
  }

  static List<Product> searchProducts(String query) {
    final lowercaseQuery = query.toLowerCase();
    return _productsBox.values
        .where((product) =>
            product.name.toLowerCase().contains(lowercaseQuery) ||
            product.description.toLowerCase().contains(lowercaseQuery) ||
            product.barcode?.toLowerCase().contains(lowercaseQuery) == true)
        .toList();
  }

  static List<Product> getProductsWithLowStock([int threshold = 10]) {
    return _productsBox.values
        .where((product) => product.quantity <= threshold)
        .toList();
  }

  // Categories CRUD Operations
  static Future<void> addCategory(Category category) async {
    await _categoriesBox.put(category.id, category);
  }

  static Future<void> updateCategory(Category category) async {
    await _categoriesBox.put(category.id, category);
  }

  static Future<void> deleteCategory(String id) async {
    // Check if any products use this category
    final productsWithCategory = getProductsByCategory(id);
    if (productsWithCategory.isNotEmpty) {
      throw Exception('لا يمكن حذف التصنيف لأنه يحتوي على منتجات');
    }
    await _categoriesBox.delete(id);
  }

  static Category? getCategory(String id) {
    return _categoriesBox.get(id);
  }

  static List<Category> getAllCategories() {
    return _categoriesBox.values.toList();
  }

  // Settings Operations
  static Future<void> saveSetting(String key, dynamic value) async {
    await _settingsBox.put(key, value);
  }

  static T? getSetting<T>(String key, [T? defaultValue]) {
    return _settingsBox.get(key, defaultValue: defaultValue) as T?;
  }

  // Statistics Operations
  static Future<void> _updateStatistics() async {
    final products = getAllProducts();
    final categories = getAllCategories();

    final stats = {
      'totalProducts': products.length,
      'totalCategories': categories.length,
      'totalValue': products.fold<double>(
        0.0,
        (sum, product) => sum + (product.price * product.quantity),
      ),
      'lowStockProducts': getProductsWithLowStock().length,
      'lastUpdated': DateTime.now().toIso8601String(),
    };

    await _statisticsBox.put('general', stats);
  }

  static Map<String, dynamic>? getStatistics() {
    return _statisticsBox.get('general') as Map<String, dynamic>?;
  }

  // Backup and Restore
  static Future<Map<String, dynamic>> exportData() async {
    return {
      'products': _productsBox.values.map((p) => p.toJson()).toList(),
      'categories': _categoriesBox.values.map((c) => c.toJson()).toList(),
      'settings': _settingsBox.toMap(),
      'exportDate': DateTime.now().toIso8601String(),
      'version': AppConstants.appVersion,
    };
  }

  static Future<void> importData(Map<String, dynamic> data) async {
    try {
      // Clear existing data
      await _productsBox.clear();
      await _categoriesBox.clear();

      // Import categories
      if (data['categories'] != null) {
        for (final categoryJson in data['categories']) {
          final category = Category.fromJson(categoryJson);
          await _categoriesBox.put(category.id, category);
        }
      }

      // Import products
      if (data['products'] != null) {
        for (final productJson in data['products']) {
          final product = Product.fromJson(productJson);
          await _productsBox.put(product.id, product);
        }
      }

      // Import settings
      if (data['settings'] != null) {
        for (final entry in (data['settings'] as Map).entries) {
          await _settingsBox.put(entry.key, entry.value);
        }
      }

      await _updateStatistics();
    } catch (e) {
      throw Exception('فشل في استيراد البيانات: $e');
    }
  }

  // Utility Methods
  static Future<void> clearAllData() async {
    await _productsBox.clear();
    await _categoriesBox.clear();
    await _settingsBox.clear();
    await _statisticsBox.clear();
    await _initializeDefaultCategories();
  }

  static Future<void> close() async {
    await _productsBox.close();
    await _categoriesBox.close();
    await _settingsBox.close();
    await _statisticsBox.close();
  }

  // Getters for boxes (for advanced usage)
  static Box<Product> get productsBox => _productsBox;
  static Box<Category> get categoriesBox => _categoriesBox;
  static Box get settingsBox => _settingsBox;
  static Box get statisticsBox => _statisticsBox;
}