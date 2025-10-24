import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../models/customer.dart';
import '../constants/app_constants.dart';
import 'database_service.dart';
import 'storage_service.dart';

class CustomerService {
  static const _uuid = Uuid();

  // Create customer
  static Future<Customer> createCustomer(Customer customer) async {
    final now = DateTime.now();
    final newCustomer = customer.copyWith(
      id: _uuid.v4(),
      createdAt: now,
      updatedAt: now,
    );

    // Save to Hive
    await DatabaseService.customerBox.put(newCustomer.id, newCustomer);

    // Save to SQLite
    await DatabaseService.insert('customers', _customerToMap(newCustomer));

    return newCustomer;
  }

  // Get customer by ID
  static Future<Customer?> getCustomer(String id) async {
    // Try Hive first
    final customer = DatabaseService.customerBox.get(id);
    if (customer != null) return customer;

    // Fallback to SQLite
    final results = await DatabaseService.query(
      'customers',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (results.isNotEmpty) {
      return _mapToCustomer(results.first);
    }

    return null;
  }

  // Get all customers
  static Future<List<Customer>> getAllCustomers({
    String? city,
    bool? isActive,
    bool? isVip,
    int? limit,
    int? offset,
    String? orderBy,
    bool ascending = true,
  }) async {
    // Build where clause
    List<String> whereConditions = [];
    List<dynamic> whereArgs = [];

    if (city != null && city.isNotEmpty) {
      whereConditions.add('city = ?');
      whereArgs.add(city);
    }

    if (isActive != null) {
      whereConditions.add('is_active = ?');
      whereArgs.add(isActive ? 1 : 0);
    }

    if (isVip != null) {
      whereConditions.add('is_vip = ?');
      whereArgs.add(isVip ? 1 : 0);
    }

    final whereClause = whereConditions.isNotEmpty ? whereConditions.join(' AND ') : null;
    final orderByClause = orderBy != null ? '$orderBy ${ascending ? 'ASC' : 'DESC'}' : 'created_at DESC';

    // Query SQLite
    final results = await DatabaseService.query(
      'customers',
      where: whereClause,
      whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
      orderBy: orderByClause,
      limit: limit,
      offset: offset,
    );

    return results.map((map) => _mapToCustomer(map)).toList();
  }

  // Search customers
  static Future<List<Customer>> searchCustomers(
    String query, {
    String? city,
    bool? isActive,
    bool? isVip,
    int? limit,
  }) async {
    List<String> whereConditions = ['(first_name LIKE ? OR last_name LIKE ? OR email LIKE ? OR phone LIKE ?)'];
    List<dynamic> whereArgs = ['%$query%', '%$query%', '%$query%', '%$query%'];

    if (city != null && city.isNotEmpty) {
      whereConditions.add('city = ?');
      whereArgs.add(city);
    }

    if (isActive != null) {
      whereConditions.add('is_active = ?');
      whereArgs.add(isActive ? 1 : 0);
    }

    if (isVip != null) {
      whereConditions.add('is_vip = ?');
      whereArgs.add(isVip ? 1 : 0);
    }

    final whereClause = whereConditions.join(' AND ');

    final results = await DatabaseService.query(
      'customers',
      where: whereClause,
      whereArgs: whereArgs,
      orderBy: 'first_name ASC, last_name ASC',
      limit: limit ?? AppConstants.defaultPageSize,
    );

    return results.map((map) => _mapToCustomer(map)).toList();
  }

  // Update customer
  static Future<Customer?> updateCustomer(Customer customer) async {
    final updatedCustomer = customer.copyWith(updatedAt: DateTime.now());

    // Update Hive
    await DatabaseService.customerBox.put(updatedCustomer.id, updatedCustomer);

    // Update SQLite
    final result = await DatabaseService.update(
      'customers',
      _customerToMap(updatedCustomer),
      where: 'id = ?',
      whereArgs: [updatedCustomer.id],
    );

    if (result > 0) {
      return updatedCustomer;
    }

    return null;
  }

  // Delete customer
  static Future<bool> deleteCustomer(String id) async {
    // Delete from Hive
    await DatabaseService.customerBox.delete(id);

    // Delete from SQLite
    final result = await DatabaseService.delete(
      'customers',
      where: 'id = ?',
      whereArgs: [id],
    );

    return result > 0;
  }

  // Update customer spending
  static Future<bool> updateCustomerSpending(String customerId, double amount) async {
    final customer = await getCustomer(customerId);
    if (customer == null) return false;

    final updatedCustomer = customer.copyWith(
      totalSpent: customer.totalSpent + amount,
      totalOrders: customer.totalOrders + 1,
      lastOrderDate: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return await updateCustomer(updatedCustomer) != null;
  }

  // Analytics
  static Future<Map<String, dynamic>> getCustomerAnalytics() async {
    final results = await DatabaseService.rawQuery('''
      SELECT 
        COUNT(*) as total_customers,
        COUNT(CASE WHEN is_active = 1 THEN 1 END) as active_customers,
        COUNT(CASE WHEN is_vip = 1 THEN 1 END) as vip_customers,
        AVG(total_spent) as average_spending,
        SUM(total_spent) as total_revenue,
        AVG(total_orders) as average_orders
      FROM customers
    ''');

    return results.isNotEmpty ? results.first : {};
  }

  static Future<List<Map<String, dynamic>>> getTopCustomers({int limit = 10}) async {
    final results = await DatabaseService.rawQuery('''
      SELECT 
        id,
        first_name,
        last_name,
        total_spent,
        total_orders,
        last_order_date
      FROM customers
      WHERE is_active = 1
      ORDER BY total_spent DESC
      LIMIT ?
    ''', [limit]);

    return results;
  }

  static Future<List<Map<String, dynamic>>> getRecentCustomers({int limit = 10}) async {
    final results = await DatabaseService.rawQuery('''
      SELECT 
        id,
        first_name,
        last_name,
        created_at,
        total_spent,
        total_orders
      FROM customers
      WHERE is_active = 1
      ORDER BY created_at DESC
      LIMIT ?
    ''', [limit]);

    return results;
  }

  static Future<List<Map<String, dynamic>>> getInactiveCustomers({int days = 30}) async {
    final cutoffDate = DateTime.now().subtract(Duration(days: days));
    final results = await DatabaseService.rawQuery('''
      SELECT 
        id,
        first_name,
        last_name,
        last_order_date,
        total_spent,
        total_orders
      FROM customers
      WHERE is_active = 1
      AND (last_order_date IS NULL OR last_order_date < ?)
      ORDER BY last_order_date ASC
    ''', [cutoffDate.toIso8601String()]);

    return results;
  }

  // Demographics
  static Future<List<Map<String, dynamic>>> getCustomerDemographics() async {
    final results = await DatabaseService.rawQuery('''
      SELECT 
        city,
        COUNT(*) as count,
        AVG(total_spent) as avg_spending
      FROM customers
      WHERE is_active = 1 AND city IS NOT NULL AND city != ''
      GROUP BY city
      ORDER BY count DESC
    ''');

    return results;
  }

  static Future<List<Map<String, dynamic>>> getCustomerAgeGroups() async {
    final results = await DatabaseService.rawQuery('''
      SELECT 
        CASE 
          WHEN date_of_birth IS NULL THEN 'غير محدد'
          WHEN (julianday('now') - julianday(date_of_birth)) / 365 < 18 THEN 'أقل من 18'
          WHEN (julianday('now') - julianday(date_of_birth)) / 365 < 25 THEN '18-24'
          WHEN (julianday('now') - julianday(date_of_birth)) / 365 < 35 THEN '25-34'
          WHEN (julianday('now') - julianday(date_of_birth)) / 365 < 45 THEN '35-44'
          WHEN (julianday('now') - julianday(date_of_birth)) / 365 < 55 THEN '45-54'
          WHEN (julianday('now') - julianday(date_of_birth)) / 365 < 65 THEN '55-64'
          ELSE '65+'
        END as age_group,
        COUNT(*) as count,
        AVG(total_spent) as avg_spending
      FROM customers
      WHERE is_active = 1
      GROUP BY age_group
      ORDER BY count DESC
    ''');

    return results;
  }

  // Import/Export
  static Future<String> exportCustomers({List<String>? customerIds}) async {
    List<Customer> customers;
    
    if (customerIds != null && customerIds.isNotEmpty) {
      customers = [];
      for (final id in customerIds) {
        final customer = await getCustomer(id);
        if (customer != null) customers.add(customer);
      }
    } else {
      customers = await getAllCustomers();
    }

    final exportData = {
      'version': AppConstants.appVersion,
      'exportDate': DateTime.now().toIso8601String(),
      'customers': customers.map((c) => c.toJson()).toList(),
    };

    final jsonString = jsonEncode(exportData);
    final fileName = 'customers_export_${DateTime.now().millisecondsSinceEpoch}.json';
    
    await StorageService.writeFile(fileName, jsonString);
    return '${StorageService.appDirectory.path}/$fileName';
  }

  static Future<bool> importCustomers(String filePath) async {
    try {
      final jsonString = await StorageService.readFile(filePath);
      if (jsonString == null) return false;

      final data = jsonDecode(jsonString) as Map<String, dynamic>;
      final customersData = data['customers'] as List<dynamic>;

      final customers = customersData.map((json) => Customer.fromJson(json as Map<String, dynamic>)).toList();
      
      for (final customer in customers) {
        await createCustomer(customer);
      }

      return true;
    } catch (e) {
      print('Error importing customers: $e');
      return false;
    }
  }

  // Helper methods
  static Map<String, dynamic> _customerToMap(Customer customer) {
    return {
      'id': customer.id,
      'first_name': customer.firstName,
      'last_name': customer.lastName,
      'email': customer.email,
      'phone': customer.phone,
      'alternate_phone': customer.alternatePhone,
      'address': customer.address,
      'city': customer.city,
      'state': customer.state,
      'country': customer.country,
      'postal_code': customer.postalCode,
      'date_of_birth': customer.dateOfBirth?.toIso8601String(),
      'gender': customer.gender,
      'nationality': customer.nationality,
      'occupation': customer.occupation,
      'company': customer.company,
      'tax_id': customer.taxId,
      'notes': customer.notes,
      'tags': jsonEncode(customer.tags),
      'is_active': customer.isActive ? 1 : 0,
      'is_vip': customer.isVip ? 1 : 0,
      'profile_image': customer.profileImage,
      'created_at': customer.createdAt.toIso8601String(),
      'updated_at': customer.updatedAt.toIso8601String(),
      'created_by': customer.createdBy,
      'updated_by': customer.updatedBy,
      'custom_fields': jsonEncode(customer.customFields),
      'total_spent': customer.totalSpent,
      'total_orders': customer.totalOrders,
      'last_order_date': customer.lastOrderDate?.toIso8601String(),
      'preferred_language': customer.preferredLanguage,
      'preferred_currency': customer.preferredCurrency,
      'communication_preferences': jsonEncode(customer.communicationPreferences),
      'allow_marketing': customer.allowMarketing ? 1 : 0,
      'allow_sms': customer.allowSms ? 1 : 0,
      'allow_email': customer.allowEmail ? 1 : 0,
      'emergency_contact': customer.emergencyContact,
      'emergency_phone': customer.emergencyPhone,
      'social_media': customer.socialMedia,
      'website': customer.website,
      'status': customer.status,
    };
  }

  static Customer _mapToCustomer(Map<String, dynamic> map) {
    return Customer(
      id: map['id'] as String,
      firstName: map['first_name'] as String,
      lastName: map['last_name'] as String,
      email: map['email'] as String? ?? '',
      phone: map['phone'] as String? ?? '',
      alternatePhone: map['alternate_phone'] as String?,
      address: map['address'] as String?,
      city: map['city'] as String?,
      state: map['state'] as String?,
      country: map['country'] as String?,
      postalCode: map['postal_code'] as String?,
      dateOfBirth: map['date_of_birth'] != null ? DateTime.parse(map['date_of_birth'] as String) : null,
      gender: map['gender'] as String?,
      nationality: map['nationality'] as String?,
      occupation: map['occupation'] as String?,
      company: map['company'] as String?,
      taxId: map['tax_id'] as String?,
      notes: map['notes'] as String?,
      tags: _parseStringList(map['tags']),
      isActive: (map['is_active'] as int? ?? 1) == 1,
      isVip: (map['is_vip'] as int? ?? 0) == 1,
      profileImage: map['profile_image'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
      createdBy: map['created_by'] as String? ?? '',
      updatedBy: map['updated_by'] as String? ?? '',
      customFields: _parseMap(map['custom_fields']),
      totalSpent: (map['total_spent'] as num?)?.toDouble() ?? 0.0,
      totalOrders: map['total_orders'] as int? ?? 0,
      lastOrderDate: map['last_order_date'] != null ? DateTime.parse(map['last_order_date'] as String) : null,
      preferredLanguage: map['preferred_language'] as String? ?? 'ar',
      preferredCurrency: map['preferred_currency'] as String? ?? 'IQD',
      communicationPreferences: _parseStringList(map['communication_preferences']),
      allowMarketing: (map['allow_marketing'] as int? ?? 0) == 1,
      allowSms: (map['allow_sms'] as int? ?? 1) == 1,
      allowEmail: (map['allow_email'] as int? ?? 1) == 1,
      emergencyContact: map['emergency_contact'] as String?,
      emergencyPhone: map['emergency_phone'] as String?,
      socialMedia: map['social_media'] as String?,
      website: map['website'] as String?,
      status: map['status'] as String? ?? 'نشط',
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