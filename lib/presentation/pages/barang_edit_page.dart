import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sqflite_103022430007/presentation/controller/barang_controller.dart';

class BarangEditPage extends StatelessWidget {
  final int barangId;
  const BarangEditPage({super.key, required this.barangId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BarangController>();
    final barang = controller.editedBarang.value!;

    return Scaffold(
      appBar: AppBar(title: Text("Edit")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            TextFormField(
              controller: controller.namaEditController,
              decoration: InputDecoration(labelText: 'Nama barang...'),
            ),
            TextFormField(
              controller: controller.hargaEditController,
              decoration: InputDecoration(labelText: 'Harga barang...'),
            ),
            TextFormField(
              controller: controller.stokEditController,
              decoration: InputDecoration(labelText: 'Stok barang...'),
            ),
            ElevatedButton(onPressed: () {
              controller.patch(barang.id!);
            }, child: Text("Edit")),
          ],
        ),
      ),
    );
  }
}