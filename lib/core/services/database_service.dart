import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../constants/app_constants.dart';
import '../models/product.dart';
import '../models/customer.dart';
import '../models/sale.dart';
import '../models/supplier.dart';

class DatabaseService {
  static Database? _database;
  static Box<Product>? _productBox;
  static Box<Customer>? _customerBox;
  static Box<Sale>? _saleBox;
  static Box<Supplier>? _supplierBox;
  static Box<Map>? _settingsBox;
  static Box<Map>? _cacheBox;

  static Future<void> initialize() async {
    // Initialize Hive
    await Hive.initFlutter();
    
    // Register adapters
    Hive.registerAdapter(ProductAdapter());
    Hive.registerAdapter(CustomerAdapter());
    Hive.registerAdapter(SaleAdapter());
    Hive.registerAdapter(SaleItemAdapter());
    Hive.registerAdapter(SupplierAdapter());
    
    // Open boxes
    _productBox = await Hive.openBox<Product>('products');
    _customerBox = await Hive.openBox<Customer>('customers');
    _saleBox = await Hive.openBox<Sale>('sales');
    _supplierBox = await Hive.openBox<Supplier>('suppliers');
    _settingsBox = await Hive.openBox<Map>('settings');
    _cacheBox = await Hive.openBox<Map>('cache');
    
    // Initialize SQLite
    await _initSQLite();
  }

