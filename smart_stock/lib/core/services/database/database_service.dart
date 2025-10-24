import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:sqflite_common_ffi/sqflite_ffi.dart' as ffi;

final databaseServiceProvider = Provider<DatabaseService>((ref) {
  return DatabaseService();
});

class DatabaseService {
  static const _dbName = 'smart_stock.db';
  static const _dbVersion = 1;

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _openDatabase();
    return _database!;
  }

  Future<Database> _openDatabase() async {
    if (!kIsWeb && (Platform.isLinux || Platform.isWindows || Platform.isMacOS)) {
      ffi.sqfliteFfiInit();
      final databaseFactory = ffi.databaseFactoryFfi;
      final dir = await _getDbDir();
      final path = p.join(dir.path, _dbName);
      final db = await databaseFactory.openDatabase(path);
      await _migrate(db);
      return Database._(ffiDatabase: db);
    } else {
      final databasesPath = await sqflite.getDatabasesPath();
      final path = p.join(databasesPath, _dbName);
      final db = await sqflite.openDatabase(
        path,
        version: _dbVersion,
        onCreate: (db, version) async => _createTables(Database._(sqfliteDatabase: db)),
        onUpgrade: (db, oldV, newV) async => _upgrade(Database._(sqfliteDatabase: db), oldV, newV),
      );
      return Database._(sqfliteDatabase: db);
    }
  }

  Future<Directory> _getDbDir() async {
    final dir = await getApplicationDocumentsDirectory();
    return dir;
  }

  Future<void> _migrate(Database db) async {
    final currentVersion = await db.getVersion();
    if (currentVersion == 0) {
      await _createTables(db);
      await db.setVersion(_dbVersion);
    } else if (currentVersion < _dbVersion) {
      await _upgrade(db, currentVersion, _dbVersion);
      await db.setVersion(_dbVersion);
    }
  }

  Future<void> _createTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        sku TEXT NOT NULL,
        barcode TEXT,
        category TEXT,
        price REAL NOT NULL,
        stock INTEGER NOT NULL,
        imagePath TEXT,
        createdAt INTEGER NOT NULL,
        updatedAt INTEGER NOT NULL
      );
    ''');

    await db.execute('CREATE INDEX IF NOT EXISTS idx_products_sku ON products(sku);');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_products_barcode ON products(barcode);');
  }

  Future<void> _upgrade(Database db, int oldV, int newV) async {
    // Future migrations go here
  }

  Future<int> insertOrUpdate(String table, Map<String, Object?> values) async {
    final db = await database;
    return db.insert(
      table,
      values,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, Object?>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    final db = await database;
    return db.query(
      table,
      distinct: distinct,
      columns: columns,
      where: where,
      whereArgs: whereArgs,
      groupBy: groupBy,
      having: having,
      orderBy: orderBy,
      limit: limit,
      offset: offset,
    );
  }

  Future<int> delete(String table, {String? where, List<Object?>? whereArgs}) async {
    final db = await database;
    return db.delete(table, where: where, whereArgs: whereArgs);
  }
}

// Unified database wrapper to abstract sqflite and ffi implementations
class Database {
  final sqflite.Database? sqfliteDatabase;
  final ffi.Database? ffiDatabase;

  Database._({this.sqfliteDatabase, this.ffiDatabase});

  Future<void> execute(String sql) async {
    if (sqfliteDatabase != null) {
      await sqfliteDatabase!.execute(sql);
    } else {
      await ffiDatabase!.execute(sql);
    }
  }

  Future<int> insert(
    String table,
    Map<String, Object?> values, {
    ConflictAlgorithm? conflictAlgorithm,
  }) async {
    if (sqfliteDatabase != null) {
      return sqfliteDatabase!.insert(
        table,
        values,
        conflictAlgorithm: _mapConflict(conflictAlgorithm),
      );
    } else {
      return ffiDatabase!.insert(
        table,
        values,
        conflictAlgorithm: _mapConflictFfi(conflictAlgorithm),
      );
    }
  }

  Future<List<Map<String, Object?>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    if (sqfliteDatabase != null) {
      return sqfliteDatabase!.query(
        table,
        distinct: distinct,
        columns: columns,
        where: where,
        whereArgs: whereArgs,
        groupBy: groupBy,
        having: having,
        orderBy: orderBy,
        limit: limit,
        offset: offset,
      );
    } else {
      return ffiDatabase!.query(
        table,
        distinct: distinct,
        columns: columns,
        where: where,
        whereArgs: whereArgs,
        groupBy: groupBy,
        having: having,
        orderBy: orderBy,
        limit: limit,
        offset: offset,
      );
    }
  }

  Future<int> delete(String table, {String? where, List<Object?>? whereArgs}) async {
    if (sqfliteDatabase != null) {
      return sqfliteDatabase!.delete(table, where: where, whereArgs: whereArgs);
    } else {
      return ffiDatabase!.delete(table, where: where, whereArgs: whereArgs);
    }
  }

  Future<int> getVersion() async {
    if (sqfliteDatabase != null) {
      return sqfliteDatabase!.getVersion();
    } else {
      return ffiDatabase!.getVersion();
    }
  }

  Future<void> setVersion(int version) async {
    if (sqfliteDatabase != null) {
      await sqfliteDatabase!.setVersion(version);
    } else {
      await ffiDatabase!.setVersion(version);
    }
  }
}

enum ConflictAlgorithm { rollback, abort, fail, ignore, replace }

sqflite.ConflictAlgorithm _mapConflict(ConflictAlgorithm? algo) {
  switch (algo) {
    case ConflictAlgorithm.rollback:
      return sqflite.ConflictAlgorithm.rollback;
    case ConflictAlgorithm.abort:
      return sqflite.ConflictAlgorithm.abort;
    case ConflictAlgorithm.fail:
      return sqflite.ConflictAlgorithm.fail;
    case ConflictAlgorithm.ignore:
      return sqflite.ConflictAlgorithm.ignore;
    case ConflictAlgorithm.replace:
    default:
      return sqflite.ConflictAlgorithm.replace;
  }
}

ffi.ConflictAlgorithm _mapConflictFfi(ConflictAlgorithm? algo) {
  switch (algo) {
    case ConflictAlgorithm.rollback:
      return ffi.ConflictAlgorithm.rollback;
    case ConflictAlgorithm.abort:
      return ffi.ConflictAlgorithm.abort;
    case ConflictAlgorithm.fail:
      return ffi.ConflictAlgorithm.fail;
    case ConflictAlgorithm.ignore:
      return ffi.ConflictAlgorithm.ignore;
    case ConflictAlgorithm.replace:
    default:
      return ffi.ConflictAlgorithm.replace;
  }
}
