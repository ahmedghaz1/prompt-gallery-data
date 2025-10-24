import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/services/database/database_service.dart';
import '../models/product.dart';

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  final db = ref.watch(databaseServiceProvider);
  return ProductRepository(db: db);
});

class ProductRepository {
  final DatabaseService db;
  const ProductRepository({required this.db});

  Future<int> upsert(Product product) async {
    final id = await db.insertOrUpdate('products', product.toMap());
    return id;
  }

  Future<List<Product>> list({String? query}) async {
    final rows = await db.query(
      'products',
      where: query == null ? null : 'name LIKE ? OR sku LIKE ? OR barcode LIKE ?',
      whereArgs: query == null ? null : ['%$query%', '%$query%', '%$query%'],
      orderBy: 'updatedAt DESC',
    );
    return rows.map(Product.fromMap).toList();
  }

  Future<Product?> getById(int id) async {
    final rows = await db.query('products', where: 'id = ?', whereArgs: [id]);
    if (rows.isEmpty) return null;
    return Product.fromMap(rows.first);
  }

  Future<int> delete(int id) async {
    return db.delete('products', where: 'id = ?', whereArgs: [id]);
  }
}
