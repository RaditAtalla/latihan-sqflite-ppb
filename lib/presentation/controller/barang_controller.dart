import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sqflite_103022430007/data/repository/barang_repo.dart';
import 'package:sqflite_103022430007/model/barang.dart';

class BarangController extends GetxController {
  final BarangRepo repo;

  BarangController({required this.repo});

  final listBarang = <Barang>[].obs;
  final editedBarang = Rxn<Barang>();
  final namaAddController = TextEditingController();
  final hargaAddController = TextEditingController();
  final stokAddController = TextEditingController();

  final namaEditController = TextEditingController(text: 'test');
  final hargaEditController = TextEditingController();
  final stokEditController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    getBarang();
  }

  Future<void> getBarang() async {
    try {
      listBarang.value = await repo.getAll();
    } catch (e) {
      Get.snackbar(
        "Failed",
        "Gagal mengambil barang: $e",
        backgroundColor: Colors.red,
      );
    }
  }

  Future<void> getBarangById(int barangId) async {
    try {
      editedBarang.value = await repo.getById(barangId);
      // cek id nya ada atau tidak
    } catch (e) {
      Get.snackbar(
        "Failed",
        "Gagal mengambil barang: $e",
        backgroundColor: Colors.red,
      );
    }
  }

  Future<void> insert() async {
    try {
      final nama = namaAddController.text;
      final harga = int.parse(hargaAddController.text);
      final stok = int.parse(stokAddController.text);
      final barang = Barang(nama: nama, harga: harga, stok: stok);

      if (nama.isEmpty || harga.isNaN || stok.isNaN) {
        Get.snackbar(
          "Failed",
          "Harap mengisi semua kolom",
          backgroundColor: Colors.yellow,
        );
        return;
      }

      repo.insert(barang);

      listBarang.value = await repo.getAll();

      Get.snackbar(
        "Success",
        "Berhasil menambahkan ${barang.nama}",
        backgroundColor: Colors.green,
      );
    } catch (e) {
      Get.snackbar(
        "Failed",
        "Gagal menambahkan barang",
        backgroundColor: Colors.red,
      );
    }
  }

  Future<void> patch(int barangId) async {
    try {
      final nama = namaEditController.text;
      final harga = int.parse(hargaEditController.text);
      final stok = int.parse(stokEditController.text);
      final newBarang = Barang(nama: nama, harga: harga, stok: stok);

      repo.patch(newBarang, barangId);
      listBarang.value = await repo.getAll();
      Get.back();
      Get.snackbar("Success", "Berhasil diedit", backgroundColor: Colors.green);
    } catch (e) {
      Get.snackbar("Failed", "Gagal edit barang", backgroundColor: Colors.red);
    }
  }

  Future<void> delete(int barangId) async {
    try {
      repo.delete(barangId);
      listBarang.value = await repo.getAll();
      Get.snackbar(
        "Success",
        "Berhasil dihapus",
        backgroundColor: Colors.green,
      );
    } catch (e) {
      Get.snackbar("Failed", "Gagal hapus barang", backgroundColor: Colors.red);
    }
  }

  @override
  void onClose() {
    namaAddController.dispose();
    hargaAddController.dispose();
    stokAddController.dispose();
    super.dispose();
  }
}
