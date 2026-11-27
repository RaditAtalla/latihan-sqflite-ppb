import 'package:sqflite_103022430007/data/dao/barang_dao.dart';
import 'package:sqflite_103022430007/model/barang.dart';

abstract class BarangRepo {
  Future<List<Barang>> getAll();
  Future<Barang> getById(int barangId);
  Future<int> insert(Barang barang);
  Future<int> patch(Barang newBarang, int barangId);
  Future<int> delete(int barangId);
}

class BarangRepoImpl extends BarangRepo {
  final BarangDao dao;

  BarangRepoImpl({required this.dao});

  @override
  Future<List<Barang>> getAll() {
    return dao.getAll();
  }

  @override
  Future<Barang> getById(int barangId) {
    return dao.getById(barangId);
  }

  @override
  Future<int> insert(Barang barang) {
    return dao.insert(barang);
  }

  @override
  Future<int> patch(Barang newBarang, int barangId) {
    return dao.patch(newBarang, barangId);
  }

  @override
  Future<int> delete(int barangId) {
    return dao.delete(barangId);
  }
}