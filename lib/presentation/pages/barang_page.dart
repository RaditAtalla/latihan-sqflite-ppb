import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sqflite_103022430007/presentation/controller/barang_controller.dart';
import 'package:sqflite_103022430007/presentation/pages/barang_edit_page.dart';

class BarangPage extends StatelessWidget {
  const BarangPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BarangController>();

    return Scaffold(
      appBar: AppBar(title: Text("Barang Home")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            TextFormField(
              controller: controller.namaAddController,
              decoration: InputDecoration(labelText: 'Nama barang...'),
            ),
            TextFormField(
              controller: controller.hargaAddController,
              decoration: InputDecoration(labelText: 'Harga barang...'),
            ),
            TextFormField(
              controller: controller.stokAddController,
              decoration: InputDecoration(labelText: 'Stok barang...'),
            ),
            ElevatedButton(
              onPressed: () {
                controller.insert();
              },
              child: Text("Tambah"),
            ),
            SizedBox(height: 20),
            Text(
              "Daftar Barang",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: Obx(() {
                if (controller.listBarang.isEmpty) {
                  return Text("Belum ada barang...");
                }
                return ListView.separated(
                  itemCount: controller.listBarang.length,
                  separatorBuilder: (context, index) => Divider(),
                  itemBuilder: (context, index) => ListTile(
                    title: Text(controller.listBarang[index].nama),
                    subtitle: Text(
                      '${controller.listBarang[index].harga.toString()} (${controller.listBarang[index].stok.toString()}x)',
                    ),
                    leading: GestureDetector(
                      onTap: () async {
                        await controller.getBarangById(
                          controller.listBarang[index].id!,
                        );
                        final b = controller.editedBarang.value;
                        if (b == null) return;
                        controller.namaEditController.text = b.nama;
                        controller.hargaEditController.text = b.harga
                            .toString();
                        controller.stokEditController.text = b.stok.toString();
                        Get.to(
                          () => BarangEditPage(
                            barangId: controller.listBarang[index].id!,
                          ),
                        );
                      },
                      child: Icon(Icons.edit),
                    ),
                    trailing: GestureDetector(
                      onTap: () {
                        controller.delete(controller.listBarang[index].id!);
                      },
                      child: Icon(Icons.delete),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
