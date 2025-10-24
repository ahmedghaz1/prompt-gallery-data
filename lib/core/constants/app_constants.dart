class AppConstants {
  // App Information
  static const String appName = 'إدارة المنتجات المحترف';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'نظام متقدم لإدارة المنتجات والمخزون';
  
  // Database
  static const String databaseName = 'product_manager.db';
  static const int databaseVersion = 1;
  
  // Hive Boxes
  static const String productsBox = 'products';
  static const String categoriesBox = 'categories';
  static const String settingsBox = 'settings';
  static const String statisticsBox = 'statistics';
  
  // Animation Durations
  static const Duration fastAnimation = Duration(milliseconds: 200);
  static const Duration normalAnimation = Duration(milliseconds: 300);
  static const Duration slowAnimation = Duration(milliseconds: 500);
  
  // UI Constants
  static const double borderRadius = 12.0;
  static const double largeBorderRadius = 20.0;
  static const double smallBorderRadius = 8.0;
  
  static const double padding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  
  // Grid & List
  static const int gridCrossAxisCount = 2;
  static const double gridAspectRatio = 0.8;
  static const double listItemHeight = 80.0;
  
  // Image Sizes
  static const double productImageSize = 120.0;
  static const double thumbnailSize = 60.0;
  static const double iconSize = 24.0;
  static const double largeIconSize = 32.0;
  
  // Text Limits
  static const int maxProductNameLength = 100;
  static const int maxDescriptionLength = 500;
  static const int maxCategoryNameLength = 50;
  
  // Number Formats
  static const String currencySymbol = 'د.ع';
  static const String decimalPattern = '#,##0.00';
  static const String integerPattern = '#,##0';
  
  // File Extensions
  static const List<String> imageExtensions = ['jpg', 'jpeg', 'png', 'webp'];
  static const List<String> exportExtensions = ['xlsx', 'pdf', 'csv'];
  
  // Default Values
  static const double defaultPrice = 0.0;
  static const int defaultQuantity = 0;
  static const String defaultCurrency = 'IQD';
  
  // Error Messages
  static const String networkError = 'خطأ في الاتصال بالشبكة';
  static const String databaseError = 'خطأ في قاعدة البيانات';
  static const String validationError = 'يرجى التحقق من البيانات المدخلة';
  static const String permissionError = 'يرجى منح الصلاحيات المطلوبة';
  
  // Success Messages
  static const String saveSuccess = 'تم الحفظ بنجاح';
  static const String deleteSuccess = 'تم الحذف بنجاح';
  static const String updateSuccess = 'تم التحديث بنجاح';
  static const String exportSuccess = 'تم التصدير بنجاح';
  
  // Feature Flags
  static const bool enableAnalytics = true;
  static const bool enableExport = true;
  static const bool enableBackup = true;
  static const bool enableDarkMode = true;
  
  // Performance
  static const int maxCacheSize = 100;
  static const Duration cacheExpiration = Duration(hours: 24);
  static const int maxImageSize = 2 * 1024 * 1024; // 2MB
}