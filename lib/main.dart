import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'pages/counter_obx_page.dart';

void main() {
  runApp(const MyApp());
}

/// Root aplikasi Counter GetX menggunakan GetMaterialApp agar fitur
/// Get.snackbar, Get.defaultDialog, dan navigasi GetX berjalan tanpa BuildContext.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Praktikum Counter GetX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const CounterObxPage(),
    );
  }
}
