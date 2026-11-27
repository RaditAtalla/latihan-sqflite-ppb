import 'package:sqflite_103022430007/data/database/db_helper.dart';
import 'package:sqflite_103022430007/model/barang.dart';

class BarangDao {
  final DbHelper dbHelper;

  BarangDao({required this.dbHelper});

  static const tableName = DbHelper.tableName;

  Future<int> insert(Barang barang) async {
    final db = await dbHelper.database;
    return db.insert(tableName, barang.toMap());
  }

  Future<List<Barang>> getAll() async {
    final db = await dbHelper.database;
    final barang = await db.query(tableName, orderBy: 'nama DESC');
    return barang.map(Barang.fromMap).toList();
  }

  Future<Barang> getById(int barangId) async {
    final db = await dbHelper.database;
    final barang = await db.query(tableName, where: 'id = ?', whereArgs: [barangId]);
    return Barang.fromMap(barang.first);
  }

  Future<int> patch(Barang newBarang, int barangId) async {
    final db = await dbHelper.database;
    return db.update(
      tableName,
      {'nama': newBarang.nama, 'harga': newBarang.harga, 'stok': newBarang.stok},
      where: 'id = ?',
      whereArgs: [barangId],
    );
  }

  Future<int> delete(int barangId) async {
    final db = await dbHelper.database;
    return db.delete(tableName, where: 'id = ?', whereArgs: [barangId]);
  }
}
