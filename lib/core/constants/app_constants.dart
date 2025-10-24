class AppConstants {
  static const String appName = 'إدارة المنتجات الذكية';
  static const String appVersion = '1.0.0';
  
  // Database
  static const String productsBox = 'products_box';
  static const String categoriesBox = 'categories_box';
  static const String ordersBox = 'orders_box';
  static const String customersBox = 'customers_box';
  static const String settingsBox = 'settings_box';
  
  // API
  static const String baseUrl = 'https://api.productmanagement.com';
  static const Duration apiTimeout = Duration(seconds: 30);
  
  // UI
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 12.0;
  static const double defaultElevation = 4.0;
  
  // Animation
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration fastAnimationDuration = Duration(milliseconds: 150);
  static const Duration slowAnimationDuration = Duration(milliseconds: 500);
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // File Upload
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const List<String> allowedImageTypes = ['jpg', 'jpeg', 'png', 'webp'];
  
  // Currency
  static const String defaultCurrency = 'IQD';
  static const String currencySymbol = 'د.ع';
  
  // Date Format
  static const String dateFormat = 'yyyy-MM-dd';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
  static const String displayDateFormat = 'dd/MM/yyyy';
  static const String displayDateTimeFormat = 'dd/MM/yyyy HH:mm';
}