  static Future<void> _initSQLite() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, AppConstants.databaseName);
    
    _database = await openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _createTables,
      onUpgrade: _upgradeDatabase,
    );
  }

  static Future<void> _createTables(Database db, int version) async {
    // Products table
    await db.execute('''
      CREATE TABLE products (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT,
        category TEXT,
        sub_category TEXT,
        brand TEXT,
        sku TEXT,
        barcode TEXT,
        purchase_price REAL,
        selling_price REAL,
        discount_price REAL,
        stock_quantity INTEGER,
        min_stock_level INTEGER,
        max_stock_level INTEGER,
        unit TEXT,
        weight REAL,
        weight_unit TEXT,
        images TEXT,
        tags TEXT,
        is_active INTEGER,
        is_digital INTEGER,
        requires_prescription INTEGER,
        tax_category TEXT,
        tax_rate REAL,
        supplier_id TEXT,
        supplier_name TEXT,
        created_at TEXT,
        updated_at TEXT,
        created_by TEXT,
        updated_by TEXT,
        custom_fields TEXT,
        notes TEXT,
        rating REAL,
        review_count INTEGER,
        warranty TEXT,
        dimensions TEXT,
        color TEXT,
        size TEXT,
        material TEXT,
        origin TEXT,
        expiry_date TEXT,
        status TEXT
      )
    ''');

    // Customers table
    await db.execute('''
      CREATE TABLE customers (
        id TEXT PRIMARY KEY,
        first_name TEXT NOT NULL,
        last_name TEXT NOT NULL,
        email TEXT,
        phone TEXT,
        alternate_phone TEXT,
        address TEXT,
        city TEXT,
        state TEXT,
        country TEXT,
        postal_code TEXT,
        date_of_birth TEXT,
        gender TEXT,
        nationality TEXT,
        occupation TEXT,
        company TEXT,
        tax_id TEXT,
        notes TEXT,
        tags TEXT,
        is_active INTEGER,
        is_vip INTEGER,
        profile_image TEXT,
        created_at TEXT,
        updated_at TEXT,
        created_by TEXT,
        updated_by TEXT,
        custom_fields TEXT,
        total_spent REAL,
        total_orders INTEGER,
        last_order_date TEXT,
        preferred_language TEXT,
        preferred_currency TEXT,
        communication_preferences TEXT,
        allow_marketing INTEGER,
        allow_sms INTEGER,
        allow_email INTEGER,
        emergency_contact TEXT,
        emergency_phone TEXT,
        social_media TEXT,
        website TEXT,
        status TEXT
      )
    ''');

    // Suppliers table
    await db.execute('''
      CREATE TABLE suppliers (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        contact_person TEXT,
        email TEXT,
        phone TEXT,
        alternate_phone TEXT,
        website TEXT,
        address TEXT,
        city TEXT,
        state TEXT,
        country TEXT,
        postal_code TEXT,
        tax_id TEXT,
        license_number TEXT,
        notes TEXT,
        categories TEXT,
        tags TEXT,
        is_active INTEGER,
        is_preferred INTEGER,
        logo TEXT,
        created_at TEXT,
        updated_at TEXT,
        created_by TEXT,
        updated_by TEXT,
        custom_fields TEXT,
        total_purchases REAL,
        total_orders INTEGER,
        last_order_date TEXT,
        payment_terms TEXT,
        credit_limit INTEGER,
        currency TEXT,
        language TEXT,
        communication_methods TEXT,
        allow_marketing INTEGER,
        social_media TEXT,
        bank_account TEXT,
        bank_name TEXT,
        swift_code TEXT,
        iban TEXT,
        status TEXT
      )
    ''');

    // Sales table
    await db.execute('''
      CREATE TABLE sales (
        id TEXT PRIMARY KEY,
        customer_id TEXT NOT NULL,
        customer_name TEXT NOT NULL,
        items TEXT,
        subtotal REAL,
        discount_amount REAL,
        discount_percentage REAL,
        tax_amount REAL,
        tax_percentage REAL,
        total_amount REAL,
        paid_amount REAL,
        remaining_amount REAL,
        payment_method TEXT,
        payment_status TEXT,
        order_status TEXT,
        sale_date TEXT,
        delivery_date TEXT,
        delivery_address TEXT,
        notes TEXT,
        invoice_number TEXT,
        reference_number TEXT,
        salesperson_id TEXT,
        salesperson_name TEXT,
        created_at TEXT,
        updated_at TEXT,
        created_by TEXT,
        updated_by TEXT,
        custom_fields TEXT,
        shipping_method TEXT,
        shipping_cost REAL,
        tracking_number TEXT,
        attachments TEXT,
        coupon_code TEXT,
        coupon_discount REAL,
        source TEXT,
        channel TEXT,
        is_refunded INTEGER,
        refund_amount REAL,
        refund_date TEXT,
        refund_reason TEXT
      )
    ''');

    // Sale items table
    await db.execute('''
      CREATE TABLE sale_items (
        id TEXT PRIMARY KEY,
        sale_id TEXT NOT NULL,
        product_id TEXT NOT NULL,
        product_name TEXT NOT NULL,
        product_sku TEXT,
        quantity INTEGER,
        unit_price REAL,
        discount_amount REAL,
        discount_percentage REAL,
        tax_amount REAL,
        tax_percentage REAL,
        total_price REAL,
        notes TEXT,
        custom_fields TEXT,
        FOREIGN KEY (sale_id) REFERENCES sales (id),
        FOREIGN KEY (product_id) REFERENCES products (id)
      )
    ''');

    // Categories table
    await db.execute('''
      CREATE TABLE categories (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT,
        parent_id TEXT,
        image TEXT,
        is_active INTEGER,
        sort_order INTEGER,
        created_at TEXT,
        updated_at TEXT
      )
    ''');

    // Settings table
    await db.execute('''
      CREATE TABLE settings (
        key TEXT PRIMARY KEY,
        value TEXT,
        type TEXT,
        updated_at TEXT
      )
    ''');

    // Create indexes
    await _createIndexes(db);
  }

  static Future<void> _createIndexes(Database db) async {
    await db.execute('CREATE INDEX idx_products_category ON products(category)');
    await db.execute('CREATE INDEX idx_products_brand ON products(brand)');
    await db.execute('CREATE INDEX idx_products_sku ON products(sku)');
    await db.execute('CREATE INDEX idx_products_barcode ON products(barcode)');
    await db.execute('CREATE INDEX idx_products_supplier ON products(supplier_id)');
    await db.execute('CREATE INDEX idx_products_created_at ON products(created_at)');
    
    await db.execute('CREATE INDEX idx_customers_email ON customers(email)');
    await db.execute('CREATE INDEX idx_customers_phone ON customers(phone)');
    await db.execute('CREATE INDEX idx_customers_city ON customers(city)');
    await db.execute('CREATE INDEX idx_customers_created_at ON customers(created_at)');
    
    await db.execute('CREATE INDEX idx_suppliers_name ON suppliers(name)');
    await db.execute('CREATE INDEX idx_suppliers_email ON suppliers(email)');
    await db.execute('CREATE INDEX idx_suppliers_phone ON suppliers(phone)');
    await db.execute('CREATE INDEX idx_suppliers_created_at ON suppliers(created_at)');
    
    await db.execute('CREATE INDEX idx_sales_customer ON sales(customer_id)');
    await db.execute('CREATE INDEX idx_sales_date ON sales(sale_date)');
    await db.execute('CREATE INDEX idx_sales_status ON sales(order_status)');
    await db.execute('CREATE INDEX idx_sales_payment_status ON sales(payment_status)');
    await db.execute('CREATE INDEX idx_sales_created_at ON sales(created_at)');
    
    await db.execute('CREATE INDEX idx_sale_items_sale ON sale_items(sale_id)');
    await db.execute('CREATE INDEX idx_sale_items_product ON sale_items(product_id)');
  }

  static Future<void> _upgradeDatabase(Database db, int oldVersion, int newVersion) async {
    // Handle database upgrades here
    if (oldVersion < 2) {
      // Add new columns or tables for version 2
    }
  }

  // Getters for boxes
  static Box<Product> get productBox => _productBox!;
  static Box<Customer> get customerBox => _customerBox!;
  static Box<Sale> get saleBox => _saleBox!;
  static Box<Supplier> get supplierBox => _supplierBox!;
  static Box<Map> get settingsBox => _settingsBox!;
  static Box<Map> get cacheBox => _cacheBox!;

  // Database getter
  static Database get database => _database!;

  // Generic CRUD operations
  static Future<int> insert(String table, Map<String, dynamic> data) async {
    return await _database!.insert(table, data);
  }

  static Future<List<Map<String, dynamic>>> query(
    String table, {
    String? where,
    List<dynamic>? whereArgs,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    return await _database!.query(
      table,
      where: where,
      whereArgs: whereArgs,
      orderBy: orderBy,
      limit: limit,
      offset: offset,
    );
  }

  static Future<int> update(
    String table,
    Map<String, dynamic> data, {
    String? where,
    List<dynamic>? whereArgs,
  }) async {
    return await _database!.update(
      table,
      data,
      where: where,
      whereArgs: whereArgs,
    );
  }

  static Future<int> delete(
    String table, {
    String? where,
    List<dynamic>? whereArgs,
  }) async {
    return await _database!.delete(
      table,
      where: where,
      whereArgs: whereArgs,
    );
  }

  // Raw query
  static Future<List<Map<String, dynamic>>> rawQuery(String sql, [List<dynamic>? arguments]) async {
    return await _database!.rawQuery(sql, arguments);
  }

  // Transaction
  static Future<T> transaction<T>(Future<T> Function(Transaction txn) action) async {
    return await _database!.transaction(action);
  }

  // Close database
  static Future<void> close() async {
    await _database?.close();
    await _productBox?.close();
    await _customerBox?.close();
    await _saleBox?.close();
    await _supplierBox?.close();
    await _settingsBox?.close();
    await _cacheBox?.close();
  }

  // Clear all data
  static Future<void> clearAllData() async {
    await _database!.delete('products');
    await _database!.delete('customers');
    await _database!.delete('suppliers');
    await _database!.delete('sales');
    await _database!.delete('sale_items');
    await _database!.delete('categories');
    await _database!.delete('settings');
    
    await _productBox?.clear();
    await _customerBox?.clear();
    await _saleBox?.clear();
    await _supplierBox?.clear();
    await _settingsBox?.clear();
    await _cacheBox?.clear();
  }

  // Backup database
  static Future<String> backupDatabase() async {
    final databasesPath = await getDatabasesPath();
    final sourcePath = join(databasesPath, AppConstants.databaseName);
    final backupPath = join(databasesPath, '${AppConstants.databaseName}.backup');
    
    // Copy database file
    await _database!.close();
    // Implementation for copying file would go here
    await _initSQLite();
    
    return backupPath;
  }

  // Restore database
  static Future<void> restoreDatabase(String backupPath) async {
    final databasesPath = await getDatabasesPath();
    final targetPath = join(databasesPath, AppConstants.databaseName);
    
    // Close current database
    await _database?.close();
    
    // Implementation for restoring file would go here
    
    // Reopen database
    await _initSQLite();
  }
}