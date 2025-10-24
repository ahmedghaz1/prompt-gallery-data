import 'dart:convert';
import 'dart:io';

import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart';
import '../../data/models/product.dart';

class CsvIO {
  static Future<List<Product>> importProducts() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.any);
    if (result == null || result.files.isEmpty) return [];
    final filePath = result.files.single.path;
    if (filePath == null) return [];

    final file = File(filePath);
    final content = await file.readAsString();
    final rows = const CsvToListConverter().convert(content, eol: '\n');
    final header = rows.first.map((e) => e.toString().trim()).toList();
    final nameIdx = header.indexOf('name');
    final skuIdx = header.indexOf('sku');
    final barcodeIdx = header.indexOf('barcode');
    final categoryIdx = header.indexOf('category');
    final priceIdx = header.indexOf('price');
    final stockIdx = header.indexOf('stock');

    final now = DateTime.now();
    return rows.skip(1).map((row) {
      return Product(
        name: row[nameIdx].toString(),
        sku: row[skuIdx].toString(),
        barcode: barcodeIdx >= 0 ? row[barcodeIdx]?.toString() : null,
        category: categoryIdx >= 0 ? row[categoryIdx]?.toString() : null,
        price: priceIdx >= 0 ? (row[priceIdx] as num).toDouble() : 0.0,
        stock: stockIdx >= 0 ? (row[stockIdx] as num).toInt() : 0,
        imagePath: null,
        createdAt: now,
        updatedAt: now,
      );
    }).toList();
  }

  static Future<String?> exportProducts(List<Product> products) async {
    final headers = ['id','name','sku','barcode','category','price','stock','imagePath','createdAt','updatedAt'];
    final data = [
      headers,
      ...products.map((p) => [
        p.id,
        p.name,
        p.sku,
        p.barcode,
        p.category,
        p.price,
        p.stock,
        p.imagePath,
        p.createdAt.toIso8601String(),
        p.updatedAt.toIso8601String(),
      ])
    ];
    final csv = const ListToCsvConverter().convert(data);
    final result = await FilePicker.platform.saveFile(dialogTitle: 'حفظ CSV', fileName: 'products.csv');
    if (result == null) return null;
    final file = File(result);
    await file.writeAsString(csv, encoding: utf8);
    return file.path;
  }
}
