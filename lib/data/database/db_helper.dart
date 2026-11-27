import 'package:sqflite/sqflite.dart';

class DbHelper {
  static const String dbName = "gudang.db";
  static const String tableName = "barang";
  int dbVersion = 1;

  Database? db;

  Future<Database> get database async => db ??= await open();

  Future<Database> open() async {
    final directory = await getDatabasesPath();

    return openDatabase("$directory/$dbName", version: dbVersion, onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE $tableName(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nama STRING NOT NULL,
          harga INTEGER NOT NULL,
          stok INTEGER NOT NULL
        )
      ''');
    });
  }
}