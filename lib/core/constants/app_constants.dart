class AppConstants {
  // App Information
  static const String appName = 'إدارة المنتجات المتقدمة';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'تطبيق إدارة المنتجات المتقدم والذكي';
  
  // Database
  static const String databaseName = 'product_management.db';
  static const int databaseVersion = 1;
  
  // Hive Boxes
  static const String settingsBox = 'settings';
  static const String cacheBox = 'cache';
  static const String userBox = 'user';
  
  // API Configuration
  static const String baseUrl = 'https://api.productmanagement.com';
  static const Duration apiTimeout = Duration(seconds: 30);
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Cache Duration
  static const Duration cacheExpiration = Duration(hours: 24);
  
  // File Upload
  static const int maxFileSize = 10 * 1024 * 1024; // 10MB
  static const List<String> allowedImageTypes = ['jpg', 'jpeg', 'png', 'webp'];
  static const List<String> allowedDocumentTypes = ['pdf', 'doc', 'docx', 'xls', 'xlsx'];
  
  // Barcode Configuration
  static const List<String> supportedBarcodeFormats = [
    'EAN_13',
    'EAN_8',
    'UPC_A',
    'UPC_E',
    'CODE_128',
    'CODE_39',
    'CODE_93',
    'QR_CODE',
  ];
  
  // Currency
  static const String defaultCurrency = 'IQD';
  static const String defaultCurrencySymbol = 'د.ع';
  
  // Date Formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
  static const String displayDateFormat = 'dd/MM/yyyy';
  static const String displayDateTimeFormat = 'dd/MM/yyyy HH:mm';
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double defaultRadius = 12.0;
  static const double smallRadius = 8.0;
  static const double largeRadius = 16.0;
  
  // Breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;
  static const int minProductNameLength = 2;
  static const int maxProductNameLength = 100;
  
  // Notification
  static const String notificationChannelId = 'product_management_channel';
  static const String notificationChannelName = 'إشعارات إدارة المنتجات';
  static const String notificationChannelDescription = 'إشعارات مهمة من تطبيق إدارة المنتجات';
  
  // Backup
  static const String backupFolderName = 'ProductManagementBackup';
  static const String backupFileExtension = '.pmb';
  
  // Security
  static const String encryptionKey = 'ProductManagement2024!';
  static const int saltRounds = 12;
  
  // Performance
  static const int maxCacheItems = 1000;
  static const Duration debounceDelay = Duration(milliseconds: 300);
  static const Duration throttleDelay = Duration(milliseconds: 100);
}