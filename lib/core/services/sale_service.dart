import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../models/sale.dart';
import '../constants/app_constants.dart';
import 'database_service.dart';
import 'storage_service.dart';
import 'customer_service.dart';

class SaleService {
  static const _uuid = Uuid();

  // Create sale
  static Future<Sale> createSale(Sale sale) async {
    final now = DateTime.now();
    final newSale = sale.copyWith(
      id: _uuid.v4(),
      createdAt: now,
      updatedAt: now,
    );

    // Save to Hive
    await DatabaseService.saleBox.put(newSale.id, newSale);

    // Save to SQLite
    await DatabaseService.transaction((txn) async {
      // Insert sale
      await txn.insert('sales', _saleToMap(newSale));
      
      // Insert sale items
      for (final item in newSale.items) {
        await txn.insert('sale_items', _saleItemToMap(item, newSale.id));
      }
    });

    // Update customer spending
    await CustomerService.updateCustomerSpending(newSale.customerId, newSale.totalAmount);

    return newSale;
  }

  // Get sale by ID
  static Future<Sale?> getSale(String id) async {
    // Try Hive first
    final sale = DatabaseService.saleBox.get(id);
    if (sale != null) return sale;

    // Fallback to SQLite
    final results = await DatabaseService.query(
      'sales',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (results.isNotEmpty) {
      final saleMap = results.first;
      final items = await getSaleItems(id);
      return _mapToSale(saleMap, items);
    }

    return null;
  }

  // Get all sales
  static Future<List<Sale>> getAllSales({
    String? customerId,
    String? orderStatus,
    String? paymentStatus,
    DateTime? startDate,
    DateTime? endDate,
    int? limit,
    int? offset,
    String? orderBy,
    bool ascending = true,
  }) async {
    // Build where clause
    List<String> whereConditions = [];
    List<dynamic> whereArgs = [];

    if (customerId != null && customerId.isNotEmpty) {
      whereConditions.add('customer_id = ?');
      whereArgs.add(customerId);
    }

    if (orderStatus != null && orderStatus.isNotEmpty) {
      whereConditions.add('order_status = ?');
      whereArgs.add(orderStatus);
    }

    if (paymentStatus != null && paymentStatus.isNotEmpty) {
      whereConditions.add('payment_status = ?');
      whereArgs.add(paymentStatus);
    }

    if (startDate != null) {
      whereConditions.add('sale_date >= ?');
      whereArgs.add(startDate.toIso8601String());
    }

    if (endDate != null) {
      whereConditions.add('sale_date <= ?');
      whereArgs.add(endDate.toIso8601String());
    }

    final whereClause = whereConditions.isNotEmpty ? whereConditions.join(' AND ') : null;
    final orderByClause = orderBy != null ? '$orderBy ${ascending ? 'ASC' : 'DESC'}' : 'sale_date DESC';

    // Query SQLite
    final results = await DatabaseService.query(
      'sales',
      where: whereClause,
      whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
      orderBy: orderByClause,
      limit: limit,
      offset: offset,
    );

    final sales = <Sale>[];
    for (final saleMap in results) {
      final items = await getSaleItems(saleMap['id'] as String);
      sales.add(_mapToSale(saleMap, items));
    }

    return sales;
  }

  // Search sales
  static Future<List<Sale>> searchSales(
    String query, {
    String? customerId,
    String? orderStatus,
    String? paymentStatus,
    DateTime? startDate,
    DateTime? endDate,
    int? limit,
  }) async {
    List<String> whereConditions = ['(customer_name LIKE ? OR invoice_number LIKE ? OR reference_number LIKE ?)'];
    List<dynamic> whereArgs = ['%$query%', '%$query%', '%$query%'];

    if (customerId != null && customerId.isNotEmpty) {
      whereConditions.add('customer_id = ?');
      whereArgs.add(customerId);
    }

    if (orderStatus != null && orderStatus.isNotEmpty) {
      whereConditions.add('order_status = ?');
      whereArgs.add(orderStatus);
    }

    if (paymentStatus != null && paymentStatus.isNotEmpty) {
      whereConditions.add('payment_status = ?');
      whereArgs.add(paymentStatus);
    }

    if (startDate != null) {
      whereConditions.add('sale_date >= ?');
      whereArgs.add(startDate.toIso8601String());
    }

    if (endDate != null) {
      whereConditions.add('sale_date <= ?');
      whereArgs.add(endDate.toIso8601String());
    }

    final whereClause = whereConditions.join(' AND ');

    final results = await DatabaseService.query(
      'sales',
      where: whereClause,
      whereArgs: whereArgs,
      orderBy: 'sale_date DESC',
      limit: limit ?? AppConstants.defaultPageSize,
    );

    final sales = <Sale>[];
    for (final saleMap in results) {
      final items = await getSaleItems(saleMap['id'] as String);
      sales.add(_mapToSale(saleMap, items));
    }

    return sales;
  }

  // Update sale
  static Future<Sale?> updateSale(Sale sale) async {
    final updatedSale = sale.copyWith(updatedAt: DateTime.now());

    // Update Hive
    await DatabaseService.saleBox.put(updatedSale.id, updatedSale);

    // Update SQLite
    await DatabaseService.transaction((txn) async {
      // Update sale
      await txn.update(
        'sales',
        _saleToMap(updatedSale),
        where: 'id = ?',
        whereArgs: [updatedSale.id],
      );
      
      // Delete old items
      await txn.delete('sale_items', where: 'sale_id = ?', whereArgs: [updatedSale.id]);
      
      // Insert new items
      for (final item in updatedSale.items) {
        await txn.insert('sale_items', _saleItemToMap(item, updatedSale.id));
      }
    });

    return updatedSale;
  }

  // Delete sale
  static Future<bool> deleteSale(String id) async {
    // Delete from Hive
    await DatabaseService.saleBox.delete(id);

    // Delete from SQLite
    await DatabaseService.transaction((txn) async {
      await txn.delete('sale_items', where: 'sale_id = ?', whereArgs: [id]);
      await txn.delete('sales', where: 'id = ?', whereArgs: [id]);
    });

    return true;
  }

  // Get sale items
  static Future<List<SaleItem>> getSaleItems(String saleId) async {
    final results = await DatabaseService.query(
      'sale_items',
      where: 'sale_id = ?',
      whereArgs: [saleId],
      orderBy: 'id ASC',
    );

    return results.map((map) => _mapToSaleItem(map)).toList();
  }

  // Update payment status
  static Future<bool> updatePaymentStatus(String saleId, String status, double? paidAmount) async {
    final sale = await getSale(saleId);
    if (sale == null) return false;

    final updatedPaidAmount = paidAmount ?? sale.paidAmount;
    final updatedRemainingAmount = sale.totalAmount - updatedPaidAmount;

    final updatedSale = sale.copyWith(
      paymentStatus: status,
      paidAmount: updatedPaidAmount,
      remainingAmount: updatedRemainingAmount,
      updatedAt: DateTime.now(),
    );

    return await updateSale(updatedSale) != null;
  }

  // Update order status
  static Future<bool> updateOrderStatus(String saleId, String status) async {
    final sale = await getSale(saleId);
    if (sale == null) return false;

    final updatedSale = sale.copyWith(
      orderStatus: status,
      updatedAt: DateTime.now(),
    );

    return await updateSale(updatedSale) != null;
  }

  // Process refund
  static Future<bool> processRefund(String saleId, double amount, String reason) async {
    final sale = await getSale(saleId);
    if (sale == null) return false;

    final updatedSale = sale.copyWith(
      isRefunded: true,
      refundAmount: amount,
      refundDate: DateTime.now(),
      refundReason: reason,
      updatedAt: DateTime.now(),
    );

    return await updateSale(updatedSale) != null;
  }

  // Analytics
  static Future<Map<String, dynamic>> getSalesAnalytics({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    String whereClause = '';
    List<dynamic> whereArgs = [];

    if (startDate != null && endDate != null) {
      whereClause = 'WHERE sale_date BETWEEN ? AND ?';
      whereArgs = [startDate.toIso8601String(), endDate.toIso8601String()];
    }

    final results = await DatabaseService.rawQuery('''
      SELECT 
        COUNT(*) as total_sales,
        SUM(total_amount) as total_revenue,
        AVG(total_amount) as average_sale_value,
        COUNT(CASE WHEN payment_status = 'مدفوع' THEN 1 END) as paid_sales,
        COUNT(CASE WHEN order_status = 'مكتمل' THEN 1 END) as completed_sales,
        COUNT(CASE WHEN order_status = 'ملغي' THEN 1 END) as cancelled_sales,
        SUM(CASE WHEN is_refunded = 1 THEN refund_amount ELSE 0 END) as total_refunds
      FROM sales
      $whereClause
    ''', whereArgs);

    return results.isNotEmpty ? results.first : {};
  }

  static Future<List<Map<String, dynamic>>> getDailySales({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final start = startDate ?? DateTime.now().subtract(const Duration(days: 30));
    final end = endDate ?? DateTime.now();

    final results = await DatabaseService.rawQuery('''
      SELECT 
        DATE(sale_date) as date,
        COUNT(*) as sales_count,
        SUM(total_amount) as total_revenue,
        AVG(total_amount) as average_sale_value
      FROM sales
      WHERE sale_date BETWEEN ? AND ?
      GROUP BY DATE(sale_date)
      ORDER BY date DESC
    ''', [start.toIso8601String(), end.toIso8601String()]);

    return results;
  }

  static Future<List<Map<String, dynamic>>> getTopSellingProducts({
    DateTime? startDate,
    DateTime? endDate,
    int limit = 10,
  }) async {
    String whereClause = '';
    List<dynamic> whereArgs = [];

    if (startDate != null && endDate != null) {
      whereClause = 'AND s.sale_date BETWEEN ? AND ?';
      whereArgs = [startDate.toIso8601String(), endDate.toIso8601String()];
    }

    final results = await DatabaseService.rawQuery('''
      SELECT 
        si.product_id,
        si.product_name,
        SUM(si.quantity) as total_quantity,
        SUM(si.total_price) as total_revenue,
        AVG(si.unit_price) as average_price
      FROM sale_items si
      JOIN sales s ON si.sale_id = s.id
      WHERE s.order_status != 'ملغي'
      $whereClause
      GROUP BY si.product_id, si.product_name
      ORDER BY total_quantity DESC
      LIMIT ?
    ''', [...whereArgs, limit]);

    return results;
  }

  static Future<List<Map<String, dynamic>>> getSalesByPaymentMethod({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    String whereClause = '';
    List<dynamic> whereArgs = [];

    if (startDate != null && endDate != null) {
      whereClause = 'WHERE sale_date BETWEEN ? AND ?';
      whereArgs = [startDate.toIso8601String(), endDate.toIso8601String()];
    }

    final results = await DatabaseService.rawQuery('''
      SELECT 
        payment_method,
        COUNT(*) as sales_count,
        SUM(total_amount) as total_revenue,
        AVG(total_amount) as average_sale_value
      FROM sales
      $whereClause
      GROUP BY payment_method
      ORDER BY total_revenue DESC
    ''', whereArgs);

    return results;
  }

  // Import/Export
  static Future<String> exportSales({List<String>? saleIds}) async {
    List<Sale> sales;
    
    if (saleIds != null && saleIds.isNotEmpty) {
      sales = [];
      for (final id in saleIds) {
        final sale = await getSale(id);
        if (sale != null) sales.add(sale);
      }
    } else {
      sales = await getAllSales();
    }

    final exportData = {
      'version': AppConstants.appVersion,
      'exportDate': DateTime.now().toIso8601String(),
      'sales': sales.map((s) => s.toJson()).toList(),
    };

    final jsonString = jsonEncode(exportData);
    final fileName = 'sales_export_${DateTime.now().millisecondsSinceEpoch}.json';
    
    await StorageService.writeFile(fileName, jsonString);
    return '${StorageService.appDirectory.path}/$fileName';
  }

  static Future<bool> importSales(String filePath) async {
    try {
      final jsonString = await StorageService.readFile(filePath);
      if (jsonString == null) return false;

      final data = jsonDecode(jsonString) as Map<String, dynamic>;
      final salesData = data['sales'] as List<dynamic>;

      for (final saleJson in salesData) {
        final sale = Sale.fromJson(saleJson as Map<String, dynamic>);
        await createSale(sale);
      }

      return true;
    } catch (e) {
      print('Error importing sales: $e');
      return false;
    }
  }

  // Helper methods
  static Map<String, dynamic> _saleToMap(Sale sale) {
    return {
      'id': sale.id,
      'customer_id': sale.customerId,
      'customer_name': sale.customerName,
      'subtotal': sale.subtotal,
      'discount_amount': sale.discountAmount,
      'discount_percentage': sale.discountPercentage,
      'tax_amount': sale.taxAmount,
      'tax_percentage': sale.taxPercentage,
      'total_amount': sale.totalAmount,
      'paid_amount': sale.paidAmount,
      'remaining_amount': sale.remainingAmount,
      'payment_method': sale.paymentMethod,
      'payment_status': sale.paymentStatus,
      'order_status': sale.orderStatus,
      'sale_date': sale.saleDate.toIso8601String(),
      'delivery_date': sale.deliveryDate?.toIso8601String(),
      'delivery_address': sale.deliveryAddress,
      'notes': sale.notes,
      'invoice_number': sale.invoiceNumber,
      'reference_number': sale.referenceNumber,
      'salesperson_id': sale.salespersonId,
      'salesperson_name': sale.salespersonName,
      'created_at': sale.createdAt.toIso8601String(),
      'updated_at': sale.updatedAt.toIso8601String(),
      'created_by': sale.createdBy,
      'updated_by': sale.updatedBy,
      'custom_fields': jsonEncode(sale.customFields),
      'shipping_method': sale.shippingMethod,
      'shipping_cost': sale.shippingCost,
      'tracking_number': sale.trackingNumber,
      'attachments': jsonEncode(sale.attachments),
      'coupon_code': sale.couponCode,
      'coupon_discount': sale.couponDiscount,
      'source': sale.source,
      'channel': sale.channel,
      'is_refunded': sale.isRefunded ? 1 : 0,
      'refund_amount': sale.refundAmount,
      'refund_date': sale.refundDate?.toIso8601String(),
      'refund_reason': sale.refundReason,
    };
  }

  static Map<String, dynamic> _saleItemToMap(SaleItem item, String saleId) {
    return {
      'id': _uuid.v4(),
      'sale_id': saleId,
      'product_id': item.productId,
      'product_name': item.productName,
      'product_sku': item.productSku,
      'quantity': item.quantity,
      'unit_price': item.unitPrice,
      'discount_amount': item.discountAmount,
      'discount_percentage': item.discountPercentage,
      'tax_amount': item.taxAmount,
      'tax_percentage': item.taxPercentage,
      'total_price': item.totalPrice,
      'notes': item.notes,
      'custom_fields': jsonEncode(item.customFields),
    };
  }

  static Sale _mapToSale(Map<String, dynamic> map, List<SaleItem> items) {
    return Sale(
      id: map['id'] as String,
      customerId: map['customer_id'] as String,
      customerName: map['customer_name'] as String,
      items: items,
      subtotal: (map['subtotal'] as num?)?.toDouble() ?? 0.0,
      discountAmount: (map['discount_amount'] as num?)?.toDouble() ?? 0.0,
      discountPercentage: (map['discount_percentage'] as num?)?.toDouble() ?? 0.0,
      taxAmount: (map['tax_amount'] as num?)?.toDouble() ?? 0.0,
      taxPercentage: (map['tax_percentage'] as num?)?.toDouble() ?? 0.0,
      totalAmount: (map['total_amount'] as num?)?.toDouble() ?? 0.0,
      paidAmount: (map['paid_amount'] as num?)?.toDouble() ?? 0.0,
      remainingAmount: (map['remaining_amount'] as num?)?.toDouble() ?? 0.0,
      paymentMethod: map['payment_method'] as String? ?? 'نقد',
      paymentStatus: map['payment_status'] as String? ?? 'مدفوع',
      orderStatus: map['order_status'] as String? ?? 'مكتمل',
      saleDate: DateTime.parse(map['sale_date'] as String),
      deliveryDate: map['delivery_date'] != null ? DateTime.parse(map['delivery_date'] as String) : null,
      deliveryAddress: map['delivery_address'] as String?,
      notes: map['notes'] as String?,
      invoiceNumber: map['invoice_number'] as String?,
      referenceNumber: map['reference_number'] as String?,
      salespersonId: map['salesperson_id'] as String?,
      salespersonName: map['salesperson_name'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
      createdBy: map['created_by'] as String? ?? '',
      updatedBy: map['updated_by'] as String? ?? '',
      customFields: _parseMap(map['custom_fields']),
      shippingMethod: map['shipping_method'] as String?,
      shippingCost: (map['shipping_cost'] as num?)?.toDouble(),
      trackingNumber: map['tracking_number'] as String?,
      attachments: _parseStringList(map['attachments']),
      couponCode: map['coupon_code'] as String?,
      couponDiscount: (map['coupon_discount'] as num?)?.toDouble(),
      source: map['source'] as String? ?? 'متجر',
      channel: map['channel'] as String? ?? 'مباشر',
      isRefunded: (map['is_refunded'] as int? ?? 0) == 1,
      refundAmount: (map['refund_amount'] as num?)?.toDouble(),
      refundDate: map['refund_date'] != null ? DateTime.parse(map['refund_date'] as String) : null,
      refundReason: map['refund_reason'] as String?,
    );
  }

  static SaleItem _mapToSaleItem(Map<String, dynamic> map) {
    return SaleItem(
      productId: map['product_id'] as String,
      productName: map['product_name'] as String,
      productSku: map['product_sku'] as String? ?? '',
      quantity: map['quantity'] as int,
      unitPrice: (map['unit_price'] as num?)?.toDouble() ?? 0.0,
      discountAmount: (map['discount_amount'] as num?)?.toDouble() ?? 0.0,
      discountPercentage: (map['discount_percentage'] as num?)?.toDouble() ?? 0.0,
      taxAmount: (map['tax_amount'] as num?)?.toDouble() ?? 0.0,
      taxPercentage: (map['tax_percentage'] as num?)?.toDouble() ?? 0.0,
      totalPrice: (map['total_price'] as num?)?.toDouble() ?? 0.0,
      notes: map['notes'] as String?,
      customFields: _parseMap(map['custom_fields']),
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