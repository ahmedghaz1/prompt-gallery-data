import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../models/product.dart';
import '../constants/app_constants.dart';
import 'database_service.dart';
import 'storage_service.dart';

class ProductService {
  static const _uuid = Uuid();

  // Create product
  static Future<Product> createProduct(Product product) async {
    final now = DateTime.now();
    final newProduct = product.copyWith(
      id: _uuid.v4(),
      createdAt: now,
      updatedAt: now,
    );

    // Save to Hive
    await DatabaseService.productBox.put(newProduct.id, newProduct);

    // Save to SQLite
    await DatabaseService.insert('products', _productToMap(newProduct));

    return newProduct;
  }

  // Get product by ID
  static Future<Product?> getProduct(String id) async {
    // Try Hive first
    final product = DatabaseService.productBox.get(id);
    if (product != null) return product;

    // Fallback to SQLite
    final results = await DatabaseService.query(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (results.isNotEmpty) {
      return _mapToProduct(results.first);
    }

    return null;
  }

  // Get all products
  static Future<List<Product>> getAllProducts({
    String? category,
    String? brand,
    bool? isActive,
    int? limit,
    int? offset,
    String? orderBy,
    bool ascending = true,
  }) async {
    // Build where clause
    List<String> whereConditions = [];
    List<dynamic> whereArgs = [];

    if (category != null && category.isNotEmpty) {
      whereConditions.add('category = ?');
      whereArgs.add(category);
    }

    if (brand != null && brand.isNotEmpty) {
      whereConditions.add('brand = ?');
      whereArgs.add(brand);
    }

    if (isActive != null) {
      whereConditions.add('is_active = ?');
      whereArgs.add(isActive ? 1 : 0);
    }

    final whereClause = whereConditions.isNotEmpty ? whereConditions.join(' AND ') : null;
    final orderByClause = orderBy != null ? '$orderBy ${ascending ? 'ASC' : 'DESC'}' : 'created_at DESC';

    // Query SQLite
    final results = await DatabaseService.query(
      'products',
      where: whereClause,
      whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
      orderBy: orderByClause,
      limit: limit,
      offset: offset,
    );

    return results.map((map) => _mapToProduct(map)).toList();
  }

  // Search products
  static Future<List<Product>> searchProducts(
    String query, {
    String? category,
    String? brand,
    bool? isActive,
    int? limit,
  }) async {
    List<String> whereConditions = ['(name LIKE ? OR description LIKE ? OR sku LIKE ? OR barcode LIKE ?)'];
    List<dynamic> whereArgs = ['%$query%', '%$query%', '%$query%', '%$query%'];

    if (category != null && category.isNotEmpty) {
      whereConditions.add('category = ?');
      whereArgs.add(category);
    }

    if (brand != null && brand.isNotEmpty) {
      whereConditions.add('brand = ?');
      whereArgs.add(brand);
    }

    if (isActive != null) {
      whereConditions.add('is_active = ?');
      whereArgs.add(isActive ? 1 : 0);
    }

    final whereClause = whereConditions.join(' AND ');

    final results = await DatabaseService.query(
      'products',
      where: whereClause,
      whereArgs: whereArgs,
      orderBy: 'name ASC',
      limit: limit ?? AppConstants.defaultPageSize,
    );

    return results.map((map) => _mapToProduct(map)).toList();
  }

  // Update product
  static Future<Product?> updateProduct(Product product) async {
    final updatedProduct = product.copyWith(updatedAt: DateTime.now());

    // Update Hive
    await DatabaseService.productBox.put(updatedProduct.id, updatedProduct);

    // Update SQLite
    final result = await DatabaseService.update(
      'products',
      _productToMap(updatedProduct),
      where: 'id = ?',
      whereArgs: [updatedProduct.id],
    );

    if (result > 0) {
      return updatedProduct;
    }

    return null;
  }

  // Delete product
  static Future<bool> deleteProduct(String id) async {
    // Delete from Hive
    await DatabaseService.productBox.delete(id);

    // Delete from SQLite
    final result = await DatabaseService.delete(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );

    return result > 0;
  }

  // Bulk operations
  static Future<List<Product>> createProducts(List<Product> products) async {
    final now = DateTime.now();
    final newProducts = products.map((product) => product.copyWith(
      id: _uuid.v4(),
      createdAt: now,
      updatedAt: now,
    )).toList();

    // Save to Hive
    for (final product in newProducts) {
      await DatabaseService.productBox.put(product.id, product);
    }

    // Save to SQLite in transaction
    await DatabaseService.transaction((txn) async {
      for (final product in newProducts) {
        await txn.insert('products', _productToMap(product));
      }
    });

    return newProducts;
  }

  static Future<bool> deleteProducts(List<String> ids) async {
    // Delete from Hive
    for (final id in ids) {
      await DatabaseService.productBox.delete(id);
    }

    // Delete from SQLite in transaction
    await DatabaseService.transaction((txn) async {
      for (final id in ids) {
        await txn.delete('products', where: 'id = ?', whereArgs: [id]);
      }
    });

    return true;
  }

  // Stock management
  static Future<bool> updateStock(String productId, int quantity, {bool isAddition = true}) async {
    final product = await getProduct(productId);
    if (product == null) return false;

    final newQuantity = isAddition 
        ? product.stockQuantity + quantity 
        : product.stockQuantity - quantity;

    if (newQuantity < 0) return false;

    final updatedProduct = product.copyWith(
      stockQuantity: newQuantity,
      updatedAt: DateTime.now(),
    );

    return await updateProduct(updatedProduct) != null;
  }

  static Future<bool> setStock(String productId, int quantity) async {
    final product = await getProduct(productId);
    if (product == null) return false;

    final updatedProduct = product.copyWith(
      stockQuantity: quantity,
      updatedAt: DateTime.now(),
    );

    return await updateProduct(updatedProduct) != null;
  }

  // Analytics
  static Future<Map<String, dynamic>> getProductAnalytics() async {
    final results = await DatabaseService.rawQuery('''
      SELECT 
        COUNT(*) as total_products,
        COUNT(CASE WHEN is_active = 1 THEN 1 END) as active_products,
        COUNT(CASE WHEN stock_quantity <= min_stock_level THEN 1 END) as low_stock_products,
        COUNT(CASE WHEN stock_quantity = 0 THEN 1 END) as out_of_stock_products,
        AVG(selling_price) as average_price,
        SUM(stock_quantity * selling_price) as total_inventory_value
      FROM products
    ''');

    return results.isNotEmpty ? results.first : {};
  }

  static Future<List<Map<String, dynamic>>> getTopSellingProducts({int limit = 10}) async {
    final results = await DatabaseService.rawQuery('''
      SELECT 
        p.id,
        p.name,
        p.selling_price,
        SUM(si.quantity) as total_sold,
        SUM(si.total_price) as total_revenue
      FROM products p
      JOIN sale_items si ON p.id = si.product_id
      JOIN sales s ON si.sale_id = s.id
      WHERE s.order_status != 'ملغي'
      GROUP BY p.id, p.name, p.selling_price
      ORDER BY total_sold DESC
      LIMIT ?
    ''', [limit]);

    return results;
  }

  static Future<List<Map<String, dynamic>>> getLowStockProducts() async {
    final results = await DatabaseService.rawQuery('''
      SELECT * FROM products 
      WHERE stock_quantity <= min_stock_level 
      AND is_active = 1
      ORDER BY stock_quantity ASC
    ''');

    return results;
  }

  static Future<List<Map<String, dynamic>>> getExpiringProducts({int days = 30}) async {
    final futureDate = DateTime.now().add(Duration(days: days));
    final results = await DatabaseService.rawQuery('''
      SELECT * FROM products 
      WHERE expiry_date <= ? 
      AND is_active = 1
      ORDER BY expiry_date ASC
    ''', [futureDate.toIso8601String()]);

    return results;
  }

  // Categories
  static Future<List<String>> getCategories() async {
    final results = await DatabaseService.rawQuery('''
      SELECT DISTINCT category 
      FROM products 
      WHERE category IS NOT NULL AND category != ''
      ORDER BY category ASC
    ''');

    return results.map((row) => row['category'] as String).toList();
  }

  static Future<List<String>> getBrands() async {
    final results = await DatabaseService.rawQuery('''
      SELECT DISTINCT brand 
      FROM products 
      WHERE brand IS NOT NULL AND brand != ''
      ORDER BY brand ASC
    ''');

    return results.map((row) => row['brand'] as String).toList();
  }

  // Import/Export
  static Future<String> exportProducts({List<String>? productIds}) async {
    List<Product> products;
    
    if (productIds != null && productIds.isNotEmpty) {
      products = [];
      for (final id in productIds) {
        final product = await getProduct(id);
        if (product != null) products.add(product);
      }
    } else {
      products = await getAllProducts();
    }

    final exportData = {
      'version': AppConstants.appVersion,
      'exportDate': DateTime.now().toIso8601String(),
      'products': products.map((p) => p.toJson()).toList(),
    };

    final jsonString = jsonEncode(exportData);
    final fileName = 'products_export_${DateTime.now().millisecondsSinceEpoch}.json';
    
    await StorageService.writeFile(fileName, jsonString);
    return '${StorageService.appDirectory.path}/$fileName';
  }

  static Future<bool> importProducts(String filePath) async {
    try {
      final jsonString = await StorageService.readFile(filePath);
      if (jsonString == null) return false;

      final data = jsonDecode(jsonString) as Map<String, dynamic>;
      final productsData = data['products'] as List<dynamic>;

      final products = productsData.map((json) => Product.fromJson(json as Map<String, dynamic>)).toList();
      await createProducts(products);

      return true;
    } catch (e) {
      print('Error importing products: $e');
      return false;
    }
  }

  // Helper methods
  static Map<String, dynamic> _productToMap(Product product) {
    return {
      'id': product.id,
      'name': product.name,
      'description': product.description,
      'category': product.category,
      'sub_category': product.subCategory,
      'brand': product.brand,
      'sku': product.sku,
      'barcode': product.barcode,
      'purchase_price': product.purchasePrice,
      'selling_price': product.sellingPrice,
      'discount_price': product.discountPrice,
      'stock_quantity': product.stockQuantity,
      'min_stock_level': product.minStockLevel,
      'max_stock_level': product.maxStockLevel,
      'unit': product.unit,
      'weight': product.weight,
      'weight_unit': product.weightUnit,
      'images': jsonEncode(product.images),
      'tags': jsonEncode(product.tags),
      'is_active': product.isActive ? 1 : 0,
      'is_digital': product.isDigital ? 1 : 0,
      'requires_prescription': product.requiresPrescription ? 1 : 0,
      'tax_category': product.taxCategory,
      'tax_rate': product.taxRate,
      'supplier_id': product.supplierId,
      'supplier_name': product.supplierName,
      'created_at': product.createdAt.toIso8601String(),
      'updated_at': product.updatedAt.toIso8601String(),
      'created_by': product.createdBy,
      'updated_by': product.updatedBy,
      'custom_fields': jsonEncode(product.customFields),
      'notes': product.notes,
      'rating': product.rating,
      'review_count': product.reviewCount,
      'warranty': product.warranty,
      'dimensions': product.dimensions,
      'color': product.color,
      'size': product.size,
      'material': product.material,
      'origin': product.origin,
      'expiry_date': product.expiryDate.toIso8601String(),
      'status': product.status,
    };
  }

  static Product _mapToProduct(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String? ?? '',
      category: map['category'] as String? ?? '',
      subCategory: map['sub_category'] as String? ?? '',
      brand: map['brand'] as String? ?? '',
      sku: map['sku'] as String? ?? '',
      barcode: map['barcode'] as String? ?? '',
      purchasePrice: (map['purchase_price'] as num?)?.toDouble() ?? 0.0,
      sellingPrice: (map['selling_price'] as num?)?.toDouble() ?? 0.0,
      discountPrice: (map['discount_price'] as num?)?.toDouble() ?? 0.0,
      stockQuantity: map['stock_quantity'] as int? ?? 0,
      minStockLevel: map['min_stock_level'] as int? ?? 0,
      maxStockLevel: map['max_stock_level'] as int? ?? 0,
      unit: map['unit'] as String? ?? 'قطعة',
      weight: (map['weight'] as num?)?.toDouble() ?? 0.0,
      weightUnit: map['weight_unit'] as String? ?? 'كيلو',
      images: _parseStringList(map['images']),
      tags: _parseStringList(map['tags']),
      isActive: (map['is_active'] as int? ?? 1) == 1,
      isDigital: (map['is_digital'] as int? ?? 0) == 1,
      requiresPrescription: (map['requires_prescription'] as int? ?? 0) == 1,
      taxCategory: map['tax_category'] as String? ?? '',
      taxRate: (map['tax_rate'] as num?)?.toDouble() ?? 0.0,
      supplierId: map['supplier_id'] as String? ?? '',
      supplierName: map['supplier_name'] as String? ?? '',
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
      createdBy: map['created_by'] as String? ?? '',
      updatedBy: map['updated_by'] as String? ?? '',
      customFields: _parseMap(map['custom_fields']),
      notes: map['notes'] as String? ?? '',
      rating: (map['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: map['review_count'] as int? ?? 0,
      warranty: map['warranty'] as String? ?? '',
      dimensions: map['dimensions'] as String? ?? '',
      color: map['color'] as String? ?? '',
      size: map['size'] as String? ?? '',
      material: map['material'] as String? ?? '',
      origin: map['origin'] as String? ?? '',
      expiryDate: DateTime.parse(map['expiry_date'] as String),
      status: map['status'] as String? ?? 'متوفر',
    );
  }

  static List<String> _parseStringList(dynamic value) {
    if (value == null) return [];
    if (value is String) {
      try {
        final decoded = jsonDecode(value) as List<dynamic>;
        return decoded.cast<String>();
      } catch (e) {
        return [];
      }
    }
    if (value is List) {
      return value.cast<String>();
    }
    return [];
  }

  static Map<String, dynamic> _parseMap(dynamic value) {
    if (value == null) return {};
    if (value is String) {
      try {
        return jsonDecode(value) as Map<String, dynamic>;
      } catch (e) {
        return {};
      }
    }
    if (value is Map) {
      return value.cast<String, dynamic>();
    }
    return {};
  }
}