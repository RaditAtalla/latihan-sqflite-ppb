import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sqflite_103022430007/app_binding.dart';
import 'package:sqflite_103022430007/presentation/pages/barang_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: BarangPage(),
      initialBinding: AppBinding(),
    );
  }
}
