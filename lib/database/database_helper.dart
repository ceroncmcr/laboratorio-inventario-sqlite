import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/producto.dart';

class DatabaseHelper {
  DatabaseHelper._init();

  static final DatabaseHelper instance = DatabaseHelper._init();

  static const String databaseName = 'inventario.db';
  static const String tableProductos = 'productos';
  static const int databaseVersion = 1;

  static const String _createTableProductos = '''
    CREATE TABLE productos (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      nombre TEXT NOT NULL,
      descripcion TEXT,
      precio REAL NOT NULL CHECK (precio >= 0),
      cantidad INTEGER NOT NULL CHECK (cantidad >= 0)
    )
  ''';

  Database? _database;
  Future<Database>? _openingDatabase;

  Future<Database> get database async {
    final currentDatabase = _database;
    if (currentDatabase != null) {
      return currentDatabase;
    }

    final opening = _openingDatabase;
    if (opening != null) {
      return opening;
    }

    _openingDatabase = _openDatabase();
    try {
      final openedDatabase = await _openingDatabase!;
      _database = openedDatabase;
      return openedDatabase;
    } finally {
      _openingDatabase = null;
    }
  }

  Future<Database> _openDatabase() async {
    try {
      final databasesPath = await getDatabasesPath();
      final path = join(databasesPath, databaseName);

      return await openDatabase(
        path,
        version: databaseVersion,
        onCreate: _onCreate,
      );
    } catch (error, stackTrace) {
      _logError('No se pudo abrir la base de datos inventario.db', error, stackTrace);
      rethrow;
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    try {
      await db.execute(_createTableProductos);
    } catch (error, stackTrace) {
      _logError('No se pudo crear la tabla productos', error, stackTrace);
      rethrow;
    }
  }

  Future<int> insertarProducto(Producto producto) async {
    try {
      final db = await database;
      final map = producto.toMap()..remove('id');

      return await db.insert(
        tableProductos,
        map,
        conflictAlgorithm: ConflictAlgorithm.abort,
      );
    } catch (error, stackTrace) {
      _logError('No se pudo registrar el producto', error, stackTrace);
      rethrow;
    }
  }

  Future<List<Producto>> obtenerProductos() async {
    try {
      final db = await database;
      final maps = await db.query(
        tableProductos,
        orderBy: 'nombre COLLATE NOCASE ASC',
      );

      return maps.map((map) => Producto.fromMap(map)).toList();
    } catch (error, stackTrace) {
      _logError('No se pudieron consultar los productos', error, stackTrace);
      rethrow;
    }
  }

  Future<int> actualizarProducto(Producto producto) async {
    final id = producto.id;
    if (id == null) {
      throw ArgumentError('El producto a actualizar debe tener id.');
    }

    try {
      final db = await database;
      final map = producto.toMap()..remove('id');

      return await db.update(
        tableProductos,
        map,
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (error, stackTrace) {
      _logError('No se pudo actualizar el producto con id=$id', error, stackTrace);
      rethrow;
    }
  }

  Future<int> eliminarProducto(int id) async {
    try {
      final db = await database;

      return await db.delete(
        tableProductos,
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (error, stackTrace) {
      _logError('No se pudo eliminar el producto con id=$id', error, stackTrace);
      rethrow;
    }
  }

  Future<void> cerrar() async {
    try {
      final currentDatabase = _database;
      if (currentDatabase != null && currentDatabase.isOpen) {
        await currentDatabase.close();
      }
    } catch (error, stackTrace) {
      _logError('No se pudo cerrar la base de datos', error, stackTrace);
      rethrow;
    } finally {
      _database = null;
      _openingDatabase = null;
    }
  }

  void _logError(String message, Object error, StackTrace stackTrace) {
    debugPrint('$message: $error');
    debugPrint(stackTrace.toString());
  }
}
