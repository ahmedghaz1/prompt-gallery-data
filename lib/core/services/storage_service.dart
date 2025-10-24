import 'dart:convert';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path_provider/path_provider.dart';
import 'package:crypto/crypto.dart';
import '../constants/app_constants.dart';

class StorageService {
  static SharedPreferences? _prefs;
  static Directory? _appDir;
  static Directory? _documentsDir;
  static Directory? _cacheDir;
  static Directory? _backupDir;

  static Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
    
    // Get app directories
    _appDir = await getApplicationDocumentsDirectory();
    _documentsDir = await getApplicationDocumentsDirectory();
    _cacheDir = await getTemporaryDirectory();
    
    // Create backup directory
    _backupDir = Directory('${_appDir!.path}/${AppConstants.backupFolderName}');
    if (!await _backupDir!.exists()) {
      await _backupDir!.create(recursive: true);
    }
  }

  // SharedPreferences methods
  static Future<bool> setString(String key, String value) async {
    return await _prefs!.setString(key, value);
  }

  static String? getString(String key, {String? defaultValue}) {
    return _prefs!.getString(key) ?? defaultValue;
  }

  static Future<bool> setInt(String key, int value) async {
    return await _prefs!.setInt(key, value);
  }

  static int? getInt(String key, {int? defaultValue}) {
    return _prefs!.getInt(key) ?? defaultValue;
  }

  static Future<bool> setDouble(String key, double value) async {
    return await _prefs!.setDouble(key, value);
  }

  static double? getDouble(String key, {double? defaultValue}) {
    return _prefs!.getDouble(key) ?? defaultValue;
  }

  static Future<bool> setBool(String key, bool value) async {
    return await _prefs!.setBool(key, value);
  }

  static bool? getBool(String key, {bool? defaultValue}) {
    return _prefs!.getBool(key) ?? defaultValue;
  }

  static Future<bool> setStringList(String key, List<String> value) async {
    return await _prefs!.setStringList(key, value);
  }

  static List<String>? getStringList(String key, {List<String>? defaultValue}) {
    return _prefs!.getStringList(key) ?? defaultValue;
  }

  static Future<bool> setMap(String key, Map<String, dynamic> value) async {
    final jsonString = jsonEncode(value);
    return await _prefs!.setString(key, jsonString);
  }

  static Map<String, dynamic>? getMap(String key, {Map<String, dynamic>? defaultValue}) {
    final jsonString = _prefs!.getString(key);
    if (jsonString == null) return defaultValue;
    try {
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      return defaultValue;
    }
  }

  static Future<bool> remove(String key) async {
    return await _prefs!.remove(key);
  }

  static Future<bool> clear() async {
    return await _prefs!.clear();
  }

  // File operations
  static Future<File> writeFile(String fileName, String content) async {
    final file = File('${_appDir!.path}/$fileName');
    await file.writeAsString(content);
    return file;
  }

  static Future<File> writeBinaryFile(String fileName, List<int> bytes) async {
    final file = File('${_appDir!.path}/$fileName');
    await file.writeAsBytes(bytes);
    return file;
  }

  static Future<String?> readFile(String fileName) async {
    try {
      final file = File('${_appDir!.path}/$fileName');
      if (await file.exists()) {
        return await file.readAsString();
      }
    } catch (e) {
      print('Error reading file: $e');
    }
    return null;
  }

  static Future<List<int>?> readBinaryFile(String fileName) async {
    try {
      final file = File('${_appDir!.path}/$fileName');
      if (await file.exists()) {
        return await file.readAsBytes();
      }
    } catch (e) {
      print('Error reading binary file: $e');
    }
    return null;
  }

  static Future<bool> deleteFile(String fileName) async {
    try {
      final file = File('${_appDir!.path}/$fileName');
      if (await file.exists()) {
        await file.delete();
        return true;
      }
    } catch (e) {
      print('Error deleting file: $e');
    }
    return false;
  }

  static Future<bool> fileExists(String fileName) async {
    final file = File('${_appDir!.path}/$fileName');
    return await file.exists();
  }

  static Future<List<FileSystemEntity>> listFiles({String? pattern}) async {
    try {
      final directory = Directory(_appDir!.path);
      final files = await directory.list().toList();
      
      if (pattern != null) {
        return files.where((file) => file.path.contains(pattern)).toList();
      }
      
      return files;
    } catch (e) {
      print('Error listing files: $e');
      return [];
    }
  }

  // Cache operations
  static Future<void> setCache(String key, dynamic value, {Duration? expiration}) async {
    final cacheData = {
      'value': value,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'expiration': expiration?.inMilliseconds,
    };
    
    final jsonString = jsonEncode(cacheData);
    await _prefs!.setString('cache_$key', jsonString);
  }

  static T? getCache<T>(String key) {
    try {
      final jsonString = _prefs!.getString('cache_$key');
      if (jsonString == null) return null;
      
      final cacheData = jsonDecode(jsonString) as Map<String, dynamic>;
      final timestamp = cacheData['timestamp'] as int;
      final expiration = cacheData['expiration'] as int?;
      
      // Check if cache is expired
      if (expiration != null) {
        final now = DateTime.now().millisecondsSinceEpoch;
        if (now - timestamp > expiration) {
          removeCache(key);
          return null;
        }
      }
      
      return cacheData['value'] as T?;
    } catch (e) {
      print('Error getting cache: $e');
      return null;
    }
  }

  static Future<bool> removeCache(String key) async {
    return await _prefs!.remove('cache_$key');
  }

  static Future<void> clearCache() async {
    final keys = _prefs!.getKeys().where((key) => key.startsWith('cache_'));
    for (final key in keys) {
      await _prefs!.remove(key);
    }
  }

  // Backup operations
  static Future<String> createBackup() async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final backupFileName = 'backup_$timestamp${AppConstants.backupFileExtension}';
    final backupFile = File('${_backupDir!.path}/$backupFileName');
    
    // Collect all data
    final backupData = {
      'version': AppConstants.appVersion,
      'timestamp': timestamp,
      'data': {
        'settings': _prefs!.getKeys().fold<Map<String, dynamic>>({}, (map, key) {
          map[key] = _prefs!.get(key);
          return map;
        }),
        'database': 'backup_database_data_here', // This would contain actual database export
      },
    };
    
    final jsonString = jsonEncode(backupData);
    await backupFile.writeAsString(jsonString);
    
    return backupFile.path;
  }

  static Future<bool> restoreBackup(String backupPath) async {
    try {
      final backupFile = File(backupPath);
      if (!await backupFile.exists()) return false;
      
      final jsonString = await backupFile.readAsString();
      final backupData = jsonDecode(jsonString) as Map<String, dynamic>;
      
      // Restore settings
      final settings = backupData['data']['settings'] as Map<String, dynamic>;
      for (final entry in settings.entries) {
        final key = entry.key;
        final value = entry.value;
        
        if (value is String) {
          await _prefs!.setString(key, value);
        } else if (value is int) {
          await _prefs!.setInt(key, value);
        } else if (value is double) {
          await _prefs!.setDouble(key, value);
        } else if (value is bool) {
          await _prefs!.setBool(key, value);
        } else if (value is List) {
          await _prefs!.setStringList(key, value.cast<String>());
        }
      }
      
      // Restore database would go here
      
      return true;
    } catch (e) {
      print('Error restoring backup: $e');
      return false;
    }
  }

  static Future<List<File>> listBackups() async {
    try {
      final files = await _backupDir!.list().toList();
      return files.whereType<File>().where((file) => file.path.endsWith(AppConstants.backupFileExtension)).toList();
    } catch (e) {
      print('Error listing backups: $e');
      return [];
    }
  }

  static Future<bool> deleteBackup(String backupPath) async {
    try {
      final file = File(backupPath);
      if (await file.exists()) {
        await file.delete();
        return true;
      }
    } catch (e) {
      print('Error deleting backup: $e');
    }
    return false;
  }

  // Encryption/Decryption
  static String encrypt(String plainText) {
    final bytes = utf8.encode(plainText);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  static String encryptWithKey(String plainText, String key) {
    final combined = '$plainText$key';
    return encrypt(combined);
  }

  // Directory getters
  static Directory get appDirectory => _appDir!;
  static Directory get documentsDirectory => _documentsDir!;
  static Directory get cacheDirectory => _cacheDir!;
  static Directory get backupDirectory => _backupDir!;

  // Storage info
  static Future<Map<String, dynamic>> getStorageInfo() async {
    try {
      final appDir = _appDir!;
      final cacheDir = _cacheDir!;
      
      int appDirSize = 0;
      int cacheDirSize = 0;
      
      // Calculate app directory size
      await for (final entity in appDir.list(recursive: true)) {
        if (entity is File) {
          appDirSize += await entity.length();
        }
      }
      
      // Calculate cache directory size
      await for (final entity in cacheDir.list(recursive: true)) {
        if (entity is File) {
          cacheDirSize += await entity.length();
        }
      }
      
      return {
        'appDirectorySize': appDirSize,
        'cacheDirectorySize': cacheDirSize,
        'totalSize': appDirSize + cacheDirSize,
        'appDirectoryPath': appDir.path,
        'cacheDirectoryPath': cacheDir.path,
      };
    } catch (e) {
      print('Error getting storage info: $e');
      return {};
    }
  }

  // Cleanup
  static Future<void> cleanup() async {
    try {
      // Clear old cache files
      final cacheFiles = await listFiles(pattern: 'cache_');
      final now = DateTime.now();
      
      for (final file in cacheFiles) {
        if (file is File) {
          final stat = await file.stat();
          final age = now.difference(stat.modified);
          
          if (age > AppConstants.cacheExpiration) {
            await file.delete();
          }
        }
      }
    } catch (e) {
      print('Error during cleanup: $e');
    }
  }
}